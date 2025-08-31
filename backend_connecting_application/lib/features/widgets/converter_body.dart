import 'dart:convert';
import 'dart:developer';

import 'package:backend_connecting_application/features/bloc/converter_bloc.dart';
import 'package:backend_connecting_application/repos/converter_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConverterBody extends StatelessWidget {
 
  final bool isNumber;
  const ConverterBody({super.key, required this.isNumber});

  @override
  Widget build(BuildContext context) {
     ConverterBloc converterBloc = ConverterBloc();
     var data = '';
    return Center(
      child: Container(
        padding: EdgeInsets.only(left: 20, right: 20),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 80),
              child: TextFormField(
                decoration: InputDecoration(
                  labelText:
                      isNumber ? "Enter the Number" : "Enter the Character",
                ),
                textInputAction: TextInputAction.none,
                keyboardType:
                    isNumber ? TextInputType.number : TextInputType.name,
                onChanged: (value){
                      data= value;
                },
              ),
            ),
            SizedBox(height: 30),
            BlocConsumer<ConverterBloc, ConverterState>(
              bloc: converterBloc,
              listenWhen: (previous, current) => current is! ConverterState,
              buildWhen: (previous, current) => current is ConverterState,
              listener: (context, state) {
                // TODO: implement listener
              },
              builder: (context, state) {
                return Column(
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        converterBloc.add(SubmitClickedEvent(data: data));
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                      child: Text(
                        isNumber ? "Show the Character" : "Show the Ascii Value",
                      ),
                    ),
                    SizedBox(height: 30),
                    if (state is ConvertedDataLoadedState)
                      Text(state.ouput)
                    else
                      SizedBox.shrink(),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
