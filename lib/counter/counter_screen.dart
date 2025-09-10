import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_basic_examples/counter/counter_provider.dart';

//With stateless widget we are not able to change state of the widget while rebuilding it amy times
// the values remained const
// mutable

// class CounterScreen extends StatelessWidget {
//   CounterScreen({super.key});

//   int count = 0;

//   @override
//   Widget build(BuildContext context) {
//     print(" App build");
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: Text('Counter App', style: TextStyle(color: Colors.white)),
//       ),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Center(child: Text('$count', style: TextStyle(fontSize: 50))),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.blue,
//         elevation: 0,
//         onPressed: () {
//           count++;
//           print("Count value : ${count++}");
//         },
//         child: Icon(Icons.add, color: Colors.white),
//       ),
//     );
//   }
// }

//With stateful widget we are handling the states of ui
//Using setState((){}) it is handling it but still the whole screen is
//rebuilding again and again which consumes more RAM and compromise the eficiency.
//instead of rebuilding certain widget it is rebuilding the whole ui which is not correct way for lengthy projects

// class CounterScreen extends StatefulWidget {
//   const CounterScreen({super.key});

//   @override
//   State<CounterScreen> createState() => _CounterScreenState();
// }

// class _CounterScreenState extends State<CounterScreen> {
//   int count = 0;

//   @override
//   Widget build(BuildContext context) {
//     print(" App build");
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: Text('Counter App', style: TextStyle(color: Colors.white)),
//       ),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Center(child: Text('$count', style: TextStyle(fontSize: 50))),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.blue,
//         elevation: 0,
//         onPressed: () {
//           count++;
//           print("Count value : ${count}");
//           setState(() {});
//         },
//         child: Icon(Icons.add, color: Colors.white),
//       ),
//     );
//   }
// }

//Providers

// class CounterScreen extends StatefulWidget {
//   const CounterScreen({super.key});

//   @override
//   State<CounterScreen> createState() => _CounterScreenState();
// }

// class _CounterScreenState extends State<CounterScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<CounterProvider>(context, listen: true);

//     print(" App build");
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: Text('Counter App', style: TextStyle(color: Colors.white)),
//       ),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Center(
//             child: Text('${provider.count}', style: TextStyle(fontSize: 50)),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.blue,
//         elevation: 0,
//         onPressed: () {
//           provider.increment();
//           print("Count value : ${provider.count}");
//         },
//         child: Icon(Icons.add, color: Colors.white),
//       ),
//     );
//   }
// }

//Provider using consumer to not to rebuild whole ui and other widgets just only the certain widget
//this is very optimized way

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  @override
  Widget build(BuildContext context) {
    print(" App build");
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Counter App', style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Consumer<CounterProvider>(
              builder: (context, value, child) {
                return Text('${value.count}', style: TextStyle(fontSize: 50));
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Consumer<CounterProvider>(
        builder: (context, value, child) {
          return FloatingActionButton(
            backgroundColor: Colors.blue,
            elevation: 0,
            onPressed: () {
              value.increment();
              print("Count value : ${value.count}");
            },
            child: Icon(Icons.add, color: Colors.white),
          );
        },
      ),
    );
  }
}
