




import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TestPage extends StatefulWidget{
  static String routeName="test_page";

  const TestPage();

  @override
  State<StatefulWidget> createState() =>_TestPage();
}

class _TestPage extends State<TestPage>{
  TextEditingController _controllerA=TextEditingController();
  TextEditingController _controllerB=TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Column(
        children: [
          SizedBox(height: 40,),
          TextField(
            controller: _controllerA,
            onChanged: (value){
              _controllerB.text=_controllerB.value.copyWith(
                text: value+"ABC",
                selection: TextSelection.collapsed(
                  offset: value.isEmpty
                      ? 0
                      : (value+"ABC").length,
                ),
              ).text;
            },
          ),
          SizedBox(height: 20,),
          TextField(
            controller: _controllerB,
            onChanged: (value){
              _controllerA.text=_controllerA.value.copyWith(
                text: value+"123",
                selection: TextSelection.collapsed(
                  offset: value.isEmpty
                      ? 0
                      : (value+"123").length,
                ),
              ).text;
            },
          ),
        ],
      )),
    );
  }
}