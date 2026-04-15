import 'package:flutter/material.dart';


class Madeinicam extends StatefulWidget {
  const Madeinicam({super.key});

  @override
  State<Madeinicam> createState() => _MadeinicamState();
}

class _MadeinicamState extends State<Madeinicam> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size.fromHeight(screenHeight * 0.05),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [Color(0xFFFFD700), Color(0xFF7D0000)],
                  begin: Alignment.topRight,
                  end: Alignment.topLeft
              ),
            ),
            child: AppBar(
              backgroundColor: Colors.transparent,
              title: Text(
                'Made in ICAM ',
                style: TextStyle(
                    color: Color(0xFF2596BE),
                    fontSize: 25,
                    fontWeight: FontWeight.bold
                ),
              ),
            ),

          )),
      body: Column(
        children: [
          buildSection1(),
          SizedBox(height: screenHeight * 0.01,),
          Expanded(
            child: ListView.builder(
              itemCount: 6,
                itemBuilder: ( BuildContext, int index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        buildProject(),
                        SizedBox( height: screenHeight * 0.01,)
                      ],
                    ),
                  );
                },
            ),
          )
        ]
      ),
    );
  }







  Widget buildSection1() {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return  Container(
      padding: EdgeInsets.all(10),
      height: screenHeight * 0.15,
      width: screenWidth * 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
            colors: [Color(0xFFFFD700), Color(0xFF7D0000)],
            begin: Alignment.topRight,
            end: Alignment.topLeft
        ),
      ),
      child: Text(
        'Décrouver la créativié des étudiants de l\'université loyola du '
            'congo et exploitez la grandeur et l\'éfficacité de leurs différen'
            'ts projets' ,
        style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold
        ),),
    );
  }
  Widget buildProject() {
    final screnHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.all(8),
      width: screenWidth * 1,
      height: screnHeight * 0.3,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Color(0xFF2596BE)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.all(5),
            width: screenWidth * 0.45,
            height: screnHeight * 0.28,
            child: Center(
              child: Image.asset('assets/images/robot.png'),
            ),

          ),
          Container(
            padding: EdgeInsets.all(10),
            width: screenWidth * 0.45,
            height: screnHeight * 0.28,

            child: Column(
              children: [
                SizedBox(height: screnHeight * 0.03,),
                Align(
                  alignment: Alignment.topLeft,
                  child: Text('Nom du projet ', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
                ),
                SizedBox(height: screnHeight * 0.02,),
                Align(
                  alignment: Alignment.topLeft,
                  child: Text('secteur', style: TextStyle(fontSize: 18)),
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: Text('annee', style: TextStyle(fontSize: 18)),
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: Text('Promotion', style: TextStyle(fontSize: 18)),
                ),

              ],
            ),

          )
        ],
      ),
    );
  }
}
