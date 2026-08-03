import 'package:calculator/lifecycle.dart';
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget{
  const CalculatorScreen({super.key});
@override
State<CalculatorScreen> createState(){
  return _CalculatorScreenState();
}

}
class _CalculatorScreenState extends State<CalculatorScreen>{
  final _num1Controller = TextEditingController();
  final _num2Controller = TextEditingController();
  String _result="";

  void _calculate(String operation){
final _num1=double.tryParse(_num1Controller.text);
final _num2=double.tryParse(_num2Controller.text);
if (_num1 ==null || _num2==null)
{
setState(() {
  _result="Enter a valid number";
});
return;
}
setState(() {
  switch(operation)
  {
    case '+':
    _result=(_num1 + _num2).toString();
    break;

    case '-':
    _result=(_num1 - _num2).toString();
    break;

    case '*':
    _result=(_num1 * _num2).toString();
    break;

    case '/':
  _result = _num2 == 0 ? 'Cannot divide by zero' : (_num1 / _num2).toString();
  break;
  }
});
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Colors.pink.shade100,
        title: const Text('Calculator '),
      ),
      body: Container(
        padding: EdgeInsets.all(24),
      child: Column(
        children: [
          TextField(
            controller: _num1Controller,
            decoration: InputDecoration(
              labelText: 'Enter num 1',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
            keyboardType: TextInputType.numberWithOptions(decimal: true),
          ),

          SizedBox(height: 24),

          TextField(
            controller: _num2Controller,
            decoration: InputDecoration(
              labelText: 'Enter num 2',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
            keyboardType: TextInputType.numberWithOptions(decimal: true),
          ),

          SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children :[
              CalculatorButton(label: '+', onPressed: ()=> _calculate('+')),
              CalculatorButton(label: '-', onPressed: ()=> _calculate('-')),
              CalculatorButton(label: '*', onPressed: ()=> _calculate('*')),
              CalculatorButton(label: '/', onPressed: ()=> _calculate('/')),

            ]
          ), 

          SizedBox(height: 24,),

          Text(_result,style:TextStyle(fontSize: 20,fontWeight: FontWeight.bold, color: Colors.pink.shade300)),

          SizedBox(height: 64,),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal.shade100,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CounterScreen()),
              ); 
            }, 
            child: Text('lifecycle'), 
          ),
 
        ],
      )
      ),
    );
  }

  @override
  void dispose(){
    _num1Controller.dispose();
    _num2Controller.dispose();
    super.dispose();
  }
  
}

class CalculatorButton extends StatelessWidget{
  final String label;
  final VoidCallback onPressed;

  const CalculatorButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.pink.shade100,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      onPressed: onPressed,
      child: Text(label),
    );
  }
}