import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class LoadingAnimation extends StatelessWidget {
  const LoadingAnimation({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SpinKitWave( 
        color: Color(0xFFFF6B6B), 
        size: 50.0, 
        duration: const Duration(milliseconds: 1200), 
      ),
    );
  }
}