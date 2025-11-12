import 'package:flutter/material.dart';
import 'package:imc_calculator/components/genderSelector.dart';
import 'package:imc_calculator/components/height_selector.dart';
import 'package:imc_calculator/components/number_selector.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/screens/imc_result_screen.dart';

class ImcHomeScreen extends StatefulWidget {
  const ImcHomeScreen({super.key});

  @override
  State<ImcHomeScreen> createState() => _ImcHomeScreenState();
}

class _ImcHomeScreenState extends State<ImcHomeScreen> {

  bool isfemaleSelected = false;
  double height = 170;
  int weight = 50;
  int age = 15;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GenderSelector(isfemaleSelected: this.isfemaleSelected,updateGender: (value){
          setState(() {
            this.isfemaleSelected = value;
          });
        },),
        HeightSelector(updateHeight: (value){height = value;},),
        NumberSelector(updateWeightAge: (weight,age){this.weight = weight;this.age=age;}),
        Spacer(),
        Padding(
          padding: const EdgeInsets.only(bottom: 16.0,right: 10, left: 10),
          child: ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>ImcResultScreen(height: height,weight: weight,)));

          },style: ElevatedButton.styleFrom( backgroundColor: AppColor.backgroundButton,foregroundColor: Colors.white,minimumSize: Size(double.infinity, 60),shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))), child: Text("Calcular", style: TextStyle(fontSize: 18),)),
        )
      ],
    );
  }
}