import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PetListView extends StatefulWidget {
  const PetListView({Key? key}) : super(key: key);

  @override
  State<PetListView> createState() => _PetListViewState();
}

class _PetListViewState extends State<PetListView> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Map<String, dynamic>>> getPets() async {
    final querySnapshot = await _firestore.collection('pets').get();
    return querySnapshot.docs
        .map((doc) => {'id': doc.id, ...doc.data()})
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: getPets(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Text('Erro ao carregar pets: ${snapshot.error}'),
          );
        }

        final pets = snapshot.data ?? [];

        if (pets.isEmpty) {
          return const Center(child: Text('Nenhum pet cadastrado.'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: pets.length,
          itemBuilder: (context, index) {
            final pet = pets[index];
            final nome = pet['nome'] ?? 'Sem nome';
            final especie = pet['especie'] ?? 'Sem espécie';
            final idade = pet['idade'] ?? 'Idade não informada';
            final descricao = pet['descricao'] ?? '';
            final imagem = pet['imagem'] ?? '';

            Widget imageWidget;

            // Verifica se a imagem é base64 (não começa com "http")
            if (imagem.isNotEmpty && !imagem.startsWith('http')) {
              try {
                imageWidget = Image.memory(
                  base64Decode(imagem),
                  fit: BoxFit.cover,
                  height: 180,
                  width: double.infinity,
                );
              } catch (e) {
                imageWidget = Container(
                  height: 180,
                  color: Colors.grey[300],
                  alignment: Alignment.center,
                  child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                );
              }
            } else {
              // Caso não tenha imagem ou seja inválida
              imageWidget = Container(
                height: 180,
                color: Colors.grey[200],
                alignment: Alignment.center,
                child: const Icon(Icons.pets, size: 50, color: Colors.grey),
              );
            }

            return Card(
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(15)),
                    child: imageWidget,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          nome,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text('Espécie: $especie'),
                        Text('Idade: $idade'),
                        const SizedBox(height: 8),
                        Text(
                          descricao,
                          style: const TextStyle(color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
