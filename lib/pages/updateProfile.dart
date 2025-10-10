import 'package:flutter/material.dart';
import 'package:project1/constants/colors.dart';
// import 'package:provider/provider.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

class UpdateprofilePage extends StatefulWidget {
  @override
  _UpdateprofileState createState() => _UpdateprofileState();
}

class _UpdateprofileState extends State<UpdateprofilePage> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  
  String? _selectedGender;
  final List<String> _genders = ['Male', 'Female', 'Other'];

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Update Profile',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              SizedBox(height: 20),
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.pink.shade100,
                    ),
                    child: CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage('assets/anh1.jpg'),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Text(
                'Anthony Huynh',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'anhuynh@gmail.com',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 32),
              _buildTextField(
                controller: _firstNameController,
                hintText: "What's your first name?",
              ),
              SizedBox(height: 16),
              _buildTextField(
                controller: _lastNameController,
                hintText: "And your last name?",
              ),
              SizedBox(height: 16),
              _buildPhoneField(),
              SizedBox(height: 16),
              _buildGenderDropdown(),
              SizedBox(height: 16),
              _buildDateField(),
              SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    print('Update Profile pressed');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Update Profile',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildPhoneField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: _phoneController,
        keyboardType: TextInputType.phone,
        decoration: InputDecoration(
          hintText: 'Phone number',
          hintStyle: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 14,
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 24,
                  height: 16,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Image.asset(
                    'assets/nigeria_flag.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.green,
                        child: Center(
                          child: Text(
                            '🇳🇬',
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(width: 8),
              ],
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildGenderDropdown() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: DropdownButtonFormField<String>(
        value: _selectedGender,
        hint: Text(
          'Select your gender',
          style: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 14,
          ),
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
        ),
        icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade400),
        items: _genders.map((String gender) {
          return DropdownMenuItem<String>(
            value: gender,
            child: Text(gender),
          );
        }).toList(),
        onChanged: (String? newValue) {
          setState(() {
            _selectedGender = newValue;
          });
        },
      ),
    );
  }

  Widget _buildDateField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: _dobController,
        readOnly: true,
        onTap: () => _selectDate(context),
        decoration: InputDecoration(
          hintText: 'What is your date of birth?',
          hintStyle: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 14,
          ),
          suffixIcon: Icon(Icons.calendar_today, color: AppColors.primaryColor, size: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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