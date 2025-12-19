import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  final String nomeComunidade;
  final String avatarComunidade;

  const ChatPage({
    Key? key,
    required this.nomeComunidade,
    required this.avatarComunidade,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.grey),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(avatarComunidade),
              radius: 20,
            ),
            const SizedBox(width: 10),
            Text(
              nomeComunidade,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          // Área de mensagens (adicione sua lógica de mensagens aqui)
          Expanded(
            child: ListView.builder(
              itemCount: 20, // Substitua pelo número de mensagens
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    'Mensagem $index',
                  ), // Substitua pela mensagem real
                );
              },
            ),
          ),
          // Área de entrada de mensagem
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Digite sua mensagem...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    // Lógica para enviar a mensagem
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
