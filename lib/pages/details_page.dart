import 'package:flutter/material.dart';
import 'package:reclamation/model/Reclamation.dart';

class DetailsPage extends StatelessWidget{
  final Reclamation reclamation;

  DetailsPage({required this.reclamation});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('Détails de la Réclamation'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Titre: ${reclamation.title}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('Description: ${reclamation.description}', style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Text('Statut: ${reclamation.status}', style: TextStyle(fontSize: 16, color: reclamation.status == 'Résolu' ? Colors.green : Colors.orange)),
            ElevatedButton(onPressed: (){
              final newStatus = reclamation.status == 'Résolu' ? 'En cours' : 'Résolu';
              Navigator.pop(context, newStatus);
            }, child: Text('Changer le statut'))
          ],
        ),
      ),
    );
  }
}