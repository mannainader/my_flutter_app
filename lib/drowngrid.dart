import 'package:flutter/material.dart';
import 'package:drown_grid/screen1.dart';
import 'package:drown_grid/screen2.dart';
import 'package:drown_grid/screen3.dart';
import 'package:drown_grid/screen4.dart'; 

class Drowngrid extends StatelessWidget {
  const Drowngrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('data grid view')),
      body: const Center(child: Text('Select a grid example from the drawer')),
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: const Text('Grid exemple 1'),
              leading: const Icon(Icons.animation),
              subtitle: const Text('simple grid view.count'),

              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Screen1()),
                );
              },
            ),
            ListTile(
              title: const Text('Grid exemple 2'),
              leading: const Icon(Icons.cabin),
              subtitle: const Text('Grid view builder'),
              onTap: () {
                 Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Screen2()),
                );
              },
            ),
            ListTile(
              title: const Text('Grid exemple 3'),
              leading: const Icon(Icons.u_turn_left_outlined),
              subtitle: const Text('Animeted grid view'),
              onTap: () {
                 Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Screen3()),
                );
                
              },
            ),
             ListTile(
              title: const Text('Grid exemple 4'),
              leading: const Icon(Icons.co2),
              subtitle: const Text('complex layot(maxed size)'),
              onTap: () {
                 Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Screen4()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
