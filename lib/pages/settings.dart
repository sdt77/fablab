import 'package:flutter/material.dart';


class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Settings',
          style: TextStyle(
              color: Color(0xFF2596BE),
            fontSize: 25,
            fontWeight: FontWeight.bold
          ),),
      ),
      body: Column(
        children: [
          buildSection1(),
          SizedBox(height: screenHeight * 0.02,),
          buildButton(
              onPressed: () {},
              text: 'Login'
          ),
          SizedBox(height: screenHeight * 0.02,),
          buildButton(
              onPressed: () {},
              text: 'change password'
          ),
          SizedBox(height: screenHeight * 0.02,),
          buildButton(
              onPressed: () {},
              text: 'Delete the account'
          ),
          SizedBox(height: screenHeight * 0.02,),
          buildButton(
            onPressed: () {},
            text: 'Disconnect'
          )
        ],
      ),
    );
  }


  
  
  

  Widget buildSection1() {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.all(20),
      height: screenHeight * 0.5,
      width: screenWidth * 1,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Image.asset('assets/images/drapeau.png', width: screenWidth * 0.15,),
              ),
              Column(
                  children: [
                    Align(
                        alignment: Alignment.topLeft,
                        child: ShaderMask(
                          blendMode: BlendMode.srcIn,
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [Color(0xFFFFD700), Color(0xFF7D0000)],
                              begin: Alignment.topRight,
                              end: Alignment.topLeft
                            ).createShader(bounds),
                          child: Text(
                            ' Université Loyola',
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                ),
                          ),
                          )
                    ),
                    Align(
                        alignment: Alignment.topLeft,
                        child: ShaderMask(
                          blendMode: BlendMode.srcIn,
                          shaderCallback: (bounds) => LinearGradient(
                              colors: [ Color(0xFF7D0000), Color(0xFFFFD700)],
                              begin: Alignment.topRight,
                              end: Alignment.topLeft
                          ).createShader(bounds),
                          child: Text(
                            ' Congo ',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                    )
                  ]
              ),
              Align(
                alignment: Alignment.topRight,
                child: Image.asset('assets/images/ulc.png', width: screenWidth * 0.15,),
              ),
            ],
          ),
          SizedBox(height: screenHeight * 0.05,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      'Nom Prenom',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                ),

                Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      'Faculte',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                ),

                Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      'Promotion ',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                )
              ],
            ),
          ),
          SizedBox(height: screenHeight * 0.015,),
          Center(
            child: CircleAvatar(
              backgroundColor: Color(0xFF2596BE),
              radius: 100,
              child: Text('avatar', style: TextStyle(color: Colors.black),),
            ),
          ),
        ],
      ),
    );
  }
  Widget buildButton(
  {
    required String text,
    required VoidCallback onPressed
}
      ) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      height: screenHeight * 0.05,
      width: screenWidth * 0.8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Color(0xFF2596BE)
        )
      ),
      child: TextButton(
          onPressed: onPressed,
          child: Text(text,
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 25
          ),
          )),
    );
  }
}
