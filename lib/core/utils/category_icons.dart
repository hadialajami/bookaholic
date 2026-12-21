import 'package:flutter/material.dart';

const List<IconData> _icons = [
  Icons.auto_stories_outlined,
  Icons.history_rounded,
  Icons.science_outlined,
  Icons.code_rounded,
  Icons.lightbulb_outline_rounded,
  Icons.edit_outlined,
];

/// أيقونة التصنيف حسب رقمه (الباك ما يرجّع أيقونة، فنوزّعها بالتدوير)
IconData categoryIcon(int id) => _icons[(id - 1).abs() % _icons.length];