import 'dart:convert';
import 'dart:io';

//import 'package:cmr/webview.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';


class HomePage extends StatefulWidget {

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isLoading = true;
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (url) {
            setState(() {
              _isLoading = false;
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(_url()));
  }

  String _url(){
    String url;
    if(Platform.isAndroid){
      url = "https://www.chamaripashoes.com/androidhome";
    }else if(Platform.isIOS){
      url = "https://www.chamaripashoes.com/ioshome";
    }else{
      url = "https://www.chamaripashoes.com";
    }return url;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff63779C),
        toolbarHeight: 0,
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          buildLoading(),
        ],
      ),
    );
  }

  Widget buildLoading() {
    return _isLoading
        ? Container(
      color: Colors.white.withOpacity(0.8),
      child: Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xff313131)),
        ),
      ),
    )
        : Container();
  }
}
