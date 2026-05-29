import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: CounterApp(),
  ));
}

class CounterApp extends StatefulWidget {
  @override
  _CounterAppState createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _counter = 0;
  int _previousCounter = 0; // Для истории

  final int _minLimit = -10;
  final int _maxLimit = 10;

  void _increment() {
    setState(() {
      if (_counter < _maxLimit) {
        _previousCounter = _counter;
        _counter++;
      }
    });
  }

  void _decrement() {
    setState(() {
      if (_counter > _minLimit) {
        _previousCounter = _counter;
        _counter--;
      }
    });
  }

  void _reset() {
    setState(() {
      _previousCounter = _counter;
      _counter = 0;
    });
  }

  Color _getCounterColor() {
    if (_counter > 0) {
      return Colors.green;
    } else if (_counter < 0) {
      return Colors.red;
    } else {
      return Colors.blue;
    }
  }

  String _getMessage() {
    if (_counter > 0) {
      return "Положительное число";
    } else if (_counter < 0) {
      return "Отрицательное число";
    } else {
      return "Ноль";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Счетчик'),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Предыдущее значение
              Text(
                'Предыдущее значение: $_previousCounter',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              SizedBox(height: 20),
              // Значение счетчика
              Text(
                '$_counter',
                style: TextStyle(
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                  color: _getCounterColor(),
                ),
              ),
              SizedBox(height: 10),
              // Сообщение
              Text(
                _getMessage(),
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(height: 30),
              // Кнопки
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: _increment,
                    child: Text('+1'),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _decrement,
                    child: Text('-1'),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _reset,
                    child: Text('Сброс'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}