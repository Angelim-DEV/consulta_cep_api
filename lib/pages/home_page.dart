import 'package:flutter/material.dart';
import '../models/cep.dart';
import '../services/cep_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();

  final CepService service = CepService();

  Cep? endereco;
  bool carregando = false;
  String? erro;

  Future<void> pesquisar() async {
    setState(() {
      carregando = true;
      erro = null;
      endereco = null;
    });

    endereco = await service.buscarCep(controller.text);

    setState(() {
      carregando = false;

      if (endereco == null) {
        erro = 'CEP não encontrado ou inválido!';
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consultar CEP'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Digite o CEP',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: pesquisar,
                ),
              ),
            ),

            const SizedBox(height: 15),

            if (carregando)
              const CircularProgressIndicator(),

            if (erro != null)
              Text(
                erro!,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                ),
              ),

            if (endereco != null)
              Expanded(
                child: Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(top: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CEP: ${endereco!.cep}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Text('Logradouro: ${endereco!.logradouro}'),
                        const SizedBox(height: 8),

                        Text('Complemento: ${endereco!.complemento}'),
                        const SizedBox(height: 8),

                        Text('Bairro: ${endereco!.bairro}'),
                        const SizedBox(height: 8),

                        Text('Cidade: ${endereco!.localidade}'),
                        const SizedBox(height: 8),

                        Text('Estado: ${endereco!.estado}'),
                        const SizedBox(height: 8),

                        Text('UF: ${endereco!.uf}'),
                        const SizedBox(height: 8),

                        Text('Região: ${endereco!.regiao}'),
                        const SizedBox(height: 8),

                        Text('DDD: ${endereco!.ddd}'),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
