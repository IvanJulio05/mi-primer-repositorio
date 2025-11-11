import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_style.dart';

class NumberSelector extends StatefulWidget {

  final Function(int,int) updateWeightAge;

  const NumberSelector({super.key,required this.updateWeightAge});

  @override
  State<NumberSelector> createState() => _NumberSelectorState();
}

class _NumberSelectorState extends State<NumberSelector> {
  int weight = 50;
  int age = 15;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [_buildNumberSelector("PESO"), _buildNumberSelector("EDAD")],
    );
  }

  Widget _buildNumberSelector(String typeNumber) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 8, right: 16, top: 16, bottom: 16),
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.backgroundComponent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(typeNumber, style: TextStyles.bodyText),
                typeNumber == "PESO"
                    ? Text("$weight kg", style: TextStyles.numberText)
                    : Text("$age", style: TextStyles.numberText),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          if (typeNumber == "PESO") {
                            weight++;
                          } else {
                            age++;
                          }
                        widget.updateWeightAge(weight,age);
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor: AppColor.backgroundButton,
                        foregroundColor: Colors.white,
                      ),
                      child: Icon(Icons.add),
                    ),
                    SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          if (typeNumber == "PESO") {
                            if (weight > 0) {
                              weight--;
                            }
                          } else {
                            if (age > 0) {
                              age--;
                            }
                          }
                          widget.updateWeightAge(weight,age);
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor: AppColor.backgroundButton,
                        foregroundColor: Colors.white,
                      ),
                      child: Icon(Icons.remove),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
