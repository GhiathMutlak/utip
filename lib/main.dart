import 'package:flutter/material.dart';
import 'package:utip/widgets/PersonCounter.dart';
import 'package:utip/widgets/TipSlider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTip',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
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
  double billAmount = 0.0;
  int personCount = 1;
  double tipPercentage = 0.0;

  void incrementPerson() {
    setState(() {
      personCount++;
    });
  }

  void decrementPerson() {
    if (personCount > 1) {
      setState(() {
        personCount--;
      });
    }
  }

  double calculateTotalPerPerson() {
    double totalTip = billAmount * tipPercentage;
    double totalBill = billAmount + totalTip;
    return (totalBill / personCount);
  }

  double calculateTotalTip() {
    return billAmount * tipPercentage;
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    double totalPerPerson = calculateTotalPerPerson();
    double totalTip = calculateTotalTip();

    return Scaffold(
      appBar: AppBar(title: const Text('UTip')),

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
                  "\$${totalPerPerson.toStringAsFixed(2)}",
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
                    setState(() {
                      billAmount = value.isEmpty ? 0.0 : double.parse(value);
                    });
                  },
                ),

                PersonCounter(
                  personCount: personCount,
                  theme: theme,
                  onIncrementPerson: incrementPerson,
                  onDecrementPerson: decrementPerson,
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
                      "\$${totalTip.toStringAsFixed(2)}",
                      style: theme.textTheme.labelLarge,
                    ),

                  ],
                ),

                TipSlider(
                  tipPercentage: tipPercentage,
                  onTipChanged: (value) {
                    setState(() {
                      tipPercentage = value;
                    });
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
