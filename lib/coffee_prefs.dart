import 'package:flutter/material.dart';
import 'package:coffee_dash/styled_body_text.dart';
import 'package:coffee_dash/styled_button.dart';

class CoffeePrefs extends StatefulWidget {
  const CoffeePrefs({super.key});

  @override
  State<CoffeePrefs> createState() => _CoffeePrefsState();
}

class _CoffeePrefsState extends State<CoffeePrefs> {
  int strength = 1;
  int sugar = 0;

  void increaseCoffee() {
    setState(() {
      strength = strength < 5 ? strength + 1 : 1;
    });
  }

  void increaseSugar() {
    setState(() {
      sugar = sugar < 5 ? sugar + 1 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(children: [
          StyledBodyText("Strength: "),
          for (int i = 0; i < strength; i++) ...[
            Image.asset(
              'assets/img/coffee_bean.png',
              width: 25,
              color: Colors.brown[100],
              colorBlendMode: BlendMode.multiply,
            ),
          ],
          const Expanded(child: SizedBox()),
          StyledButton(
            onPressed: increaseCoffee,
            child: const Text("+"),
          )
        ]),
        Row(children: [
          StyledBodyText("Sugars: "),
          if (sugar == 0) const Text("No Sugar"),
          for (int i = 0; i < sugar; i++)
            Image.asset(
              'assets/img/sugar_cube.png',
              width: 25,
              color: Colors.brown[100],
              colorBlendMode: BlendMode.multiply,
            ),
          const Expanded(child: SizedBox()),
          StyledButton(
            onPressed: increaseSugar,
            child: const Text("+"),
          )
        ]),
      ],
    );
  }
}
