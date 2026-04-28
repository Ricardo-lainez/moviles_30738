class PrimoModel {
  // Algoritmo de Euclides para calcular el MCD
  static int calcularMCD(int a, int b) {
    while (b != 0) {
      int temp = b;
      b = a % b;
      a = temp;
    }
    return a;
  }

  static bool sonPrimosRelativos(int n1, int n2) {
    return calcularMCD(n1, n2) == 1;
  }
}
