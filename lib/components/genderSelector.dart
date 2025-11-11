import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_style.dart';

class GenderSelector extends StatefulWidget {
  const GenderSelector({super.key});

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  bool isfemaleSelected = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _genderCard("assets/images/male.png", "HOMBRE"),
        _genderCard("assets/images/female.png", "MUJER"),
      ],
    );
  }

  Widget _genderCard(String imagePath, String genderText) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            if (genderText == "MUJER") {
              isfemaleSelected = true;
            } else {
              isfemaleSelected = false;
            }
          });
        },
        child: Padding(
          padding: const EdgeInsets.only(
            left: 8,
            right: 16,
            top: 16,
            bottom: 16,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: genderText == "MUJER"
                  ? isfemaleSelected
                        ? AppColor.backgroundComponentSelected
                        : AppColor.backgroundComponent
                  : isfemaleSelected
                  ? AppColor.backgroundComponent
                  : AppColor.backgroundComponentSelected,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Image.asset(imagePath, height: 100, color: Colors.white),
                  SizedBox(height: 8),
                  Text(genderText, style: TextStyles.bodyText),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
