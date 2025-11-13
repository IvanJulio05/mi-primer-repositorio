import 'dart:math';

import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_style.dart';

class ImcResultScreen extends StatelessWidget {

  final double height;
  final int weight;

  const ImcResultScreen({super.key,required this.height,required this.weight});

  @override
  Widget build(BuildContext context) {

    double imc = (weight)/(pow(height/100, 2));
    print("peso: $weight");
    print("altura: $height");
    print("imc = $imc");    
    Imc myImc = classifyImc(imc);

    return Scaffold(
      backgroundColor: AppColor.background,
      body: Padding(
        padding: const EdgeInsets.only(top: 60),
        child: Column(
          children: [
            Text(
              "tu resultado",
              style: TextStyle(
                color: Colors.white,
                fontSize: 35,
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Container(
                  color: AppColor.backgroundComponent,
                  width: double.infinity,
              
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 10),
                      Text(
                        myImc.title,
                        style: TextStyle(
                          color: myImc.color,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(myImc.imc.toStringAsFixed(2), style: TextStyles.numberText),
                      SizedBox(height: 20),
                      Text(myImc.message,style: TextStyles.bodyText,),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15,bottom: 15,right: 10,left: 10),
              child: ElevatedButton(onPressed: (){
                Navigator.pop(context);
              },style: ElevatedButton.styleFrom(backgroundColor: AppColor.backgroundButton,foregroundColor: Colors.white,minimumSize: Size(double.infinity, 60),shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))), child: Text("Recalcular",style: TextStyle(fontSize: 18),),),
            )
          ],
          
        ),
      ),
    );
  }


  Imc classifyImc(double imc){

    if(imc < 18.5){
      return Imc(imc, "Bajo de peso","estas bajo de peso para tu altura",Colors.yellowAccent);
    }
    if(imc >= 18.5 && imc <=24.9){
      return Imc(imc, "Normal","Estas en optimas condiciones",Colors.green);
    }
    else{
      return Imc(imc, "Sobre peso","Estas en sobre peso para tu altura",Colors.red);
    }

  }

  
}

class Imc{

  double imc;
  String title;
  String message;
  Color color;

  Imc(this.imc,this.title,this.message,this.color);

}
