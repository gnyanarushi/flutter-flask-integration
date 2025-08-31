import 'package:backend_connecting_application/features/widgets/converter_body.dart';
import 'package:flutter/material.dart';

class AsciiConverter extends StatefulWidget {
  const AsciiConverter({super.key});

  @override
  State<AsciiConverter> createState() => _AsciiConverterState();
}

class _AsciiConverterState extends State<AsciiConverter> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal.shade300,
          title: Text("Ascii Converter Application"),
          bottom: TabBar(
            padding: EdgeInsets.all(10),
            tabs: [
              
              Container(
                child: Text(
                  "Character to Number",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                child: Text(
                  "Number To Character",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),

        body: TabBarView(children: [
          ConverterBody(isNumber: false),
          ConverterBody(isNumber: true)

        ]),
      ),
    );
  }
}
