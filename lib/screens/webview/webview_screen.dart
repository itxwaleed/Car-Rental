import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/webview_provider.dart';
import '../../widgets/common/error_state_widget.dart';
import '../../widgets/common/loading_overlay.dart';

class WebviewScreen extends StatefulWidget {
  final String? url;
  final WebviewProvider provider;

  const WebviewScreen({super.key, this.url, required this.provider});

  @override
  State<WebviewScreen> createState() => _WebviewScreenState();
}

class _WebviewScreenState extends State<WebviewScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize synchronously so the controller is ready for the first frame
    widget.provider.initController(url: widget.url);
  }

  Widget _buildBody(BuildContext context, WebviewProvider provider) {
    return SafeArea(
      child: Stack(
        children: [
          WebViewWidget(controller: provider.controller),

          // Progress Indicator
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AnimatedOpacity(
              opacity: provider.isLoading ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: LinearProgressIndicator(
                value: provider.progress,
                backgroundColor: Colors.transparent,
                valueColor: const AlwaysStoppedAnimation(AppColors.accent),
                minHeight: 3,
              ),
            ),
          ),

          // Loading Overlay
          AnimatedOpacity(
            opacity: (provider.isLoading && provider.isFirstLoad) ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 300),
            child: IgnorePointer(
              ignoring: !(provider.isLoading && provider.isFirstLoad),
              child: const LoadingOverlay(),
            ),
          ),

          // Error State
          if (provider.hasError) ErrorStateWidget(onRetry: provider.reload),

          // Professional Floating Back Button
          Positioned(
            top: 8,
            left: 8,
            child: AnimatedOpacity(
              opacity: provider.isAppBarVisible ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: IgnorePointer(
                ignoring: !provider.isAppBarVisible,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () async {
                        if (await provider.canGoBack()) {
                          provider.goBack();
                        } else {
                          if (context.mounted) context.pop();
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: provider is ManageBookingWebviewProvider
                              ? Colors.black
                              : AppColors.primary,
                          size: 24,
                          weight: 800, // Makes the icon bold/thick
                        ),
                      ), // closes Padding
                    ), // closes InkWell
                  ), // closes Material
                ), // closes Container
              ), // closes IgnorePointer
            ), // closes AnimatedOpacity
          ), // closes Positioned
        ], // closes Stack children
      ), // closes Stack
    ); // closes SafeArea
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<WebviewProvider>.value(
      value: widget.provider,
      child: Consumer<WebviewProvider>(
        builder: (context, provider, child) {
          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, _) async {
              if (didPop) return;
              if (await provider.canGoBack()) {
                provider.goBack();
              } else {
                if (context.mounted) context.pop();
              }
            },
            child: Scaffold(
              backgroundColor: AppColors.background,
              body: _buildBody(context, provider),
            ),
          );
        },
      ),
    );
  }
}
