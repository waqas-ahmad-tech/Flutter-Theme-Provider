import 'package:flutter/material.dart';
import 'package:my_demo/addData.dart';
import 'package:my_demo/listMap_provider.dart';
import 'package:provider/provider.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List'),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.push(
                context,
                MaterialPageRoute(builder: (context)=>AdddataPage()));
          }
      ),
      body: Consumer<ListMapProvider>(
        builder: (ctx,provider,__){
          var allData=provider.getData();
          return allData.isNotEmpty? ListView.builder(
            itemCount: allData.length,
              itemBuilder: (_,index){
                return ListTile(
                  title: Text('${allData[index]['name']}'),
                  subtitle: Text('${allData[index]['Roll No.']}'),
                );
              }
              ):
          Center(child: Text('No Contact Yet!!'),
          );
        },
      ),
    );
  }
}
