import 'package:flutter/material.dart';

class SplashLogo extends StatelessWidget {
  final double size;
  final Color? color;

  const SplashLogo({
    super.key,
    this.size = 120,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final logoColor = color ?? Colors.white;
    
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: logoColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(size * 0.2),
        border: Border.all(
          color: logoColor.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Currency symbols background
          Positioned(
            top: size * 0.15,
            left: size * 0.15,
            child: Text(
              '₹',
              style: TextStyle(
                fontSize: size * 0.2,
                color: logoColor.withOpacity(0.3),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            top: size * 0.15,
            right: size * 0.15,
            child: Text(
              '\$',
              style: TextStyle(
                fontSize: size * 0.2,
                color: logoColor.withOpacity(0.3),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            bottom: size * 0.15,
            left: size * 0.2,
            child: Text(
              '€',
              style: TextStyle(
                fontSize: size * 0.18,
                color: logoColor.withOpacity(0.3),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            bottom: size * 0.15,
            right: size * 0.2,
            child: Text(
              '£',
              style: TextStyle(
                fontSize: size * 0.18,
                color: logoColor.withOpacity(0.3),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          
          // Central exchange icon
          Container(
            width: size * 0.5,
            height: size * 0.5,
            decoration: BoxDecoration(
              color: logoColor,
              borderRadius: BorderRadius.circular(size * 0.1),
            ),
            child: Icon(
              Icons.swap_horiz_rounded,
              size: size * 0.3,
              color: const Color(0xFF1E88E5),
            ),
          ),
          
          // App name
          Positioned(
            bottom: -size * 0.15,
            child: Text(
              'ExchangeEase',
              style: TextStyle(
                fontSize: size * 0.12,
                fontWeight: FontWeight.bold,
                color: logoColor,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
