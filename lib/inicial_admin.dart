import 'package:flutter/material.dart';
import 'package:pdv_sys/cadastro_produtos.dart';
import 'package:pdv_sys/produto.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class InicialAdmin extends StatefulWidget {
  const InicialAdmin({super.key});

  @override
  State<InicialAdmin> createState() => _InicialAdminState();
}

class _InicialAdminState extends State<InicialAdmin> {
  List<Produto> produtos = [];
  @override
  void initState() {
    super.initState();
    consultaProdutos();
  }

  void consultaProdutos() async {
    final supabase = Supabase.instance.client;
    final produtosLista = await supabase.from('produtos').select();
    print("produtos: $produtosLista");
    setState(() {
      produtos = produtosLista.map(
        (e) {
          return Produto(
            descricao: e["descricao"],
            preco: e["preco"],
            categoria: e["categoria"],
          );
        },
      ).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Produtos'),
        backgroundColor: const Color.fromARGB(255, 190, 255, 209),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 500,
          ),
          child: ListView.builder(
            itemCount: produtos.length,
            itemBuilder: (context, index) {
              final Produto produtoCorrente = produtos[index];
              return Card(
                elevation: 8.0,
                child: ListTile(
                  leading: Icon(Icons.assignment_rounded),
                  title: Text(produtoCorrente.descricao),
                  subtitle: Text(
                    "Produto: ${produtoCorrente.descricao}\nCategoria: ${produtoCorrente.categoria}\nValor: ${produtoCorrente.preco}",
                  ),
                  trailing: Text(index.toString()),
                ),
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) {
                consultaProdutos();
                return CadastroProdutos();
              },
            ),
          );
        },
        tooltip: 'Adicionar',
        child: const Icon(Icons.add),
      ),
    );
  }
}
