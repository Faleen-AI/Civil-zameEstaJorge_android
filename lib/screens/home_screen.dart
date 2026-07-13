import 'package:flutter/material.dart';
import '../services/data_service.dart';

class HomeScreen extends StatelessWidget {
  final DataService dataService = DataService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Civilízame esta Jorge - Remake")),
      body: FutureBuilder(
        future: dataService.loadCities(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          
          final data = snapshot.data as Map<String, dynamic>;
          final civilisations = data.keys.toList();

          return ListView.builder(
            itemCount: civilisations.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(civilisations[index]),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Lógica para entrar a la ciudad
                },
              );
            },
          );
        },
      ),
    );
  }
}
