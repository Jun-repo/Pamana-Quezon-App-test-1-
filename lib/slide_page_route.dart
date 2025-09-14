// lib/slide_page_route.dart
import 'package:flutter/material.dart';

enum TransitionType {
  slideFromBottom,
  slideFromRight,
  slideFromLeft,
  fade,
  scale,
  rotate,
  slideFade,
}

class SlidePageRoute extends PageRouteBuilder {
  final Widget page;
  final TransitionType transitionType;

  SlidePageRoute({
    required this.page,
    this.transitionType = TransitionType.slideFromBottom,
  }) : super(
         transitionDuration: const Duration(milliseconds: 500),
         reverseTransitionDuration: const Duration(milliseconds: 400),
         pageBuilder: (context, animation, secondaryAnimation) => page,
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           const curve = Curves.easeInOutCubic;

           var fadeTween = Tween<double>(
             begin: 0.0,
             end: 1.0,
           ).chain(CurveTween(curve: curve));
           var scaleTween = Tween<double>(
             begin: 0.9,
             end: 1.0,
           ).chain(CurveTween(curve: curve));
           var rotateTween = Tween<double>(
             begin: -0.1,
             end: 0.0,
           ).chain(CurveTween(curve: curve));

           // Use the transitionType directly instead of casting child
           switch (transitionType) {
             case TransitionType.slideFromRight:
               return SlideTransition(
                 position: animation.drive(
                   Tween(
                     begin: const Offset(1.0, 0.0),
                     end: Offset.zero,
                   ).chain(CurveTween(curve: curve)),
                 ),
                 child: child,
               );
             case TransitionType.slideFromLeft:
               return SlideTransition(
                 position: animation.drive(
                   Tween(
                     begin: const Offset(-1.0, 0.0),
                     end: Offset.zero,
                   ).chain(CurveTween(curve: curve)),
                 ),
                 child: child,
               );
             case TransitionType.fade:
               return FadeTransition(
                 opacity: animation.drive(fadeTween),
                 child: child,
               );
             case TransitionType.scale:
               return ScaleTransition(
                 scale: animation.drive(scaleTween),
                 child: child,
               );
             case TransitionType.rotate:
               return RotationTransition(
                 turns: animation.drive(rotateTween),
                 child: child,
               );
             case TransitionType.slideFade:
               return SlideTransition(
                 position: animation.drive(
                   Tween(
                     begin: const Offset(0.0, 1.0),
                     end: Offset.zero,
                   ).chain(CurveTween(curve: curve)),
                 ),
                 child: FadeTransition(
                   opacity: animation.drive(fadeTween),
                   child: child,
                 ),
               );
             case TransitionType.slideFromBottom:
               return SlideTransition(
                 position: animation.drive(
                   Tween(
                     begin: const Offset(0.0, 1.0),
                     end: Offset.zero,
                   ).chain(CurveTween(curve: curve)),
                 ),
                 child: child,
               );
           }
         },
       );
}
