import 'package:flutter/material.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  // TEXTEDITINGCONTROLLER: Controladores obrigatórios para capturar o texto digitado pelo usuário
  final TextEditingController _nomeClienteController = TextEditingController();
  final TextEditingController _nomeProdutoController = TextEditingController();
  final TextEditingController _observacaoController = TextEditingController();

  // ALTERAÇÃO 7: Variável de estado para armazenar a quantidade de pedidos enviados com sucesso
  int _contadorPedidos = 0;

  // Boa prática em Flutter: Desalocar os controladores da memória quando a tela fechar
  @override
  void dispose() {
    _nomeClienteController.dispose();
    _nomeProdutoController.dispose();
    _observacaoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fazer Pedido'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '📝 Detalhes do seu Pedido',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),

            // ALTERAÇÃO 7: Exibição visual do contador de pedidos enviados
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: Text(
                'Pedidos enviados: $_contadorPedidos',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16, 
                  fontWeight: FontWeight.bold, 
                  color: Colors.orange,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // TEXTFIELD: Campo para o nome do cliente
            TextField(
              controller: _nomeClienteController,
              decoration: const InputDecoration(
                labelText: 'Nome do Cliente',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),

            // TEXTFIELD: Campo para o nome do produto desejado
            TextField(
              controller: _nomeProdutoController,
              decoration: const InputDecoration(
                labelText: 'Nome do Produto Desejado',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.fastfood),
              ),
            ),
            const SizedBox(height: 16),

            // TEXTFIELD: Campo para a observação do pedido
            TextField(
              controller: _observacaoController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Observação do Pedido',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
                prefixIcon: Padding(
                  padding: EdgeInsets.only(bottom: 40),
                  child: Icon(Icons.note),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // BOTÃO ENVIAR PEDIDO
            ElevatedButton.icon(
              onPressed: () {
                final cliente = _nomeClienteController.text;
                final produto = _nomeProdutoController.text;

                if (cliente.isEmpty || produto.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Por favor, preencha o seu nome e o produto!'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                // ALTERAÇÃO 7: O setState avisa o Flutter para atualizar a tela e incrementar o número
                setState(() {
                  _contadorPedidos++; 
                });

                // Mostra uma mensagem de confirmação com os dados capturados
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Pedido enviado com sucesso para $cliente! 🍔'),
                    backgroundColor: Colors.green,
                  ),
                );

                // Limpa os campos após o envio com sucesso para o usuário poder fazer outro pedido
                _nomeClienteController.clear();
                _nomeProdutoController.clear();
                _observacaoController.clear();
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.send),
              label: const Text('Enviar Pedido', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
