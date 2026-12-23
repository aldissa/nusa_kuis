import 'package:flutter/material.dart';

const Curve motionCurve = Curves.easeInOut;

Duration motionDuration(BuildContext context, Duration duration) {
  return MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
}
