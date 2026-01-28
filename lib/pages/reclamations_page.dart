import 'package:flutter/material.dart';
import 'package:reclamation/model/Reclamation.dart';
import 'package:reclamation/widgets/Reclamations.dart';

class ReclamationPage extends StatefulWidget {
  const ReclamationPage({super.key});
  @override 
  State<ReclamationPage> createState() => _ReclamationsPageState();
  
}

class _ReclamationsPageState extends State<ReclamationPage> {
  List<Reclamation> reclamations = [
    Reclamation(id: 1, title: 'Lire les emails', description: 'Détails de la réclamation 1', status: 'Résolu'),
    Reclamation(id: 2, title: 'Réclamation 2', description: 'Détails de la réclamation 2', status: 'En cours'),
    Reclamation(id: 3, title: 'Réclamation 3', description: 'Détails de la réclamation 3', status: 'Résolu'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Réclamations')
      ),
      body: Center(
        child: ReclamationWidget(reclamations: reclamations, onStatusChanged: (index, newStatus) {
          setState(() {
            reclamations[index].status = newStatus;
          });
        }),
      ), 
      ); 
    } 
  }
