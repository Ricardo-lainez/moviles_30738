import '../model/primo_model.dart';

class PrimoController {
  String verificar(String ingreso1, String ingreso2) {
    // Validaciones de ingreso vacío
    if (ingreso1.trim().isEmpty || ingreso2.trim().isEmpty) {
      return 'Ingrese ambos números';
    }

    final n1 = int.tryParse(ingreso1);
    final n2 = int.tryParse(ingreso2);

    // Validar que sean números enteros
    if (n1 == null || n2 == null) {
      return 'Ingrese números válidos';
    }

    // Validar que sean enteros positivos
    if (n1 <= 0 || n2 <= 0) {
      return 'Ingrese números enteros positivos';
    }

    // Traer cálculos
    final sonRelativos = PrimoModel.sonPrimosRelativos(n1, n2);

    if (sonRelativos) {
      return 'Resultado: 1 (Son primos relativos)';
    } else {
      return 'Resultado: 0 (No son primos relativos)';
    }
  }
}
