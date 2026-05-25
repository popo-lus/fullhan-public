import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebView extends StatelessWidget {
  const WebView({
    required this.controller,
    super.key,
  });
  final WebViewController controller;

  @override
  Widget build(BuildContext context) => Column(
        children: [
          SizedBox(
            height: 48,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: IconButton(
                    onPressed: () async {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.close,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(child: WebViewWidget(controller: controller)),
          SizedBox(
            height: MediaQuery.of(context).viewInsets.bottom,
          ),
        ],
      );
}
