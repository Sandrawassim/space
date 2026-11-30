import 'package:flutter/material.dart';

import '../colors.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final void Function()? onpress;
  final bool showIcon;
  const CustomButton({
    super.key,
    required this.label,
    this.onpress,
    this.showIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: .symmetric(vertical: 18, horizontal: 26),
        backgroundColor: AppColors.orange,
      ),
      onPressed: onpress,
      child: Row(
        children: [
          Text(label, style: AppFonts.button20s),
          Spacer(),
          if (showIcon)
            Icon(Icons.arrow_forward, color: AppColors.white, size: 28),
        ],
      ),
    );
  }
}
