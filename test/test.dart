class Animal {
  void faireDuBruit() {
    print("Je fait une bruit generique");
  }
}

class Chien extends Animal {
  @override
  void faireDuBrui() {
    print("Wouf");
  }
}
