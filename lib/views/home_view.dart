import 'package:flutter/material.dart';
import '../theme/theme.dart';
import 'pet_register_view.dart'; // nova tela

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _selectedIndex = 0;
  bool _isDarkMode = false;

  // Adiciona a tela de cadastro de pets na lista de páginas
  final List<Widget> _pages = [
    Center(child: Text('Home', style: AppTextStyles.titulo)),
    Center(child: Text('Pesquisar', style: AppTextStyles.titulo)),
    Center(child: Text('Perfil', style: AppTextStyles.titulo)),
    const PetRegisterView(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Configurações'),
        content: Row(
          children: [
            const Text('Modo Escuro'),
            const Spacer(),
            Switch(
              value: _isDarkMode,
              onChanged: (value) {
                setState(() {
                  _isDarkMode = value;
                });
                Navigator.pop(context); // fecha o dialog
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode
          ? ThemeData.dark().copyWith(
              scaffoldBackgroundColor: AppColors.azulProfundo,
              appBarTheme: const AppBarTheme(
                backgroundColor: AppColors.azulProfundo,
              ),
              bottomNavigationBarTheme: BottomNavigationBarThemeData(
                backgroundColor: AppColors.azulProfundo,
              ),
            )
          : ThemeData(
              primaryColor: AppColors.azulProfundo,
              scaffoldBackgroundColor: AppColors.cremeClaro,
              appBarTheme: const AppBarTheme(
                backgroundColor: AppColors.azulProfundo,
              ),
              bottomNavigationBarTheme: BottomNavigationBarThemeData(
                backgroundColor: AppColors.cremeClaro,
              ),
            ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Home'),
          actions: [
            IconButton(
              icon: const Icon(Icons.settings, color: AppColors.cremeClaro),
              onPressed: _showSettingsDialog,
            ),
          ],
        ),
        body: _pages[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: AppColors.laranjaVibrante,
          unselectedItemColor: AppColors.azulProfundo,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Pesquisar',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Perfil',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.pets),
              label: 'Cadastrar Pet',
            ),
          ],
        ),
      ),
    );
  }
}
