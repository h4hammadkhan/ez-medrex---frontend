import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PortalWebView extends StatefulWidget {
  final String url;
  final String username;
  final String password;

  const PortalWebView({
    super.key,
    required this.url,
    required this.username,
    required this.password,
  });

  @override
  State<PortalWebView> createState() => _PortalWebViewState();
}

class _PortalWebViewState extends State<PortalWebView> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _injectionAttempted = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..enableZoom(true)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Show loading indicator
            setState(() => _isLoading = progress < 100);
          },
          onPageFinished: (String url) async {
            if (!_injectionAttempted) {
              await _autoFillCredentials();
              _injectionAttempted = true;
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  Future<void> _autoFillCredentials() async {
    try {
      // Wait a bit to ensure DOM is ready
      await Future.delayed(const Duration(milliseconds: 1000));

      // Try multiple common input field selectors with error handling
      final jsCode = '''
        try {
          // Try various username fields
          const usernameFields = [
            'input[name="username"]',
            'input[name="user"]',
            'input[name="email"]',
            'input[id="username"]',
            'input[id="user"]',
            'input[id="email"]',
            'input[type="text"]:not([name^="pass"]):not([id^="pass"])',
            'input[type="email"]'
          ];
          
          // Try various password fields
          const passwordFields = [
            'input[name="password"]',
            'input[name="pass"]',
            'input[id="password"]',
            'input[id="pass"]',
            'input[type="password"]'
          ];
          
          // Helper to set value and trigger input event
          function setInputValue(el, value) {
            el.value = value;
            el.dispatchEvent(new Event('input', { bubbles: true }));
            el.dispatchEvent(new Event('change', { bubbles: true }));
          }

          // Find and fill username
          let usernameField;
          for (const selector of usernameFields) {
            const el = document.querySelector(selector);
            if (el) {
              setInputValue(el, '${widget.username}');
              usernameField = el;
              break;
            }
          }
          
          // Find and fill password
          let passwordField;
          for (const selector of passwordFields) {
            const el = document.querySelector(selector);
            if (el) {
              setInputValue(el, '${widget.password}');
              passwordField = el;
              break;
            }
          }

          // Trigger form submission

        } catch (e) {
          console.log('Auto-fill error: ' + e.message);
        }
      ''';

      await _controller.runJavaScript(jsCode);
    } catch (e) {
      debugPrint('JavaScript injection failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text('Portal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              _injectionAttempted = false;
              _controller.reload();
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
