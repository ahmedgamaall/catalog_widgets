import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with SingleTickerProviderStateMixin {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(),
        body: RefreshIndicator(
          onRefresh: () {
            return Future.delayed(Duration(seconds: 1));
          },
          child: SingleChildScrollView(
            child: Column(
              spacing: 50,
              children: [
                SizedBox(
                  width: 100,
                  height: 100,
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: Colors.blue),
                  ),
                ),
                FilledButton(
                  onPressed: () {
                    //alert dialog
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text('Hello'),
                          content: Text('you have an error'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text('OK'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Text('Massage'),
                ),
                FilledButton.tonal(onPressed: () {}, child: Text('Tonal')),
                SegmentedButton(
                  segments: [
                    ButtonSegment(value: 0, label: Text('segment1')),
                    ButtonSegment(value: 1, label: Text('segment2')),
                  ],
                  selected: {index},
                ),
                Badge(
                  label: Text('كلنا بنحب السيسي'),
                  backgroundColor: Colors.deepPurple,
                  child: Icon(Icons.heart_broken),
                ),
                LinearProgressIndicator(value: 0.7, minHeight: 20),
                Chip(
                  label: Text('Catalog', style: TextStyle(color: Colors.white)),
                  backgroundColor: Colors.blue,
                  avatar: Icon(Icons.person, color: Colors.white),
                ),
                MenuAnchor(
                  clipBehavior: Clip.none,
                  anchorTapClosesMenu: true,
                  menuChildren: [Text('item 1'), Text('item 2')],
                  builder: (context, controller, child) {
                    return ElevatedButton(
                      onPressed: () {
                        controller.isOpen
                            ? controller.close()
                            : controller.open();
                      },
                      child: Text('Menu'),
                    );
                  },
                ),
                Switch(value: index == 0, onChanged: (val) {}),
                SizedBox(
                  height: 300,
                  child: CarouselView(
                    scrollDirection: Axis.horizontal,
                    itemExtent: double.infinity,
                    shrinkExtent: 300,
                    children: List<Widget>.generate(10, (int index) {
                      return Container(
                        color: Colors.deepPurple,
                        child: Center(
                          child: Text(
                            'Item $index',
                            style: TextStyle(color: Colors.white, fontSize: 24),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
