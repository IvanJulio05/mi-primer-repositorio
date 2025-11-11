import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_style.dart';

class HeightSelector extends StatefulWidget {
  final Function(double) updateHeight;

  const HeightSelector({super.key,required this.updateHeight});
  

  @override
  State<HeightSelector> createState() => _HeightSelector();
}

class _HeightSelector extends State<HeightSelector> {
  double height = 170;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 16, top: 16, bottom: 16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.backgroundComponent,
          borderRadius: BorderRadius.circular(16),
        ),

        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Text("ALTURA", style: TextStyles.bodyText),
              Text("${height.toStringAsFixed(0)} cm", style: TextStyles.numberText),
              Slider(
                value: height,
                onChanged: (value) {
                  setState(() {
                    height = value;
                    widget.updateHeight(height);
                  });
                },
                min: 150,
                max: 220,
                divisions: 70,
                activeColor: AppColor.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
