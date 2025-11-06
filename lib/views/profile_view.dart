import 'package:flutter/material.dart';
import '../theme/theme.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cremeClaro,
      appBar: AppBar(
        title: const Text('Perfil'),
        backgroundColor: AppColors.azulProfundo,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.laranjaVibrante,
              child: Icon(Icons.person, size: 50, color: AppColors.cremeClaro),
            ),
            const SizedBox(height: 20),
            const Text(
              'Pedro Silva',
              style: AppTextStyles.titulo,
            ),
            const SizedBox(height: 10),
            Text(
              'pedro@gmail.com',
              style: AppTextStyles.subtitulo,
            ),
          ],
        ),
      ),
    );
  }
}
