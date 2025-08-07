
import 'package:flutter/material.dart';
import 'package:tourist/new_layout/utils/constants.dart';

class CustomSearchBar extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextEditingController? controller;

  const CustomSearchBar({
    super.key,
    this.hintText = 'Search...',
    this.onChanged,
    this.onSubmitted,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Constants.colorSecondaryBackground,
        borderRadius: BorderRadius.circular(40),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        decoration: InputDecoration(
          icon: const Icon(Icons.search_rounded, color: Constants.colorBlack,),
          fillColor: Constants.colorSecondaryBackground,
          filled: true,
          contentPadding: EdgeInsets.zero,
          hintText: hintText,
          border: InputBorder.none,
          hintStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Constants.colorBlack.withValues(alpha: 0.6)
          ),
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}