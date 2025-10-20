import 'package:flutter/material.dart';

void main() {
  runApp(Module10());
}

class Module10 extends StatelessWidget {
  const Module10({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: Home.name,
      onGenerateRoute: (RouteSettings setting) {
        late Widget widget;
        if (setting.name == Home.name) {
          widget = Home();
        }
        return MaterialPageRoute(
          builder: (context) {
            return widget;
          },
        );
      },
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  static const String name = "/home";

  @override
  Widget build(BuildContext context) {
    List deatails = [
      {
        "image":
            "https://cdn.ostad.app/course/cover/2024-12-19T15-48-52.487Z-Full-Stack-Web-Development-with-Python,-Django-&-React.jpg",
        "headLine": "Full Stack Web Development with python , django & react ",
        "batch": "12",
        "seat": "23",
        "remaining": "09 days",
      },
      {
        "image":
            "https://cdn.ostad.app/course/cover/2024-12-23T06-07-44.087Z-Course%20Thumbnail%2016.jpg",
        "headLine": "Full Stack web development with Php amd larval ",
        "batch": "23",
        "seat": "8",
        "remaining": "23 days",
      },
      {
        "image":
            "https://cdn.ostad.app/course/cover/2024-12-18T15-24-44.114Z-Untitled-1%20(21).jpg",
        "headLine": "SQL : Manul and Automated Testing",
        "batch": "9",
        "seat": "03",
        "remaining": "4 days",
      },
      {
        "image":
            "https://cdn.ostad.app/course/cover/2024-12-18T15-22-42.948Z-Flutter-Thumbnail.jpg",
        "headLine": "App Development with Flutter ",
        "batch": "13",
        "seat": "0",
        "remaining": "ongoing",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.yellow,
        toolbarHeight: 50,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 2,
            mainAxisSpacing: 8,
            childAspectRatio: .75,
          ),
          itemCount: deatails.length,
          itemBuilder: (context, index) {
            return DecoratedCard(
              imagePath: deatails[index]['image'],
              HeadLine: deatails[index]['headLine'],
              batchNum: deatails[index]['batch'],
              SeatAvaliable: deatails[index]['seat'],
              TimeRemaining: deatails[index]['remaining'],
            );
          },
        ),
      ),
    );
  }
}

class DecoratedCard extends StatelessWidget {
  const DecoratedCard({
    super.key,
    required this.imagePath,
    required this.HeadLine,
    required this.batchNum,
    required this.SeatAvaliable,
    required this.TimeRemaining,
  });

  final String imagePath;
  final String HeadLine;
  final String batchNum;
  final String SeatAvaliable;
  final String TimeRemaining;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: Image.network(fit: BoxFit.cover, imagePath),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Text(
                      "batch $batchNum",
                      style: TextStyle(fontSize: 10),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Text(
                      "$SeatAvaliable seat",
                      style: TextStyle(fontSize: 10),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Row(
                      children: [
                        Icon(Icons.people_alt_outlined, size: 12),
                        Text(" $TimeRemaining", style: TextStyle(fontSize: 10)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Container(
              height: 60,
              child: SizedBox(
                child: Text(
                  HeadLine,
                  maxLines: 3,
                  style: TextStyle(overflow: TextOverflow.ellipsis),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: GestureDetector(
              onTap: () {},
              child: Container(
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Text("Details "), Icon(Icons.arrow_right_alt)],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
