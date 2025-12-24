import 'package:flutter/material.dart';
import 'package:tourist/utils/constants.dart';

class CustomSearchBarWithBack extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextEditingController? controller;
  final VoidCallback? onBack;

  const CustomSearchBarWithBack({
    super.key,
    this.hintText = 'Search...',
    this.onChanged,
    this.onSubmitted,
    this.controller,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: Constants.colorSecondaryBackground, // full pill background
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: Constants.colorBlack,
            ),
            onPressed: onBack ?? () => Navigator.pop(context),
            splashRadius: 24,
          ),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              onSubmitted: onSubmitted,
              cursorColor: Constants.colorBlack,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Constants.colorBlack, // typed text color
              ),
              decoration: InputDecoration(
                // override global theme so it doesn't paint white
                filled: true,
                fillColor: Colors.transparent, // 👈 no white background

                hintText: hintText,
                hintStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Constants.colorBlack.withValues(alpha: 0.6),
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
    );
  }
}
