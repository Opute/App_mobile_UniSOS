import 'package:flutter/material.dart';
import 'chat_comunidade.dart';

class ComunidadesPage extends StatelessWidget {
  const ComunidadesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final comunidades = [
      {
        'nome': 'LGBTQIAP+',
        'tag': '#LGBTQIAP+',
        'avatar': 'assets/images/lgbt.png',
      },
      {
        'nome': 'Autistas',
        'tag': '#Neurodivergentes',
        'avatar': 'assets/images/autistas.png',
      },
      {
        'nome': 'Fulano Joãozinho',
        'tag': '#Black-Lives-Metter',
        'avatar': 'assets/images/fulano.png',
      },
      {
        'nome': 'Renova Vida',
        'tag': '#none',
        'avatar': 'assets/images/renova.png',
      },
      {
        'nome': 'Expulsos de Casa',
        'tag': '#none',
        'avatar': 'assets/images/expulsos.png',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Comunidades',
          style: TextStyle(
            color: Colors.black,
            fontSize: 36,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.grey),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: Column(
          children: [
            // 🔍 Campo de busca
            TextField(
              decoration: InputDecoration(
                hintText: 'Procure por comunidades',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFFFFF0F8),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Colors.transparent),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(
                    color: Colors.pinkAccent,
                    width: 1.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 📋 Lista de comunidades
            Expanded(
              child: ListView.builder(
                itemCount: comunidades.length,
                itemBuilder: (context, index) {
                  final c = comunidades[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF4F4F4),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundImage: AssetImage(c['avatar']!),
                          radius: 25,
                        ),
                        title: Text(
                          c['nome']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Text(
                          c['tag']!,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ChatPage(
                                nomeComunidade: c['nome']!,
                                avatarComunidade: c['avatar']!,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
