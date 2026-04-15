import 'package:fablab/pages/settings.dart';
import 'package:flutter/material.dart';


class Acquired extends StatefulWidget {
  const Acquired({super.key});

  @override
  State<Acquired> createState() => _AcquiredState();
}

class _AcquiredState extends State<Acquired> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: IconButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Settings()));
              },
              icon: Icon(Icons.settings_outlined, size: 40, color: Color(
                  0xFF2596BE),)),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: screenHeight * 0.02,),
          buildSection2(
              image: Image.asset('assets/images/arduino1.png'),
              title: 'Arduino',
              subtitle: 'date de pret : 12/09/2023',
              )
        ],
      ),
    );
  }

  Widget buildSection2({
    required Image image,
    required String title,
    required String subtitle,

  }) {
    return ListTile(
      leading: image,
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}
