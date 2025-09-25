import 'package:alcorgas/widgets/input.widget.dart';
import 'package:alcorgas/widgets/loading-button.widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';

class SubmitForm extends StatelessWidget {
  var gasCtrl = MoneyMaskedTextController();
  var alcCtrl = MoneyMaskedTextController();
  var busy = false;
  VoidCallback submitFunc;

  SubmitForm({
    super.key,
    required this.gasCtrl,
    required this.alcCtrl,
    required this.busy,
    required this.submitFunc,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Padding(
          padding: EdgeInsets.only(left: 30, right: 30),
          child: Input(ctrl: gasCtrl, label: "Gasolina"),
        ),
        Padding(
          padding: EdgeInsets.only(left: 30, right: 30),
          child: Input(ctrl: alcCtrl, label: "Álcool"),
        ),
        SizedBox(height: 25),
        LoadingButton(
          busy: busy,
          invert: false,
          text: "Calcular",
          func: submitFunc,
        ),
      ],
    );
  }
}
