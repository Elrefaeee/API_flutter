import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(title: 'Login Screen'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => MyHomePageState();
}

class MyHomePageState extends State<MyHomePage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String message = '';
  Color messageColor = Colors.red;
  bool isProgress = false;

  bool emailCheck(String email) {
    return RegExp(
            r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
        .hasMatch(email);
  }

  bool passwordCheck(String password) {
    return (password.length >= 6);
  }

  void login() {
    final email = emailController.text;
    final password = passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      setState(() {
        message = 'Please enter valid email and password.';
      });
    } else if (emailCheck(email) && passwordCheck(password)) {
      setState(() {
        isProgress = true;
        message = 'Correct login credentials';
        messageColor = Colors.green;
      });
      Future.delayed(const Duration(seconds: 1), () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const FoodMenu()),
        );
        setState(() {
          isProgress = false;
        });
      });
    } else if (!emailCheck(email)) {
      setState(() {
        message = 'Invalid login email.';
      });
    } else if (!passwordCheck(password)) {
      setState(() {
        message = 'Invalid login password.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(children: [
            SizedBox(
              width: 300,
              child: TextField(
                controller: emailController,
                obscureText: false,
                showCursor: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Email',
                ),
              ),
            ),
            const SizedBox(height: 50),
            SizedBox(
              width: 300,
              child: TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Password',
                ),
              ),
            ),
            const SizedBox(height: 30),
            isProgress
                ? CircularProgressIndicator()
                : TextButton(
                    onPressed: login,
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        fontSize: 18,
                        fontFamily: 'Quicksand',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
            const SizedBox(height: 20),
            Text(
              message,
              style: TextStyle(
                color: messageColor,
                fontSize: 16,
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

//======================================================================
class FoodMenu extends StatefulWidget {
  const FoodMenu({super.key});

  @override
  State<FoodMenu> createState() => FoodMenuState();
}

class FoodMenuState extends State<FoodMenu> {
  final List<String> itemsName = [
    'Grilled Chicken',
    'Caesar Salad',
    'Chilli Chicken',
    'Fried Steak',
    'Neapolitan Pizza',
    'Grilled Chicken Salad',
    'Bacon and Eggs',
    'French fries',
    'Crab Stock',
    'Fish and Chips'
  ];
  final List<String> itemsDescription = [
    'Served with garlic sauce',
    'With crispy romaine and dressing',
    'Spicy and served with rice',
    'With mashed potatoes and gravy',
    'Topped with fresh basil',
    'Mixed greens and tender chicken',
    'With toast and tomatoes',
    'Golden and crispy',
    'Rich and creamy broth',
    'With tartar sauce and lemon'
  ];
  final List<String> selectedItems = [];

  void toggleSelection(int index) {
    setState(() {
      if (selectedItems.contains(itemsName[index])) {
        selectedItems.remove(itemsName[index]);
      } else {
        selectedItems.add(itemsName[index]);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: const Text(
          'Food Menu',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 28,
            fontFamily: 'Quicksand',
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: Scrollbar(
              thumbVisibility: true,
              child: ListView.separated(
                padding: const EdgeInsets.all(4),
                itemCount: itemsName.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Image.asset('lib/assets/images/image-0.png'),
                    title: Text(
                      itemsName[index],
                      style: const TextStyle(
                          fontFamily: 'Kanit',
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      itemsDescription[index],
                      style: const TextStyle(
                          fontFamily: 'ComicNeue',
                          fontSize: 16,
                          fontWeight: FontWeight.normal),
                    ),
                    trailing: TextButton(
                      onPressed: () {
                        toggleSelection(index);
                      },
                      child: Text(
                        selectedItems.contains(itemsName[index])
                            ? 'REMOVE'
                            : 'ADD',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          fontFamily: 'Prompt',
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return const Divider();
                },
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
                  color: Colors.blueGrey,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              SelectedItems(selectedItems: selectedItems),
                        ),
                      );
                    },
                    child: const Text(
                      'Check Out',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                        fontFamily: 'Quicksand',
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

//======================================================================
class SelectedItems extends StatelessWidget {
  final List<String> selectedItems;
  const SelectedItems({super.key, required this.selectedItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: const Text(
          'Selected Items',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 28,
            fontFamily: 'Quicksand',
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: selectedItems.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(selectedItems[index]),
                );
              },
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
                  color: Colors.blueGrey,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'Back to Menu',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                        fontFamily: 'Quicksand',
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
