import 'package:flutter/material.dart';
import 'package:my_demo/listMap_provider.dart';
import 'package:my_demo/listPage.dart';
import 'package:provider/provider.dart';
import 'counter_provider.dart';
import 'themeProvider.dart';

void main() {
  runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context)=>CounterProvider()),
          ChangeNotifierProvider(create: (context)=>ListMapProvider()),
          ChangeNotifierProvider(create: (context)=>ThemeProvider()),
        ],
          child: MyApp(),
      ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: context.watch<ThemeProvider>().themeMode,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    print('build method');
    return Scaffold(
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            onPressed: (){
              context.read<CounterProvider>().decrement();
            },
            child: Icon(Icons.minimize),
          ),
          FloatingActionButton(
            onPressed: (){
              context.read<CounterProvider>().increment();
            },
            child: Icon(Icons.add),
          ),
        ],
      ),
      appBar: AppBar(
        actions: [
          Switch.adaptive(
              value: themeProvider.isDark,
              onChanged: (value){
                context.read<ThemeProvider>().toggleTheme();
              }
          ),
        ],
        backgroundColor: Colors.red,
        title: Center(child: Text('Home page'),),
      ),
      body: Consumer(
          builder: (ctx,_,__){
            print('consume');
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
            Center(child: Text('${ctx.watch<CounterProvider>().getCount()}', style: TextStyle(fontSize: 25),),),
                IconButton(
                    onPressed: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (builder)=>ListPage()));
                    }, 
                    icon: Icon(Icons.navigate_next_outlined)),
              ],
            );
          }
      ),
    );
  }
}

