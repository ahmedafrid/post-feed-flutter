import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';

bool hasTimeExpired(
  DateTime lastFetchedTime,
  int duration,
) {
  final expiryTime = lastFetchedTime.add(Duration(minutes: duration));
  return DateTime.now().isBefore(expiryTime);
}

DateTime? stringToDate(String date) {
  return DateTime.parse(date);
}
