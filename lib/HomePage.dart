import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: EdgeInsets.only(left: 12.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              "https://www.flutterant.com/wp-content/uploads/2020/07/satyam.jpg",
            ),
            radius: 22.0,
          ),
        ),
        backgroundColor: const Color.fromARGB(210, 10, 17, 64),
        title: Text(
          "UserName",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24,
            color: Colors.white,
            fontFamily: "Roboto",
          ),
        ),
        actions: <Widget>[
          Container(
            padding: EdgeInsets.all(15.0),
            child: Icon(Icons.notifications, size: 20.0, color: Colors.white),
          ),
          SizedBox(width: 16),
          Container(
            padding: EdgeInsets.only(right: 12.0),
            child: Icon(Icons.cloud, size: 20.0, color: Colors.white),
          ),
        ],
      ),

      body: Container(
        color: const Color.fromARGB(255, 235, 221, 221),
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // الصف اللي فيه المربعات
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // المربع الأول
                Container(
                  width: 125,
                  height: 100,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 194, 127, 26),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.library_books, size: 30, color: Colors.white),
                      SizedBox(height: 8),
                      Text(
                        "Order History",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10),
                // المربع الثاني
                Container(
                  width: 125,
                  height: 100,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(193, 30, 122, 34),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.library_add_check,
                        size: 30,
                        color: Colors.white,
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Make Order",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            // صندوق New Notifications على الطرف الأيسر
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                width: MediaQuery.of(context).size.width / 3,
                height: MediaQuery.of(context).size.height / 3,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'New Notifications',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                    SizedBox(height: 10),
                    Expanded(
                      child: ListView.builder(
                        itemCount: 3,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Card(
                              margin: EdgeInsets.symmetric(vertical: 3),
                              color: const Color.fromARGB(255, 205, 198, 198),
                              child: ListTile(
                                trailing: Text(
                                  'this is trailing',
                                  style: TextStyle(
                                    color: const Color.fromARGB(
                                      145,
                                      50,
                                      48,
                                      48,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  'Notification type or subject',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text('this is subtitle to see here'),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
