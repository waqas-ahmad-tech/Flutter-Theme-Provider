import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'listMap_provider.dart';
class AdddataPage extends StatelessWidget {
  const AdddataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: IconButton(
            onPressed: ()
            {
              context.read<ListMapProvider>().addData({
                'name': 'Mehak',
                'Roll No.': '21011598-109'
              });
            },
             icon: Icon(Icons.add),
      ),
      ),
    );
  }
}
