import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:utip/model/CalculatorModel.dart';
import 'package:utip/model/ThemeProvider.dart';
import 'package:utip/widgets/PersonCounter.dart';
import 'package:utip/widgets/TipSlider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CalculatorModel()),
        ChangeNotifierProvider(create: (context) => ThemeProvider())
      ],
      child: const MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTip',
      theme: Provider.of<ThemeProvider>(context).getCurrentTheme(),
      home: const UTip(),
    );
  }
}

class UTip extends StatefulWidget {
  const UTip({super.key});

  @override
  State<UTip> createState() => _UTipState();
}

class _UTipState extends State<UTip> {

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    CalculatorModel calculatorModel = Provider.of<CalculatorModel>(context);
    ThemeProvider themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('UTip'),
        actions: [
          IconButton(
            icon: themeProvider.isDarkTheme ? Icon(Icons.nightlight_round) :  Icon(Icons.wb_sunny),
            onPressed: () {
              themeProvider.toggleTheme();
            },
          )
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,

        children: [
          Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(20),

            child: Column(
              children: [

                Text(
                  "Total Per Person",
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onPrimary,
                  ),
                ),

                Text(
                  "\$${calculatorModel.calculateTotalPerPerson().toStringAsFixed(2)}",
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: theme.colorScheme.onPrimary,
                  ),
                ),

              ],
            ),
          ),

          Container(
            decoration: BoxDecoration(
              border: Border.all(color: theme.colorScheme.primary, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.all(16),
            child: Column(
              children: [

                TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.attach_money),
                    labelText: "Bill Amount",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    calculatorModel.setBillAmount(double.parse(value));
                  },
                ),

                PersonCounter(
                  personCount: calculatorModel.personCount,
                  theme: theme,
                  onIncrementPerson: calculatorModel.incrementPerson,
                  onDecrementPerson: calculatorModel.decrementPerson,
                ),

                // Tip Amount
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Text(
                      "Tip",
                      style: theme.textTheme.labelLarge,
                    ),

                    Text(
                      "\$${calculatorModel.calculateTotalTip().toStringAsFixed(2)}",
                      style: theme.textTheme.labelLarge,
                    ),

                  ],
                ),

                TipSlider(
                  tipPercentage: calculatorModel.tipPercentage,
                  onTipChanged: (value) {
                    calculatorModel.setTipPercentage(value);
                  },
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
