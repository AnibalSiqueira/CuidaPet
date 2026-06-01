import 'dart:io';

const String CITY = "Guaxupé";
const String ROAD = "Rua Domingos Zacherel";
const String NUMBER = "201";
const String RESTRICTED_CODE = "cuidapetrestrito";
const int CART_LIMIT = 3;

final Map<int, Map<String, dynamic>> CATALOG = {
  101: {
    "name": "Ração Royal Canin Indoor Para Cães Adultos De Porte Mini De Ambientes Internos 7,5kg",
    "price": 290.00,
  },
  102: {
    "name": "Ração Royal Canin Sterilised para Gatos Adultos Castrados",
    "price": 492.00,
  },
  103: {
    "name": "Bifinho Keldog para Cães Porte Pequeno Sabor Carne e Cereais",
    "price": 23.92,
  },
  104: {
    "name": "Fraldas Descartáveis Super Secão para Cães Machos com 12 Unidades",
    "price": 38.61,
  },
  201: {"name": "Banho e tosa", "price": 55.99},
  202: {"name": "Tosa higiênica", "price": 12.99},
  203: {"name": "Hidratação dos pelos", "price": 20.99},
};

void showWelcome() {
  stdout.write(
    "--------------------------- X ---------------------------" +
        "\n\nBem vindo ao autoatendimento do Cuidapet!" +
        "\n\nEndereço:" +
        "\n* Cidade: $CITY" +
        "\n* Rua: $ROAD" +
        "\n* Número: $NUMBER\n",
  );
}

String readName() {
  stdout.write("\nQual seu nome? ");
  return stdin.readLineSync().toString();
}

void showMainMenu(String name) {
  stdout.write(
    "\nPrezado(a), $name. Seja muito bem-vindo(a) ao nosso autoatendimento.\n" +
        "\n  1 - Ver promoções" +
        "\n  2 - Solicitar serviço" +
        "\n  3 - Listar carrinho de compra" +
        "\n  4 - Finalizar carrinho de compra" +
        "\n  0 - Sair" +
        "\n\nDigite sua opção desejada: ",
  );
}

void showPromotionsMenu() {
  stdout.write(
    "\nPromoções disponíveis:" +
        "\n  Código 101 - Ração Royal Canin Indoor Para Cães Adultos De Porte Mini De Ambientes Internos 7,5kg -- R\$ 290,00" +
        "\n  Código 102 - Ração Royal Canin Sterilised para Gatos Adultos Castrados -- R\$ 492,00" +
        "\n  Código 103 - Bifinho Keldog para Cães Porte Pequeno Sabor Carne e Cereais -- R\$ 23,92" +
        "\n  Código 104 - Fraldas Descartáveis Super Secão para Cães Machos com 12 Unidades -- R\$ 38,61" +
        "\n\n  8 - Adicionar ao carrinho de compras" +
        "\n  0 - Voltar" +
        "\n\nOpção: ",
  );
}

void showServicesMenu() {
  stdout.write(
    "\nServiços disponíveis:" +
        "\n  Código 201 - Banho e tosa -- R\$ 55,99" +
        "\n  Código 202 - Tosa higiênica -- R\$ 12,99" +
        "\n  Código 203 - Hidratação dos pelos -- R\$ 20,99" +
        "\n\n  8 - Adicionar ao carrinho de compras" +
        "\n  0 - Voltar" +
        "\n\nOpção: ",
  );
}

void showCart(List<Map<String, dynamic>> cart) {
  if (cart.isEmpty) {
    stdout.write("\nSeu carrinho está vazio.\n");
    return;
  }
  stdout.write("\nItens no carrinho:\n");
  double total = 0;
  for (var item in cart) {
    stdout.write(
      "  - ${item['name']} -- R\$ ${(item['price'] as double).toStringAsFixed(2)}\n",
    );
    total += item['price'] as double;
  }
  stdout.write("Total parcial: R\$ ${total.toStringAsFixed(2)}\n");
}

