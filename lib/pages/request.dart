import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

class RequestsPage extends StatelessWidget {
  const RequestsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.purple.shade50,
      child: const Center(
        child: Text(
          'Requests Page',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}


// 1: setState()

// class CounterWidget extends StatefulWidget {
//   @override
//   _CounterWidgetState createState() => _CounterWidgetState();
// }

// class _CounterWidgetState extends State<CounterWidget> {
//   int _counter = 0;

//   void _increment() {
//     setState(() { _counter++; });  // Trigger rebuild
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text('Counter: $_counter'),
//         ElevatedButton(onPressed: _increment, child: Text('Increment')),
//       ],
//     );
//   }
// }

// 2: InheritedWidget

// class MyInheritedWidget extends InheritedWidget {
//   final int counter;
//   final Function(int) updateCounter;

//   const MyInheritedWidget({
//     super.key,
//     required this.counter,
//     required this.updateCounter,
//     required super.child,
//   });

//   static MyInheritedWidget? of(BuildContext context) =>
//       context.dependOnInheritedWidgetOfExactType<MyInheritedWidget>();

//   @override
//   bool updateShouldNotify(MyInheritedWidget oldWidget) =>
//       counter != oldWidget.counter;  
// }

// class CounterApp extends StatefulWidget {
//   @override
//   _CounterAppState createState() => _CounterAppState();
// }

// class _CounterAppState extends State<CounterApp> {
//   int _counter = 0;

//   void _updateCounter(int value) {
//     setState(() { _counter = value; });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MyInheritedWidget(
//       counter: _counter,
//       updateCounter: _updateCounter,
//       child: Column(
//         children: [
//           CounterDisplay(),
//           CounterButton(),
//         ],
//       ),
//     );
//   }
// }

// class CounterDisplay extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     final inherited = MyInheritedWidget.of(context)!;
//     return Text('Counter: ${inherited.counter}');
//   }
// }

// class CounterButton extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     final inherited = MyInheritedWidget.of(context)!;
//     return ElevatedButton(
//       onPressed: () => inherited.updateCounter(inherited.counter + 1),
//       child: Text('Increment'),
//     );
//   }
// }

// void main() => runApp(MaterialApp(home: CounterApp()));


// 3: Provider

// class CounterModel extends ChangeNotifier {
//   int _counter = 0;
//   int get counter => _counter;

//   void increment() {
//     _counter++;
//     notifyListeners();  
//   }
// }

// void main() {
//   runApp(
//     ChangeNotifierProvider(
//       create: (_) => CounterModel(),
//       child: MaterialApp(home: CounterApp()),
//     ),
//   );
// }

// class CounterApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Consumer<CounterModel>(
//               builder: (context, model, child) => Text('Counter: ${model.counter}'),
//             ),
//             ElevatedButton(
//               onPressed: () => context.read<CounterModel>().increment(),
//               child: Text('Increment'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// 4: Riverpod


// final counterProvider = StateProvider<int>((ref) => 0);

// void main() {
//   runApp(ProviderScope(child: MaterialApp(home: CounterApp())));
// }

// class CounterApp extends ConsumerWidget {
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final counter = ref.watch(counterProvider);  // Theo dõi state
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text('Counter: $counter'),
//             ElevatedButton(
//               onPressed: () => ref.read(counterProvider.notifier).state++,
//               child: Text('Increment'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// 5: Bloc

// abstract class CounterEvent {}
// class IncrementEvent extends CounterEvent {}

// class CounterState {
//   final int counter;
//   CounterState(this.counter);
// }

// class CounterBloc extends Bloc<CounterEvent, CounterState> {
//   CounterBloc() : super(CounterState(0)) {
//     on<IncrementEvent>((event, emit) => emit(CounterState(state.counter + 1)));
//   }
// }

// void main() {
//   runApp(MaterialApp(
//     home: BlocProvider(
//       create: (_) => CounterBloc(),
//       child: CounterApp(),
//     ),
//   ));
// }

// class CounterApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             BlocBuilder<CounterBloc, CounterState>(
//               builder: (context, state) => Text('Counter: ${state.counter}'),
//             ),
//             ElevatedButton(
//               onPressed: () => context.read<CounterBloc>().add(IncrementEvent()),
//               child: Text('Increment'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }