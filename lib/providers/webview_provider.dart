import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../core/constants/app_constants.dart';

enum WebviewState { idle, loading, loaded, error }

class WebviewProvider extends ChangeNotifier {
  WebviewState _state = WebviewState.loading;
  double _progress = 0.0;
  String? _errorMessage;
  late final WebViewController controller;
  bool _initialized = false;
  bool _isFirstLoad = true;
  bool _isAppBarVisible = true;

  WebviewState get state => _state;
  double get progress => _progress;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _state == WebviewState.loading;
  bool get hasError => _state == WebviewState.error;
  bool get isFirstLoad => _isFirstLoad;
  bool get isAppBarVisible => _isAppBarVisible;

  void setAppBarVisible(bool visible) {
    if (_isAppBarVisible != visible) {
      _isAppBarVisible = visible;
      notifyListeners();
    }
  }

  String? _currentUrl;

  void initController({String? url}) {
    final targetUrl = url ?? AppConstants.carTrawlerUrl;

    if (_initialized) {
      if (_currentUrl != targetUrl) {
        _currentUrl = targetUrl;
        _state = WebviewState.loading;
        notifyListeners();
        controller.loadRequest(Uri.parse(targetUrl));
      }
      return;
    }
    
    _currentUrl = targetUrl;
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setUserAgent(
        'Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) '
        'AppleWebKit/605.1.15 (KHTML, like Gecko) '
        'Version/17.0 Mobile/15E148 Safari/604.1',
      )
      ..addJavaScriptChannel(
        'AppBarChannel',
        onMessageReceived: (JavaScriptMessage message) {
          setAppBarVisible(message.message != 'hide');
        },
      )
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (_) => _onPageStarted(),
        onPageFinished: (_) => _onPageFinished(),
        onProgress: (p) => _onProgress(p),
        onWebResourceError: (e) => _onError(e),
        onNavigationRequest: (req) => NavigationDecision.navigate,
      ))
      ..loadRequest(Uri.parse(targetUrl));
      
    _initialized = true;
  }

  void _onPageStarted() {
    _state = WebviewState.loading;
    _errorMessage = null;
    notifyListeners();
  }

  void _onPageFinished() {
    if (_state == WebviewState.error) return;
    
    _state = WebviewState.loaded;
    _progress = 1.0;
    _isFirstLoad = false;
    notifyListeners();
    _injectCustomCSS();
  }

  void _onProgress(int p) {
    _progress = p / 100;
    notifyListeners();
  }

  void _onError(WebResourceError error) {
    if (error.isForMainFrame == true) {
      _state = WebviewState.error;
      _errorMessage = error.description;
      notifyListeners();
    }
  }

  void _injectCustomCSS() {
    const css = """
      body { 
        margin: 0 !important; 
        padding: 0 !important; 
        -webkit-font-smoothing: antialiased;
      }
    """;
    final js = """
      (function() {
        var style = document.createElement('style');
        style.innerHTML = `$css`;
        document.head.appendChild(style);

        var lastHideState = false;
        var isModalOpen = false;
        
        function updateState() {
          var isScrolled = window.scrollY > 60;
          var shouldHide = isModalOpen || isScrolled;
          
          if (shouldHide !== lastHideState) {
            lastHideState = shouldHide;
            if (window.AppBarChannel) {
              window.AppBarChannel.postMessage(shouldHide ? 'hide' : 'show');
            }
          }
        }

        window.addEventListener('scroll', function() {
          updateState();
        }, { passive: true });
        
        function checkOverlay() {
          var isOpen = false;
          
          var classes = document.body.className + " " + document.documentElement.className;
          if (classes.indexOf('modal') !== -1 || classes.indexOf('overlay') !== -1 || classes.indexOf('noscroll') !== -1 || document.body.style.overflow === 'hidden') {
            isOpen = true;
          }
          
          if (!isOpen) {
            var elements = document.querySelectorAll('div');
            for (var i = 0; i < elements.length; i++) {
              var el = elements[i];
              var className = el.className;
              if (typeof className === 'string' && (className.indexOf('modal') !== -1 || className.indexOf('overlay') !== -1 || className.indexOf('picker') !== -1 || className.indexOf('sheet') !== -1 || className.indexOf('fullscreen') !== -1)) {
                 var style = window.getComputedStyle(el);
                 if ((style.position === 'fixed' || style.position === 'absolute') && style.display !== 'none' && style.opacity !== '0' && style.visibility !== 'hidden') {
                    var z = parseInt(style.zIndex, 10);
                    if (z > 5) {
                       var rect = el.getBoundingClientRect();
                       if (rect.height >= window.innerHeight * 0.8 && rect.width >= window.innerWidth * 0.8) {
                          isOpen = true;
                          break;
                       }
                    }
                 }
              }
            }
          }
          
          if (!isOpen) {
             var active = document.activeElement;
             if (active && (active.tagName === 'INPUT' || active.tagName === 'TEXTAREA')) {
                 isOpen = true;
             }
          }

          if (isModalOpen !== isOpen) {
            isModalOpen = isOpen;
            updateState();
          }
        }
        
        setInterval(checkOverlay, 300);
      })();
    """;
    controller.runJavaScript(js);
  }

  Future<void> reload() async {
    _state = WebviewState.loading;
    notifyListeners();
    await controller.reload();
  }

  Future<bool> canGoBack() => controller.canGoBack();
  Future<void> goBack() => controller.goBack();
}

class SearchWebviewProvider extends WebviewProvider {}

class ManageBookingWebviewProvider extends WebviewProvider {}
