import 'package:flutter/material.dart';
import 'package:lanchonete/pages/card_produto.dart';
import 'package:lanchonete/pages/details_page.dart';
import 'package:lanchonete/pages/order_page.dart';
//To deixando algumas coisas em comentario para eu poder saber melhor quando for ter prova para eu olhar o codigo

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lanchonete Express',
      theme: ThemeData(
        // Altera o padrão visual geral do aplicativo para tons de laranja
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Lanchonete Express'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Lista com as especificações de cada produto solicitado
  final List<Map<String, String>> _cardapio = [
    {
      'nome': 'X-Burguer',
      'preco': 'R\$ 18,00',
      'descricao': 'Pão, carne, queijo e molho especial.'
    },
    {
      'nome': 'Batata Frita',
      'preco': 'R\$ 12,00',
      'descricao': 'Porção individual crocante.'
    },
    {
      'nome': 'Suco Natural',
      'preco': 'R\$ 8,00',
      'descricao': 'Suco gelado da fruta.'
    },
    {
      'nome': 'Combo Especial',
      'preco': 'R\$ 28,00',
      'descricao': 'X-Burguer, batata e suco.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Altera o plano de fundo do AppBar usando o esquema de cores gerado
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Column(
        children: <Widget>[
          // Texto fixo de boas-vindas no topo do aplicativo
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              '🍔 Bem-vindo à Lanchonete Express! 🍟\nConfira nosso cardápio exclusivo:',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // Botão para abrir a tela de formulário de pedidos
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const OrderPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              icon: const Icon(Icons.shopping_cart),
              label: const Text(
                'Fazer Pedido', 
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // ALTERAÇÃO 6: Adicionado o botão "Ver promoção" que abre o BottomSheet
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
            child: OutlinedButton.icon(
              onPressed: () {
                // SHOWMODALBOTTOMSHEET: Componente nativo para deslizar uma janela de opções vinda do rodapé
                showModalBottomSheet(
                  context: context,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)), // Arredonda o topo do modal
                  ),
                  builder: (BuildContext context) {
                    return Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min, // Faz o modal ocupar apenas o tamanho necessário do conteúdo
                        children: [
                          const Text(
                            '🎉 PROMOÇÃO DO DIA! 🎉',
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.orange),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Na compra de um X-Burguer, o suco sai pela metade do preço!',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: () => Navigator.pop(context), // Fecha o modal
                            child: const Text('Entendido'),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 45),
                side: const BorderSide(color: Colors.orange, width: 2),
                foregroundColor: Colors.orange.shade900,
              ),
              icon: const Icon(Icons.local_offer),
              label: const Text(
                'Ver promoção', 
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // Garante que a lista preencha a dimensão restante do layout vertical
          Expanded(
            child: ListView.builder(
              itemCount: _cardapio.length,
              itemBuilder: (context, index) {
                final produto = _cardapio[index];
                
                return CardProduto(
                  nome: produto['nome']!,
                  preco: produto['preco']!,
                  descricao: produto['descricao']!,
                  aoClicar: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailsPage(produto: produto),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


//List<Map<String, String>> _cardapio: Coleção indexada que armazena os dados dos lanches através de associações chave-valor (como 'nome', 'preco'), eliminando o antigo contador numérico de sua aplicação.
//ListView.builder: Componente otimizado para gerar listas em fluxo contínuo. Ele lê de forma automática as posições (parâmetro index) da variável _cardapio para desenhar cada produto dinamicamente na tela.
//Expanded: Ajusta de maneira flexível a área de exibição ocupada pelo ListView.builder. Sem ele, a lista se expandiria infinitamente gerando erros fatais de layout ao conflitar com outros elements verticais.
//Card: Elemento gráfico estruturado em formato de bloco com bordas suavemente arredondadas e efeito de sombra (elevation). Serve para isolar visualmente as informações de cada item do cardápio.
//Navigator.push: Comando nativo do ecossistema Flutter responsável pela transição de telas. Ele empilha uma nova rota por cima da visualização atual.
//MaterialPageRoute: Componente de infraestrutura de navigation que cria a animação padrão de entrada para a nova janela de acordo com as diretrizes do sistema operacional (Android ou iOS).
//CardProduto: Widget personalizado e isolado criado para padronizar o visual dos itens do cardápio e evitar repetição desnecessária de código (DRY - Don't Repeat Yourself).
//OrderPage: Nova tela com formulário que utiliza TextField e TextEditingController para capturar dados digitados (nome do cliente, produto e observações) de forma interativa.
//showModalBottomSheet: Exibe um painel semi-persistente na parte inferior do aplicativo, ideal para apresentar informações rápidas ou opções adicionais sem perder o contexto da tela atual.
//mainAxisSize: MainAxisSize.min: Por padrão, a Column tenta esticar o conteúdo até o final da altura disponível da tela inteira. Colocar MainAxisSize.min dentro da Column do modal força ele a ficar baixinho, subindo apenas o tamanho exato dos textos e do botão "Entendido". Se você esquecer disso na prova, o modal vai subir cobrindo quase a tela inteira.
//Navigator.pop(context): Assim como serve para fechar uma tela normal, o Navigator.pop também é o comando usado para fechar/recolher o showModalBottomSheet programaticamente por meio de um botão interno.

//Parte 2 
//Estrutura e Interface Base
//Qual é a função do Scaffold em uma tela Flutter?Ele funciona como o esqueleto estrutural de uma tela baseada no Material Design. Ele fornece uma estrutura pronta com espaços definidos para os principais componentes visuais de uma página, como a barra superior (appBar), o corpo da tela (body) e botões flutuantes (floatingActionButton).
//Para que serve o AppBar?É a barra de ferramentas localizada no topo da tela. Ela serve para exibir o título da página atual, mostrar botões de ações rápidas (como um ícone de carrinho ou configurações) e fornecer automaticamente o botão de voltar quando o usuário navega para uma nova tela.
//Para que serve o SnackBar?É uma pequena barra de mensagem informativa que aparece temporariamente no rodapé da tela. Ela serve para dar um feedback rápido ao usuário sobre uma ação que acabou de acontecer, como avisar que um formulário foi enviado com sucesso ou que ocorreu um erro de validação.
//O que o showModalBottomSheet faz no aplicativo?Ele abre um painel ou janela semi-persistente que desliza de baixo para cima na tela, cobrindo parcialmente o conteúdo atual. É ideal para apresentar informações rápidas, menus de contexto ou promoções sem fazer o usuário mudar de tela.
// Gerenciamento de Estado e Animação
//Qual é a diferença entre StatelessWidget e StatefulWidget?O StatelessWidget é um widget estático/imutável; uma vez desenhado na tela, ele não consegue mudar suas próprias informações visualmente (ex: um texto fixo). Já o StatefulWidget é dinâmico e possui um estado interno mutável; ele consegue rastrear alterações de dados e redesenhar a tela em tempo de execução quando esses dados mudam.
//Para que serve o setState?É o método responsável por avisar o framework do Flutter que o estado interno do widget mudou. Quando o setState é chamado, ele força o método build do StatefulWidget a executar novamente, atualizando os elementos visuais na tela com as novas informações na memória.
//Para que serve o AnimatedContainer?Ele funciona como um Container tradicional, mas automatiza animações. Sempre que o widget é reconstruído (via setState) com novos valores em suas propriedades (como cor, tamanho, borda ou arredondamento), o AnimatedContainer calcula e renderiza visualmente a transição suave quadro a quadro durante um tempo definido.
// Navegação entre Telas
//Explique o que acontece quando usamos Navigator.push.O Navigator.push adiciona (empilha) uma nova rota/tela por cima da tela atual na pilha de navegação do aplicativo. A tela anterior continua existindo na memória do celular, logo abaixo da nova tela que foi aberta.
//Explique o que acontece quando usamos Navigator.pop.O Navigator.pop remove (desempilha) a tela que está no topo da pilha de navegação. Isso faz com que a tela seja fechada e destruída da memória, trazendo o usuário de volta para a tela que estava imediatamente abaixo dela.
//Formulários, Validação e Dados
//Para que serve o TextEditingController?É o controlador responsável por gerenciar e monitorar um campo de texto (TextField). Ele permite ler em tempo real o texto que o usuário digitou, limpar o campo programaticamente ou inserir um texto inicial padrão.
//Por que é importante validar os campos antes de enviar o pedido?Para garantir a integridade dos dados e evitar falhas no sistema. Validar os campos impede que o aplicativo envie informações incompletas ou incorretas (como um pedido sem nome de cliente ou sem produto) para o banco de dados ou para a cozinha da lanchonete.
//Layout, Responsividade e Componentização
//Por que usamos SingleChildScrollView em algumas telas?Para tornar a tela rolável e responsiva. Sem ele, se o conteúdo da tela for maior do que o tamanho físico do celular, ou se o teclado virtual subir e esmagar o espaço disponível, o Flutter gera um erro fatal de layout conhecido como estouro de tela (RenderFlex overflowed).
//Qual a diferença entre usar Column e ListView?A Column apenas empilha os widgets verticalmente de cima para baixo e estoura o layout se o conteúdo passar do tamanho da tela. O ListView também empilha elementos na vertical, mas já possui uma barra de rolagem nativa e é otimizado para renderizar grandes listas de dados de forma dinâmica e eficiente.
//Qual a vantagem de criar um widget personalizado como o CardProduto?A principal vantagem é a reutilização de código (princípio DRY - Don't Repeat Yourself). Em vez de escrever o mesmo design de cartão várias vezes para cada hambúrguer ou batata frita, você escreve o layout uma única vez e o reaproveita mudando apenas os parâmetros recebidos.
//Por que separar partes do código em widgets pode deixar o projeto melhor?Isso melhora drasticamente a organização, legibilidade e manutenção do projeto. Arquivos menores focados em uma única responsabilidade tornam o código muito mais fácil de ler, depurar erros isolados e evoluir o aplicativo em equipe de maneira profissional.