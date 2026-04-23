import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CadastroProdutos extends StatefulWidget {
  const CadastroProdutos({super.key});

  @override
  State<CadastroProdutos> createState() => _CadastroProdutosState();
}

class _CadastroProdutosState extends State<CadastroProdutos> {
  var formKey = GlobalKey<FormState>();
  var descricaoController = TextEditingController();
  var precoController = TextEditingController();

  var categoriaSelecionada = 'Eletrônicos';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cadastro'),
      ),
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: EdgeInsets.only(top: 15),
        child: SizedBox.expand(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 300, maxHeight: 400),
              child: Form(
                key: formKey,
                child: Column(
                  spacing: 15,
                  children: [
                    TextFormField(
                      controller: descricaoController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Descricao',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'O campo é obrigatório';
                        }
                        return null;
                      },
                    ),
                    TextFormField(
                      controller: precoController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Preço',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'O campo é obrigatório';
                        }
                        return null;
                      },
                    ),

                    RadioGroup<String>(
                      groupValue: categoriaSelecionada,
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            categoriaSelecionada = value;
                          });
                        }
                      },
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text('Eletrônicos'),
                              Radio.adaptive(
                                value: 'Eletrônicos',
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text('Roupas'),
                              Radio.adaptive(
                                value: 'Roupas',
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text('Calçados'),
                              Radio.adaptive(
                                value: 'Calçados',
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text('Móveis'),
                              Radio.adaptive(
                                value: 'Móveis',
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text('Cosméticos'),
                              Radio.adaptive(
                                value: 'Cosméticos',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          try {
                            final supabase = Supabase.instance.client;
                            await supabase.from('produtos').insert({
                              'descricao': descricaoController.text,
                              'preco': precoController.text,
                              'categoria': categoriaSelecionada,
                            });

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Cadastro realizado com sucesso!"),
                                backgroundColor: Colors.green,
                              ),
                            );
                            Navigator.of(context).pop();
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Cadastro realizado com NÃO SUCESSO!"),

                                backgroundColor: const Color.fromARGB(255, 255, 0, 0),
                              ),
                            );
                          }
                        }
                      },
                      child: Text('Registrar'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