void addToCart(List<Map<String, dynamic>> cart) {
  if (cart.length >= CART_LIMIT) {
    stdout.write("\nSeu carrinho de compras já está cheio.\n");
    return;
  }
  stdout.write("Digite o código do produto: ");
  int code = int.parse(stdin.readLineSync().toString());
  if (!CATALOG.containsKey(code)) {
    stdout.write("\nCódigo inválido.\n");
    return;
  }
  cart.add(Map.from(CATALOG[code]!));
  stdout.write("\nProduto adicionado ao carrinho.\n");
}

double applyPaymentDiscount(double total) {
  stdout.write(
    "\nForma de pagamento:" +
        "\n  D - Dinheiro (10% de desconto)" +
        "\n  C - Cartão" +
        "\n\nOpção: ",
  );
  String payment = stdin.readLineSync().toString().toUpperCase();
  if (payment == "D") {
    double discount = total * 0.10;
    total -= discount;
    stdout.write("Desconto de 10%: -R\$ ${discount.toStringAsFixed(2)}\n");
  }
  stdout.write("Valor final: R\$ ${total.toStringAsFixed(2)}\n");
  return total;
}

double checkout(List<Map<String, dynamic>> cart) {
  if (cart.isEmpty) {
    stdout.write("\nCarrinho vazio. Nada a finalizar.\n");
    return 0;
  }
  double total = cart.fold(
    0.0,
    (sum, item) => sum + (item['price'] as double),
  );
  stdout.write("\nTotal dos itens: R\$ ${total.toStringAsFixed(2)}");
  return applyPaymentDiscount(total);
}

void handleSubMenu(List<Map<String, dynamic>> cart, bool isPromotions) {
  bool inSubMenu = true;
  while (inSubMenu) {
    isPromotions ? showPromotionsMenu() : showServicesMenu();
    int subOption = int.parse(stdin.readLineSync().toString());
    switch (subOption) {
      case 8:
        addToCart(cart);
        break;
      case 0:
        inSubMenu = false;
        break;
      default:
        stdout.write("\nOpção inválida.\n");
    }
  }
}

double employeeArea() {
  stdout.write("\n--- ÁREA RESTRITA ---\n");
  stdout.write("Nome do cliente: ");
  String clientName = stdin.readLineSync().toString();
  stdout.write("Valor gasto na loja: R\$ ");
  double amount = double.parse(stdin.readLineSync().toString());
  double finalAmount = applyPaymentDiscount(amount);
  stdout.write(
    "\nCliente: $clientName -- Valor final: R\$ ${finalAmount.toStringAsFixed(2)}\n",
  );
  return finalAmount;
}

void showDailyReport(int salesCount, double totalSales) {
  stdout.write(
    "\n--------------------------- X ---------------------------" +
        "\nVendas do dia: $salesCount" +
        "\nTotal arrecadado: R\$ ${totalSales.toStringAsFixed(2)}\n",
  );
}

void main() {
  int salesCount = 0;
  double totalSales = 0;
  bool running = true;

  while (running) {
    showWelcome();
    String name = readName();

    if (name == RESTRICTED_CODE) {
      double saleValue = employeeArea();
      if (saleValue > 0) {
        salesCount++;
        totalSales += saleValue;
      }
      continue;
    }

    List<Map<String, dynamic>> cart = [];
    bool clientActive = true;

    while (clientActive) {
      showMainMenu(name);
      int option = int.parse(stdin.readLineSync().toString());

      switch (option) {
        case 1:
          handleSubMenu(cart, true);
          break;
        case 2:
          handleSubMenu(cart, false);
          break;
        case 3:
          showCart(cart);
          break;
        case 4:
          double saleValue = checkout(cart);
          if (saleValue > 0) {
            salesCount++;
            totalSales += saleValue;
            cart.clear();
          }
          break;
        case 0:
          clientActive = false;
          running = false;
          break;
        default:
          stdout.write("\nOpção inválida. Por favor, digite uma opção de 0 a 4.\n");
      }
    }
  }

  showDailyReport(salesCount, totalSales);
}