import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_style.dart';

class ImcResultScreen extends StatelessWidget {
  const ImcResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                        "Sobre peso",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text("25.6", style: TextStyles.numberText),
                      SizedBox(height: 20),
                      Text("estas en sobre peso para tu altura",style: TextStyles.bodyText,),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15,bottom: 15,right: 10,left: 10),
              child: ElevatedButton(onPressed: (){},style: ElevatedButton.styleFrom(backgroundColor: AppColor.backgroundButton,foregroundColor: Colors.white,minimumSize: Size(double.infinity, 60),shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))), child: Text("Recalcular",style: TextStyle(fontSize: 18),),),
            )
          ],
          
        ),
      ),
    );
  }
}
