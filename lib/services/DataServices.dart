import 'package:cloud_firestore/cloud_firestore.dart';


class DataServices {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> addDocument(String CollectionName, String nom, String type, String stock, String docId, String image, ) async {

    try{
      final docRef = _db.collection(CollectionName).doc(docId);
      await docRef.set({
        'nom': nom,
        'type': type,
        'stocker': stock,
        'date': image,
        'datepret': FieldValue.serverTimestamp()
      });
      print('Document ajouté avec succès');
    } catch (e) {
      print('Erreur lors de l\'ajout du document : $e');
    }
  }

}