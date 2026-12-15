import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'dart:convert';

import 'package:flutter/services.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => CounterModel(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiProvider(
        providers: [
          ChangeNotifierProvider<CounterModel>.value(value: CounterModel()),
          FutureProvider<List<dynamic>?>(
            create: (_) => loadUsers(),
            initialData: null,
            catchError: (context, error) {
              debugPrint('Error: $error');
              return [];
            },
          ),
          StreamProvider<int>(create: (context) => getEvents(), initialData: 0),
        ],
        child: DefaultTabController(
          length: 3,
          child: Scaffold(
            appBar: AppBar(
              title: Text('Provider Demo'),
              centerTitle: true,
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              bottom: TabBar(
                indicatorColor: Colors.white,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                tabs: [
                  Tab(icon: Icon(Icons.add)),
                  Tab(icon: Icon(Icons.person)),
                  Tab(icon: Icon(Icons.message)),
                ],
              ),
            ),
            body: TabBarView(children: [CountPage(), UserPage(), EventPage()]),
          ),
        ),
      ),
    );
  }
}

class CountPage extends StatelessWidget {
  CountPage({super.key});
  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterModel>();
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('ChangeNotifierProvider Example'),
          SizedBox(height: 30),
          Text('${counter.count}', style: TextStyle(fontSize: 32)),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              IconButton(
                onPressed: counter.decrement,
                icon: Icon(Icons.remove),
              ),
              SizedBox(width: 40),

              Consumer<CounterModel>(
                builder: (context, value, child) {
                  return IconButton(
                    onPressed: counter.increment,
                    icon: Icon(Icons.add),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Page 2

class UserPage extends StatelessWidget {
  UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(10.0),
          child: Text(
            'FutureProvider Preactice',
            style: TextStyle(fontSize: 17),
          ),
        ),
        Consumer<List<dynamic>?>(
          builder: (context, users, _) {
            return Expanded(
              child: users == null
                  ? Container(child: Center(child: CircularProgressIndicator()))
                  : ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        return Container(
                          height: 50,
                          color: Colors.grey[(index * 200) % 400],
                          child: Center(
                            child: Text(
                              '${users[index]['first_name']} '
                              '${users[index]['last_name']} '
                              '${users[index]['website']}',
                            ),
                          ),
                        );
                      },
                    ),
            );
          },
        ),
      ],
    );
  }
}

// Page 3
class EventPage extends StatelessWidget {
  EventPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Consumer<int>(
        builder: (context, event, _) {
          return Text("Event: $event", style: TextStyle(fontSize: 30));
        },
      ),
    );
  }
}

class CounterModel extends ChangeNotifier {
  int count = 0;
  void increment() {
    count++;
    notifyListeners();
  }

  void decrement() {
    count--;
    notifyListeners();
  }
}

Future<List<dynamic>> loadUsers() {
  return Future.delayed(Duration(seconds: 2), () async {
    final text = await rootBundle.loadString('assets/users.json');
    final data = jsonDecode(text);
    return data['users'] as List<dynamic>;
  });
}

Stream<int> getEvents() {
  return Stream.periodic(Duration(seconds: 2), (index) => index + 1);
}
