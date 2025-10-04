import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart' show BuildContext;

extension Translations on String {
  String trans({
    List<String>? args,
    Map<String, String>? namedArgs,
    String? gender,
    BuildContext? context,
  }) => (this).tr(
    args: args,
    namedArgs: namedArgs,
    gender: gender,
    context: context,
  );

  String pluralize(
      num value, {
        List<String>? args,
        BuildContext? context,
        Map<String, String>? namedArgs,
        String? name,
        NumberFormat? format,
      }) => (this).plural(
    value,
    args: args,
    context: context,
    namedArgs: namedArgs,
    name: name,
    format: format,
  );
}