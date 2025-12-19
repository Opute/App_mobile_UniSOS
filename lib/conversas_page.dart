import 'package:flutter/material.dart';
import 'chat_conversas.dart';

class ConversasPage extends StatelessWidget {
  const ConversasPage({super.key});

  @override
  Widget build(BuildContext context) {
    final users = [
      {
        'nome': 'Basil',
        'tag': '#Psicólogo',
        'avatar': 'assets/images/basil.png',
      },
      {
        'nome': 'iLUXminada',
        'tag': '#Neuropsicóloga',
        'avatar': 'assets/images/luxminada.png',
      },
      {
        'nome': 'Catia',
        'tag': '#Black-Lives-Metter',
        'avatar': 'assets/images/catia.png',
      },
      {
        'nome': 'Homer',
        'tag': '#Psicólogo',
        'avatar': 'assets/images/homer.png',
      },
      {
        'nome': 'Gabriel Craft',
        'tag': '#Psicólogo',
        'avatar': 'assets/images/gabriel.png',
      },
      {
        'nome': 'Pidreda Noob',
        'tag': '#LGBTQIAP+',
        'avatar': 'assets/images/pidreda.png',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Conversas',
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
                hintText: 'Procure por usuários validados',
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

            // 👥 Lista de conversas
            Expanded(
              child: ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF4F4F4),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundImage: AssetImage(user['avatar']!),
                          radius: 25,
                        ),
                        title: Text(
                          user['nome']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Text(
                          user['tag']!,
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
                                nomeUsuario: user['nome']!,
                                avatarUsuario: user['avatar']!,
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
