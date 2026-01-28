import 'package:flutter/material.dart';
import 'package:reclamation/model/Reclamation.dart';
import 'package:reclamation/pages/details_page.dart';

class ReclamationWidget extends StatelessWidget {
  List<Reclamation> reclamations;

  final Function(int index, String newStatus) onStatusChanged;

  ReclamationWidget({required this.reclamations, required this.onStatusChanged});
  

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: reclamations.length,
      itemBuilder: (context, index) {
        final reclamation = reclamations[index];
        return Card(
          child: ListTile(
            leading: Icon(Icons.report_problem),
            title: Text(reclamation.title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            subtitle: Text(reclamation.description),
            trailing: Row( 
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(reclamation.status, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                Icon(Icons.delete, size: 18, color: Colors.red,),
              ],
            ),          
              onTap: () async {
                final newStatus = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailsPage(reclamation: reclamation),
                  ),
                );
                if (newStatus != null) {
                  onStatusChanged(index, newStatus);
                }
              },
        ),
      );
      },
    );
  }
}

