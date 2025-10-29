import 'package:flutter/material.dart';
import 'package:offline_data/db.dart';
import 'package:offline_data/addpage.dart';
void main()
{
  runApp(MaterialApp(home:MyApp(),debugShowCheckedModeBanner:false,));
}
class MyApp extends StatefulWidget
{
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp>
{

  MyDb db1  = MyDb();
  List<Map> slist = [];

  void initState() {
    super.initState(); // ✅ always call super first
    initDb(); // ✅ call async logic inside a separate function
  }

  // ✅ new helper function to properly open DB and load data
  void initDb() async {
    await db1.open(); // open database asynchronously
    getdata(); // then call your data loading function
  }

  @override
  Widget build(BuildContext context)
  {
    return Scaffold
      (
        appBar: AppBar(title: Text("Sqflite CRUD"),actions:
        [
          IconButton(onPressed: ()
          {
            Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => AddPage()));

          }, icon: Icon(Icons.add))
        ],),
        body: SingleChildScrollView
          (
          child: Column
            (
              children:slist.map((stuone)
              {

                return Card
                  (
                    child: ListTile
                      (
                      leading:Icon(Icons.person),
                      title: Text(stuone["name"]),
                      subtitle:Text(stuone["email"]),
                    )
                );
              }).toList()


          ),
        )

    );
  }

  void getdata()
  {
    Future.delayed(Duration(milliseconds: 500),()async
    {
      slist = await db1.db.rawQuery('SELECT * FROM students');
      setState(()
      {

      });
    });
  }
}
