import 'package:exercicio3/pdoructo.dart';
import 'package:flutter/material.dart';


class PaginaConta extends StatelessWidget {
  final List<Producto> pratos;
  final List<Producto> bebidas;
  final int numPessoas;
  final double total;
  final double valorPorPessoa;

  const PaginaConta({
    super.key,
    required this.pratos,
    required this.bebidas,
    required this.numPessoas,
    required this.total,
    required this.valorPorPessoa,
  });

  @override
  Widget build(BuildContext context) {
    List<Producto> itensPedidos = [];

    for (Producto p in pratos) {
      if (p.qtd > 0) {
        itensPedidos.add(p);
      }
    }
    for (Producto b in bebidas) {
      if (b.qtd > 0) {
        itensPedidos.add(b);
      }
    }

    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        title: const Text('Conta Final', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Itens Pedidos:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),
            for (Producto item in itensPedidos)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${item.qtd}x  ${item.nome}', style: const TextStyle(fontSize: 15)),
                    Text(' ${item.calcSubtotal().toStringAsFixed(2)}' 'MT', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            const Divider(thickness: 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('TOTAL:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(' ${total.toStringAsFixed(2)}' 'MT', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepOrange)),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.green[50],
                border: Border.all(color: Colors.green),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(' ${total.toStringAsFixed(2)} MT / $numPessoas pessoas', style: const TextStyle(fontSize: 15)),
                  const SizedBox(height: 8),
                  const Text('Cada pessoa paga:', style: TextStyle(fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(
                    ' ${valorPorPessoa.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.green),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text('Voltar ao Menu', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
