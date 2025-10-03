import 'package:flutter/material.dart';
import '../molecules/info_card.dart';
import '../molecules/action_button.dart';

// PÁGINA PRINCIPAL: Muestra recetas y acciones
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _showMessage(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Recetario - Cocina Fácil 🍲"),
        backgroundColor: Colors.red,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const InfoCard(
                recipeName: "Spaghetti a la Boloñesa",
                description:
                "Un clásico italiano con salsa de carne y tomate.",
                cardColor: Colors.red,
              ),
              const InfoCard(
                recipeName: "Ensalada César",
                description:
                "Fresca, crujiente y perfecta como acompañamiento.",
                cardColor: Colors.green,
              ),
              const InfoCard(
                recipeName: "Tacos al Pastor",
                description:
                "Típicos de México, servidos con piña y salsa.",
                cardColor: Colors.orange,
              ),
              const SizedBox(height: 20),
              ActionButton(
                label: "Ver Ingredientes",
                icon: Icons.restaurant_menu,
                buttonColor: Colors.teal,
                onPressed: () => _showMessage(context, "Mostrando ingredientes..."),
              ),
              const SizedBox(height: 10),
              ActionButton(
                label: "Empezar Receta",
                icon: Icons.play_arrow,
                buttonColor: Colors.deepOrange,
                onPressed: () => _showMessage(context, "¡Manos a la obra!"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
