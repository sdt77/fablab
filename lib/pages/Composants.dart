import 'package:fablab/pages/Selected.dart';
import 'package:flutter/material.dart';


class Composants extends StatefulWidget {
  const Composants({super.key});
  @override
  State<Composants> createState() => _ComposantsState();
}
class _ComposantsState extends State<Composants> {
  @override
  Widget build(BuildContext context) {
    final screnHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'FabLab ',
          style: TextStyle(
            color: Color(0xFF2596BE),
              fontSize: 30,
              fontWeight: FontWeight.bold
          ),
        ),
        actions: [
          Text(
            'ULC-icam ',
            style: TextStyle(
                color: Color(0xFF2596BE),
                fontSize: 20,
                fontWeight: FontWeight.bold
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Image.asset(
                'assets/images/fablablogo.png',
                width: 150,
              ),
            ),
            // Ajoutez d'autres widgets ici (par exemple, un en-tête)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'composants disponibles',
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 25)
              ),
            ),
        
            // Utilisez Expanded pour permettre à la ListView de prendre l'espace restant
            ListView.builder(
              physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: const EdgeInsets.all(8.0),
                itemCount: 30,
                itemBuilder: (context, index) {
                  return buildList(
                    image: Image.asset('assets/images/arduino1.png'),
                    title: 'Arduino $index',
                    subtitle: 'carte electronique',
                    onTap: () {
                      // Action à effectuer lors du tap
                      Navigator.push(context, 
                          MaterialPageRoute(builder: (context) => Selected()));
                    },
                  );
                },
              ),

            // Ajoutez d'autres widgets ici (par exemple, un bouton en bas)
          ],
        ),
      ),
    );
  }
  Widget buildList({
    required Image image,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: image,
      title: Text(title, style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
      subtitle: Text(subtitle, style: TextStyle(color: Colors.black)),
      trailing: const Icon(Icons.arrow_circle_right_outlined, color: Colors.black),
      onTap: onTap,
    );
  }
}