import 'dart:io';

// Variáveis globais para o relatório de fechamento (Fase 8 e 9)
double totalVendasDia = 0.0;
int quantidadeClientesDia = 0;

void main() {
  while (true) {
    print("\n==========================================");
    print("Bem-vindo ao autoatendimento do Cuidapet");
    exibirInformacoesLoja();

    stdout.write("\nPor favor, digite seu nome (ou '0' para fechar o sistema): ");
    String nome = stdin.readLineSync() ?? "";

    if (nome == "0") {
      exibirRelatorioFinal();
      break;
    }

    if (nome == "cuidapetrestrito") {
      areaRestrita();
    } else {
      processarAtendimentoCliente(nome);
    }
  }
}

void exibirInformacoesLoja() {
  String endereco = "Rua dos Pets, 123";
  String telefone = "(11) 9999-9999";
  print("Endereço: $endereco | Tel: $telefone");
}

void exibirMensagemBoasVindas(String nome) {
  print("\nPrezado(a), $nome. Seja muito bem-vindo(a) à nossa loja.");
  print("Oferecemos em nossa loja produtos e serviços para seu PET.");
  print("Para venda de produtos, procure o colaborador Junior e, para serviços como banho ou tosa, procure o colaborador Neto.");
  print("Obrigado e esperamos que tenha uma ótima experiência em nossa loja.");
}


double calcularDesconto(double valor, double percentual) {
  return valor - (valor * (percentual / 100));
}


void processarAtendimentoCliente(String nome) {
  exibirMensagemBoasVindas(nome);
  
  List<String> carrinhoNomes = [];
  List<double> carrinhoValores = [];

  while (true) {
    print("\n--- MENU PRINCIPAL ---");
    print("1 - Ver promoções");
    print("2 - Solicitar serviço");
    print("3 - Listar carrinho de compra");
    print("4 - Finalizar carrinho de compra");
    print("0 - Sair");
    stdout.write("Digite sua opção desejada: ");
    String? opcao = stdin.readLineSync();

    if (opcao == "0") break;

    switch (opcao) {
      case "1":
        adicionarItem(carrinhoNomes, carrinhoValores, "produtos");
        break;
      case "2":
        adicionarItem(carrinhoNomes, carrinhoValores, "servicos");
        break;
      case "3":
        listarCarrinho(carrinhoNomes, carrinhoValores);
        break;
      case "4":
        finalizarVenda(carrinhoNomes, carrinhoValores);
        return; // Sai do atendimento após finalizar
      default:
        print("Opção inválida!");
    }
  }
}

void adicionarItem(List<String> nomes, List<double> valores, String tipo) {
  if (nomes.length >= 3) {
    print("\nAtenção: Seu carrinho de compras já está cheio (máximo 3 itens)!");
    return;
  }

  if (tipo == "produtos") {
    print("\n101 - Ração Royal Canin Indoor 7,5kg - R\$ 290.00");
    print("102 - Ração Royal Canin Sterilised - R\$ 492.00");
    print("103 - Bifinho Keldog - R\$ 23.92");
    print("104 - Fraldas Descartáveis - R\$ 38.61");
  } else {
    print("\n201 - Banho e tosa - R\$ 55.99");
    print("202 - Tosa higiênica - R\$ 12.99");
    print("203 - Hidratação dos pelos - R\$ 20.99");
  }

  print("8 - Adicionar ao carrinho | 0 - Voltar");
  stdout.write("Opção: ");
  String? subOpcao = stdin.readLineSync();

  if (subOpcao == "8") {
    stdout.write("Digite o código do item: ");
    String? codigo = stdin.readLineSync();
    
    // Simulação de banco de dados simples (Mapa)
    Map<String, dynamic> itens = {
      "101": ["Ração RC Indoor", 290.00],
      "102": ["Ração RC Sterilised", 492.00],
      "103": ["Bifinho Keldog", 23.92],
      "104": ["Fraldas Descartáveis", 38.61],
      "201": ["Banho e tosa", 55.99],
      "202": ["Tosa higiênica", 12.99],
      "203": ["Hidratação pelos", 20.99],
    };

    if (itens.containsKey(codigo)) {
      nomes.add(itens[codigo][0]);
      valores.add(itens[codigo][1]);
      print("Item adicionado com sucesso!");
    } else {
      print("Código inválido.");
    }
  }
}

void listarCarrinho(List<String> nomes, List<double> valores) {
  print("\n--- SEU CARRINHO ---");
  if (nomes.isEmpty) {
    print("O carrinho está vazio.");
  } else {
    double total = 0;
    for (int i = 0; i < nomes.length; i++) {
      print("${nomes[i]} - R\$ ${valores[i].toStringAsFixed(2)}");
      total += valores[i];
    }
    print("Total atual: R\$ ${total.toStringAsFixed(2)}");
  }
}

void finalizarVenda(List<String> nomes, List<double> valores) {
  if (nomes.isEmpty) {
    print("Não há itens para finalizar.");
    return;
  }

  double total = valores.reduce((a, b) => a + b);
  print("\nTotal da compra: R\$ ${total.toStringAsFixed(2)}");
  stdout.write("Forma de pagamento (D - Dinheiro / C - Cartão): ");
  String? pgto = stdin.readLineSync()?.toUpperCase();

  double valorFinal = (pgto == "D") ? calcularDesconto(total, 10) : total;

  print("Pagamento realizado! Valor final: R\$ ${valorFinal.toStringAsFixed(2)}");
  
  totalVendasDia += valorFinal;
  quantidadeClientesDia++;
}

void areaRestrita() {
  print("\n--- ACESSO RESTRITO AOS FUNCIONÁRIOS ---");
  stdout.write("Nome do cliente: ");
  String nomeCli = stdin.readLineSync() ?? "Consumidor";
  stdout.write("Valor total gasto: ");
  double valorGasto = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;
  stdout.write("Forma de pagamento (D/C): ");
  String pgto = (stdin.readLineSync() ?? "C").toUpperCase();

  double valorFinal = (pgto == "D") ? calcularDesconto(valorGasto, 10) : valorGasto;

  print("Venda registrada para $nomeCli. Total: R\$ ${valorFinal.toStringAsFixed(2)}");
  
  totalVendasDia += valorFinal;
  quantidadeClientesDia++;
}

void exibirRelatorioFinal() {
  print("\n==========================================");
  print("FECHAMENTO DO DIA");
  print("Quantidade de atendimentos: $quantidadeClientesDia");
  print("Valor total em vendas: R\$ ${totalVendasDia.toStringAsFixed(2)}");
  print("Sistema encerrado.");
  print("==========================================");
}
