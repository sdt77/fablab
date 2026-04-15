import 'package:flutter/material.dart';

class Selected extends StatefulWidget {
  const Selected({super.key});

  @override
  State<Selected> createState() => _SelectedState();
}
class _SelectedState extends State<Selected> {
  String selectedValue = 'travail PPE';
  List<String> motif = [
    'travail PPE',
    'Projet de cours',
    'Projet semestre',
    'Prosit ou PBl',
    'Travail personnel'
  ];
  int quantity = 1;

  void incrementQuantity() {
    setState(() {
      quantity++;
    });
  }
  void decrementQuantity() {
    setState(() {
      if (quantity > 1) {
        quantity--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Selected',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF2596BE)),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: screenHeight * 0.01,),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: buildSection1(),
          ),
          Container(
            padding: EdgeInsets.all(10),
            height: screenHeight * 0.51946,
            width: screenWidth * 1,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20)
                ),
                color: Color(0xFF2596BE),
            ),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Text('Arduino', style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30
                  ),),
                ),
                SizedBox(height: screenHeight * 0.02,),
                buildSection2(),
                SizedBox(height: screenHeight * 0.02,),
                Container(
                  height: screenHeight * 0.05,
                  width: screenWidth * 0.6,
                  decoration: BoxDecoration(
                      color: Colors.black,
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: TextButton(
                      onPressed: () {},
                      child: Text(
                          'Lien pour acheter',
                        style: TextStyle(
                          color: Color(0xFF2596BE),
                          fontSize: 20,
                          fontWeight: FontWeight.bold
                        ),
                      )),
                ),
                SizedBox(height: screenHeight * 0.02),
                Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                      'A propos',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),
                Align(
                  alignment: Alignment.topLeft,
                  child: buildApropos(),
                ),
                SizedBox(height: screenHeight * 0.02),

                Container(
                  height: screenHeight * 0.05,
                  width: screenWidth * 1,
                  decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10)
                  ),
                  child: TextButton(
                      onPressed: () {},
                      child: Text(
                        'Ajouter à la liste',
                        style: TextStyle(
                            color: Color(0xFF2596BE),
                            fontSize: 20,
                            fontWeight: FontWeight.bold
                        ),
                      )),
                ),
                SizedBox(height: screenHeight * 0.01),
                TextButton(
                    onPressed: () {},
                    child: Text(
                        'voir la liste',style: TextStyle(
                      color: Colors.black
                    ),))

              ],
            ),
          )
        ],
      ),
    );
  }




  Widget buildSection1(){
    return Image.asset(
        'assets/images/arduino1.png');
  }
  Widget buildSection2(){
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(2),
          height: screenHeight * 0.05,
          width:  screenWidth * 0.4,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.black,
                width: 2,
              )
          ),

          child: DropdownButton<String>(
            iconSize: 40,
            iconEnabledColor: Colors.black,
            iconDisabledColor: Colors.white,
            value: selectedValue,
            onChanged: (String? newValue) {
              setState(() {
                selectedValue = newValue!;
              });
            },
            items: motif.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
        ),
        SizedBox( width: screenWidth * 0.02,),
        Container(
          padding: EdgeInsets.all(2),
          height: screenHeight * 0.05,
          width:  screenWidth * 0.3,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.black,
                width: 2,
              )
          ),
          child: Row(
            children: [
              IconButton(
                  onPressed: incrementQuantity,
                  icon: Icon(Icons.add, color: Colors.black,)),
              Text(
                '$quantity',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),),
              IconButton(
                  onPressed: decrementQuantity,
                  icon: Icon(Icons.remove, color: Colors.black,)
              )
            ],
          ),
        )
      ],
    );
  }
  Widget buildApropos(){
    return Text(
        'Arduino est un petit micro controlleur electronique programmable'
            'et open source, elle peut etre utiliser pour plusieurs beoins nottament'
            'faire fonctionner des differents capteurs',
            style: TextStyle(
              fontSize: 15,
            ),
    );
  }

}