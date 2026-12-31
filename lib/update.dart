import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const UpdatePage(id: 'Flutter Demo Home Page'),
    );
  }
}

class UpdatePage extends StatefulWidget {
  const UpdatePage({super.key, this.id});

  final String? id;

  @override
  State<UpdatePage> createState() => _UpdatePageState();
}

class _UpdatePageState extends State<UpdatePage> {
  var collection;
  var box;
  var data = [];

  var id;
  var title;

  TextEditingController? controller_title = TextEditingController();

  @override
  void initState() {
    super.initState();
    id = widget.id;
    // print(widget.id);
    on_read(id);
  }

  Future<void> on_read(id) async {
    collection = await BoxCollection.open("db", {"box"});
    box = await collection.openBox("box");
    data = await box.get("data") ?? [];

    title = data.where((e) {
      return e["id"] == id;
    }).first['title'];

    controller_title!.text = title;
    print(title);

    setState(() {});
  }

  Future<void> on_update() async {
    if (box == null) return;
    for (var d in data) {
      if (d["id"] == id) {
        d["title"] = controller_title!.text;
      }
    }
    await box.put("data", data); // update box
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update")),
      body: Column(
        children: [
          TextField(controller: controller_title),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Cancel"),
              ),
              TextButton(onPressed: on_update, child: Text("Update")),
            ],
          ),
        ],
      ),
    );
  }
}
