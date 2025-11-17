import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';

class GlassCard extends StatefulWidget {
  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard> {
  double sliderValue = 0.6;
  final textColor = Colors.white.withOpacity(0.8);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    double contWidth = size.width * 0.9;
    return SafeArea(
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/glass2.jpg'),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            child: FrostedGlassBox(
              width: contWidth,
              height: contWidth,
              child: Center(
                child: Column(
                  children: [
                    Text(
                      'Music',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    Divider(
                      color: textColor,
                      indent: contWidth * 0.3,
                      endIndent: contWidth * 0.3,
                      thickness: 0.8,
                    ),
                    Slider(
                      value: sliderValue,
                      onChanged: (SliderValue) {
                        setState(() {
                          sliderValue = SliderValue;
                        });
                      },
                      max: 1.0,
                      min: 0.0,
                      activeColor: Colors.white.withOpacity(0.7),
                      inactiveColor: Colors.white.withOpacity(0.3),

                      // secondaryActiveColor: Colors.white.withOpacity(0.5),
                    ),

                    // SizedBox(width: 100),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final borderRadius = BorderRadius.circular(20);

class FrostedGlassBox extends StatelessWidget {
  final double width;
  final double height;
  final Widget child;

  const FrostedGlassBox({
    required this.width,
    required this.height,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Container(
        width: width,
        height: height,
        child: Stack(
          children: [
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 9.0, sigmaY: 9.0),
              child: Container(width: width, height: height, child: Text('')),
            ),
            Opacity(
              opacity: 0.05,
              child: Image.asset(
                'assets/images/noise2.jpg',
                width: width,
                height: height,
                fit: BoxFit.cover,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    blurRadius: 80,
                    color: Colors.black.withOpacity(0.15),
                  ),
                ],
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 1.0,
                ),
                borderRadius: borderRadius,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.4),
                    Colors.white.withOpacity(0.2),
                  ],
                  stops: [0.0, 1.0],
                ),
              ),
              child: child,
            ),

            Positioned(
              bottom: 180, // distance from bottom
              left: 158, // distance from left
              child: Icon(
                Icons.play_arrow,
                size: 69,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
            Positioned(
              bottom: 180, // distance from bottom
              left: 218, // distance from left
              child: Icon(
                Icons.skip_next,
                size: 69,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
            Positioned(
              bottom: 180, // distance from bottom
              left: 100, // distance from left
              child: Icon(
                Icons.skip_previous,
                size: 69,
                color: Colors.white.withOpacity(0.8),
              ),
            ),

            Positioned(
              bottom: 20, // distance from bottom
              left: 156, // distance from left
              child: CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white.withOpacity(0.5),
                child: Icon(
                  Icons.music_note,
                  size: 30,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
