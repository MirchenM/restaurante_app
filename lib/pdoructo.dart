class Producto {
  String nome;
  double preco;
  int qtd;

  Producto(this.nome, this.preco) : qtd =0;
  double calcSubtotal() {
    double subtot = preco * qtd;
    return subtot;
  }
}