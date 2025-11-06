import 'package:flutter/material.dart';
import '../theme/theme.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cremeClaro,
      appBar: AppBar(
        title: const Text('Pesquisar'),
        backgroundColor: AppColors.azulProfundo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Digite algo para pesquisar...',
                prefixIcon: const Icon(Icons.search, color: AppColors.azulProfundo),
                filled: true,
                fillColor: AppColors.cremeClaro,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Center(
                child: Text(
                  'Resultados aparecerão aqui',
                  style: AppTextStyles.subtitulo,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
