import 'package:exercicio3/pagina_conta.dart';
import 'package:exercicio3/pdoructo.dart';
import 'package:flutter/material.dart';


class PaginaMenu extends StatefulWidget {
  const PaginaMenu({super.key});

  @override
  State<PaginaMenu> createState() => _PaginaMenuState();
}

class _PaginaMenuState extends State<PaginaMenu> {
  TextEditingController campoPessoas = TextEditingController(text: '1');

  List<Producto> pratos = [
    Producto('Frango Assado', 400.00),
    Producto('Peixe Grelhado', 200.00),
    Producto('Feijoada', 100.00),
  ];

  List<Producto> bebidas = [
    Producto('Agua 500 ML', 10.00),
    Producto('Sumos', 20.00),
    Producto('Refrescos', 30.00),
  ];

  double calcularTotal() {
    double total = 0;
    for (Producto p in pratos) {
      total = total + p.calcSubtotal();
    }
    for (Producto b in bebidas) {
      total = total + b.calcSubtotal();
    }
    return total;
  }

  void irParaConta() {
    int numPessoas = int.parse(campoPessoas.text);
    double total = calcularTotal();
    double valorPorPessoa = total / numPessoas;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaginaConta(
          pratos: pratos,
          bebidas: bebidas,
          numPessoas: numPessoas,
          total: total,
          valorPorPessoa: valorPorPessoa,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        title: const Text('Menu do Restaurante', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                const Text('Numero de pessoas na mesa:', style: TextStyle(fontSize: 16)),
                const SizedBox(width: 12),
                SizedBox(
                  width: 60,
                  child: TextField(
                    controller: campoPessoas,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(border: OutlineInputBorder()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Pratos', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepOrange)),
            const SizedBox(height: 8),
            for (Producto p in pratos) _cartaoProduto(p),
            const SizedBox(height: 20),
            const Text('Bebidas', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepOrange)),
            const SizedBox(height: 8),
            for (Producto b in bebidas) _cartaoProduto(b),
            const SizedBox(height: 24),
            Text(
              'Total:  ${calcularTotal().toStringAsFixed(2) }' ' MT ',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: irParaConta,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text('Ver Conta', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cartaoProduto(Producto producto) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        title: Text(producto.nome, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(' ${producto.preco.toStringAsFixed(2)}' 'MT'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.remove_circle, color: Colors.red),
              onPressed: () {
                if (producto.qtd > 0) {
                  setState(() {
                    producto.qtd = producto.qtd - 1;
                  });
                }
              },
            ),
            Text('${producto.qtd}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(Icons.add_circle, color: Colors.deepOrange),
              onPressed: () {
                setState(() {
                  producto.qtd = producto.qtd + 1;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
