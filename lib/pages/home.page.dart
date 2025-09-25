import 'package:alcorgas/widgets/logo.widget.dart';
import 'package:alcorgas/widgets/submit-form.dart';
import 'package:alcorgas/widgets/success.widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  MoneyMaskedTextController _gasCtrl = MoneyMaskedTextController();
  MoneyMaskedTextController _alcCtrl = MoneyMaskedTextController();
  bool _busy = false;
  bool _completed = false;
  String _resultText = "";
  Color _color = Colors.deepPurple;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: AnimatedContainer(
        duration: Duration(milliseconds: 1200),
        color: _color,
        child: ListView(
          children: <Widget>[
            Logo(),
            _completed
                ? Success(reset: reset, result: _resultText)
                : SubmitForm(
                    gasCtrl: _gasCtrl,
                    alcCtrl: _alcCtrl,
                    busy: _busy,
                    submitFunc: calculate,
                  ),
          ],
        ),
      ),
    );
  }

  Future calculate() {
    double alc = double.parse(_alcCtrl.text.replaceAll(",", ".")) / 100;
    double gas = double.parse(_gasCtrl.text.replaceAll(",", ".")) / 100;
    double res = alc / gas;

    setState(() {
      _completed = false;
      _busy = true;
      _color = Colors.deepPurpleAccent;
    });

    return Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        if (res >= 0.7) {
          _resultText = "Compensa utilizar Gasolina";
        } else {
          _resultText = "Compensa utilizar Álcool";
        }
        _busy = false;
        _completed = true;
      });
    });
  }

  reset() {
    setState(() {
      _completed = false;
      _busy = false;
      _gasCtrl = MoneyMaskedTextController();
      _alcCtrl = MoneyMaskedTextController();
      _color = Colors.deepPurple;
    });
  }
}
