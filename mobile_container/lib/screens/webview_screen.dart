import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:package_info_plus/package_info_plus.dart'; 
import 'dart:io' show Platform; 
import '../config/app_config.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late final WebViewController _controller;
  
  bool _isLoading = true;
  bool _hasError = false;
  
  String _platformName = "Unknown";
  String _appVersion = "Unknown";

  @override
  void initState() {
    super.initState();
    _initDeviceInfo();
    _initWebView();
  }

  Future<void> _initDeviceInfo() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      _platformName = Platform.isAndroid ? "Android" : (Platform.isIOS ? "iOS" : "Other");
      _appVersion = packageInfo.version;
    });
  }

  void _initWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() {
              _isLoading = true;
              _hasError = false;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            setState(() {
              _isLoading = false;
              _hasError = true;
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(AppConfig.baseUrl)); 
  }

  void _reloadPage() {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    _controller.reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(AppConfig.appName, style: TextStyle(fontSize: 16)),
            Text(
              "Platform: $_platformName | Ver: $_appVersion | Env: ${AppConfig.environment}",
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _reloadPage, 
          ),
        ],
      ),
      body: SafeArea(
        child: _hasError 
            ? CustomErrorWidget(onRetry: _reloadPage) 
            : Stack(
                children: [
                  WebViewWidget(controller: _controller),
                  if (_isLoading) const LoadingWidget(), 
                ],
              ),
      ),
    );
  }
}