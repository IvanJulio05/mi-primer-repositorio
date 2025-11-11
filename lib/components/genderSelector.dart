import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_style.dart';

// ignore: must_be_immutable
class GenderSelector extends StatefulWidget {

  bool isfemaleSelected = false;
  Function(bool) updateGender;

  GenderSelector({super.key,required this.isfemaleSelected, required this.updateGender});

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {

  @override
  Widget build(BuildContext context) {

    
    
    return Row(
      children: [
        _genderCard("assets/images/male.png", "HOMBRE", widget.isfemaleSelected),
        _genderCard("assets/images/female.png", "MUJER", widget.isfemaleSelected),
      ],
    );
  }

  Widget _genderCard(String imagePath, String genderText,bool isfemaleSelected) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          
          if (genderText == "MUJER") {
            isfemaleSelected = true;
          widget.updateGender(isfemaleSelected);
          } else {
            isfemaleSelected = false;
            widget.updateGender(isfemaleSelected);
          }
          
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
