import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CadastroPetPage extends StatefulWidget {
  const CadastroPetPage({super.key});

  @override
  _CadastroPetPageState createState() => _CadastroPetPageState();
}

class _CadastroPetPageState extends State<CadastroPetPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController especieController = TextEditingController();
  final TextEditingController idadeController = TextEditingController();
  final TextEditingController racaController = TextEditingController();
  final TextEditingController statusController = TextEditingController();

  File? imagemSelecionada;
  String? imagemBase64;
  bool carregando = false;

  // Seleciona imagem da galeria e converte para Base64
  Future<void> selecionarImagem() async {
    try {
      final picker = ImagePicker();
      final imagem = await picker.pickImage(source: ImageSource.gallery);

      if (imagem != null) {
        final bytes = await File(imagem.path).readAsBytes();
        setState(() {
          imagemSelecionada = File(imagem.path);
          imagemBase64 = base64Encode(bytes); // salva Base64 puro
        });
      }
    } catch (e) {
      debugPrint('Erro ao selecionar imagem: $e');
    }
  }

  // Cadastra pet no Firestore
  Future<void> cadastrarPet() async {
    if (!_formKey.currentState!.validate()) return;

    if (imagemBase64 == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecione uma imagem do pet')),
      );
      return;
    }

    setState(() => carregando = true);

    try {
      await FirebaseFirestore.instance.collection('pets').add({
        'nome': nomeController.text,
        'especie': especieController.text,
        'idade': int.tryParse(idadeController.text) ?? 0,
        'raca': racaController.text,
        'status': statusController.text,
        'imagem': imagemBase64, // Base64 puro
        'criadoEm': DateTime.now(),
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pet cadastrado com sucesso!')),
        );
        Navigator.pop(context); // volta para a lista
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao cadastrar pet: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => carregando = false);
    }
  }

  @override
  void dispose() {
    nomeController.dispose();
    especieController.dispose();
    idadeController.dispose();
    racaController.dispose();
    statusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastrar Pet')),
      body: carregando
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: selecionarImagem,
                        child: imagemSelecionada != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.file(
                                  imagemSelecionada!,
                                  height: 150,
                                  width: 150,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Container(
                                height: 150,
                                width: 150,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.camera_alt, size: 50),
                              ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: nomeController,
                        decoration: const InputDecoration(labelText: 'Nome'),
                        validator: (v) =>
                            v!.isEmpty ? 'Informe o nome do pet' : null,
                      ),
                      TextFormField(
                        controller: especieController,
                        decoration:
                            const InputDecoration(labelText: 'Espécie'),
                      ),
                      TextFormField(
                        controller: idadeController,
                        decoration: const InputDecoration(labelText: 'Idade'),
                        keyboardType: TextInputType.number,
                      ),
                      TextFormField(
                        controller: racaController,
                        decoration: const InputDecoration(labelText: 'Raça'),
                      ),
                      TextFormField(
                        controller: statusController,
                        decoration: const InputDecoration(labelText: 'Status'),
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton.icon(
                        onPressed: cadastrarPet,
                        icon: const Icon(Icons.pets),
                        label: const Text('Cadastrar Pet'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 48),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
