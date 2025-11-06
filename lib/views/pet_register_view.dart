import 'package:flutter/material.dart';
import '../theme/theme.dart';

class PetRegisterView extends StatelessWidget {
  const PetRegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Tela de Cadastro de Pet',
        style: AppTextStyles.titulo,
        textAlign: TextAlign.center,
      ),
    );
  }
}
