import 'package:flutter/material.dart';

class DetailsPage extends StatefulWidget {
  final Map<String, String> produto;

  const DetailsPage({super.key, required this.produto});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  // Variável de controle: define se o destaque está ativo ou não
  bool _isDestaque = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.produto['nome']!),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ANIMATEDCONTAINER: Altera visualmente o tamanho, cor e borda com animação suave
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: _isDestaque ? Colors.orange.shade100 : Colors.transparent,
                borderRadius: BorderRadius.circular(_isDestaque ? 12 : 0),
                border: Border.all(
                  color: _isDestaque ? Colors.orange : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _isDestaque ? Icons.star : Icons.star_border,
                    color: _isDestaque ? Colors.orange.shade800 : Colors.grey,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _isDestaque 
                        ? '🔥 Produto mais pedido da semana!' 
                        : 'Produto Regular',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _isDestaque ? Colors.orange.shade900 : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            Text(
              widget.produto['nome']!,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              widget.produto['preco']!,
              style: const TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            const Text(
              'Ingredientes / Composição:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              widget.produto['descricao']!,
              style: const TextStyle(fontSize: 16),
            ),
            
            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Botão para Voltar à tela anterior
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context); // Remove a tela atual da pilha
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Voltar'),
                ),

                // Botão Adicionar Destaque que gerencia o estado da tela
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      _isDestaque = !_isDestaque;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isDestaque ? Colors.orange : Colors.grey.shade300,
                    foregroundColor: _isDestaque ? Colors.white : Colors.black,
                  ),
                  icon: const Icon(Icons.flash_on),
                  label: Text(_isDestaque ? 'Remover Destaque' : 'Adicionar Destaque'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
