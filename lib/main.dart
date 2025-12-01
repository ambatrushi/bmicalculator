import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter BMI Calculator',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.green)),
      home: const MyHomePage(title: 'BMI Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var wtController = TextEditingController();
  var ftController = TextEditingController();
  var inController = TextEditingController();
  var result = "";


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Container(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Text('BMI', style: TextStyle(fontSize: 34,
                  fontWeight: FontWeight.w300),),

              SizedBox(height: 24),

              TextField(
                controller: wtController,
                decoration: InputDecoration(
                  label: Text('Enter your Weight (in kgs'),
                  prefixIcon: Icon(Icons.line_weight),
                ),
                keyboardType: TextInputType.number,
              ),

              SizedBox(height: 11),

              TextField(
                controller: ftController,
                decoration: InputDecoration(
                  label: Text('Enter your height (in feet)'),
                  prefixIcon: Icon(Icons.height),
                ),
                keyboardType: TextInputType.number,
              ),

              SizedBox(height: 11),

              TextField(
                controller: inController,
                decoration: InputDecoration(
                  label: Text('Enter your height (in inch )'),
                  prefixIcon: Icon(Icons.height),
                ),
                keyboardType: TextInputType.number,
              ),

              SizedBox(height: 25),

              ElevatedButton(onPressed: () {
                var wt = wtController.text.toString();
                var ft = ftController.text.toString();
                var inch = inController.text.toString();

                if(wt!="" && ft!="" && inch!=""){

                  var iWt = int.parse(wt);
                  var iFt = int.parse(ft);
                  var iInch = int.parse(inch);

                  var tInch = (iFt*12) + iInch;

                  var tCm = tInch*2.54;

                  var tM = tCm/100;

                  var bmi = iWt/(tM*tM);

                  var msg = "";


                  if(bmi>25){
                    msg = "you are OverWeight!!";
                  } else if(bmi<18) {
                    msg = "you are UnderWeight!!";
                  }else {
                    msg = "you are Healthyy";
                  }

                  setState(() {
                    result = '$msg \n Your BMI is: ${bmi.toStringAsFixed(2)}';
                  });


                }else {
                  setState(() {
                    result = "Please fill all the required blanks!!";
                  });

                }

              }, child: Text('Calculate')),

              Text(result, style: TextStyle(fontSize: 19),),


            ],
          ),
        ),
      ),
    );
  }
}
