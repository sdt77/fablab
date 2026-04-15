import 'package:flutter/material.dart';
class BlogsPage extends StatefulWidget {
  const BlogsPage({super.key});
  @override
  State<BlogsPage> createState() => _BlogsPageState();
}
class _BlogsPageState extends State<BlogsPage> {
  // Exemple de données pour les blogs
  final List<String> blogList = [
    'Blog 1',
    'Blog 2',
  ];


  @override
  Widget build(BuildContext context) {
    final screnHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Leçons et Blogs ',
          style: TextStyle(
              color: Color(0xFF2596BE),
              fontSize: 25,
              fontWeight: FontWeight.bold
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: screnHeight * 0.02,),
            buildButton(),
            SizedBox(height: screnHeight * 0.02,),
            buildCours(),
          ],
        ),
      ),
    );
  }

  Widget buildButton(){
    final screnHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return SizedBox(
      width: screenWidth * 0.9,
      height: screnHeight * 0.05,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
              width: screenWidth * 0.4,
              height: screnHeight * 0.05,
              child:
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFCCCCCC),
                  ),
                  onPressed: () {},
                  child: Text(
                      'Blogs',
                      style: TextStyle(
                          color: Colors.black
                      )
                  ))),
          SizedBox(
              width: screenWidth * 0.4,
              height: screnHeight * 0.05,
              child:
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFCCCCCC),
                  ),
                  onPressed: () {},
                  child: Text(
                      'Leçons',
                      style: TextStyle(
                          color: Colors.black
                      )
                  )))
        ],
      ),
    );
  }

  Widget buildCours() {
    final screnHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {
        print(' Cours ');
      },
      child: Container(
        padding: EdgeInsets.all(10),
        height: screnHeight * 0.45,
        width: screenWidth * 1,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
              color: Color(0xFF2596BE),
              width: 1
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 10,
              left: 0,
              right: 0,
              child: Image.asset(
                'assets/images/rasp.png',
                fit: BoxFit.cover, // Ajuste l'image pour couvrir l'espace disponible
              ),
            ),
            Positioned(
              bottom: 10,
              child: Container(
                padding: EdgeInsets.all(8),
                height: screnHeight * 0.18,
                width: screenWidth * 0.85,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                      color: Color(0xFF2596BE),
                      width: 3
                  ),
                ),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        ' Les bases du raspberry pi ',
                        style: TextStyle(
                            color: Color(0xFF2596BE),
                            fontSize: 20,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                    SizedBox(height: screnHeight * 0.01,),
                    Text('Explorez les possibilités de l\'IoT avec un Raspberry Pi et la puissance'
                        ' de ce micro-processeur',
                      style: TextStyle(
                          color: Colors.black,
                      ),),
                    SizedBox(height: screnHeight * 0.04,),
                    Row(
                      children: [
                        Icon(Icons.person, color: Color(0xFF2596BE),),
                        Text(
                            'Alex TETE',
                          style: TextStyle(
                            color: Colors.black,
                          ),),
                        SizedBox(width: screenWidth * 0.3,),
                        Icon(Icons.calendar_month_outlined, color: Color(0xFF2596BE),),
                        SizedBox(width: screenWidth * 0.01,),
                        Text(
                            '21/2/2025',
                          style: TextStyle(
                            color: Colors.black,
                          ),),
                      ],
                    )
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