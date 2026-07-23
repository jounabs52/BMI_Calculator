import 'package:flutter/material.dart';

import '../components/bottom_button.dart';
import '../components/reusable_card.dart';
import '../constants.dart';

class ResultPage extends StatelessWidget {
  ResultPage({required this.resultText,required this.bmiResult,required this.interpretationResult});

  final String bmiResult;
  final String resultText;
  final String interpretationResult;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("BMI Calculator")
      ),
      body: Column(
        // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget> [
          Expanded(
              child: Container(
                padding: EdgeInsets.all(15),
                alignment: Alignment.bottomLeft,
                child: Text(
                  "YOUR RESULT",
                  style: kTitleTextStyle,
                ),
              )
          ),
          Expanded(
            flex: 5,
              child: ReusableCard(
                colour: kActiveCardColor,
                onPress: (){

                },
                cardChild: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(resultText,
                      style: kResultTextStyle,
                    ),
                    Text(bmiResult,
                    style: kBMITextStyle,
                    ),
                    Text(interpretationResult,
                      style: kBodyTextStyle,
                    )
                  ],
                )
              )
          ),
          BottomButton(
              ButtonTitle: "RE-CALCULATE",
              onTap: (){
            Navigator.pop(context);
          })
        ],
      ),
    );
  }
}
