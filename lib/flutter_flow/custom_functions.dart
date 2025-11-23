String? calcularEstanciaTexto(DateTime start, DateTime end) {
  final duration = end.difference(start);
  return '${duration.inDays} days';
}

double calculartasas(double amount, int guests) {
  return amount * 0.1; // Dummy logic
}

double tax(double rate, double amount) {
  return amount * (rate / 100);
}

double calcularTotalReserva(
    double price, double seguro, double fee, double? cleaning, int? guests, double taxRate) {
  return price + seguro + fee + (cleaning ?? 0);
}

double subtractAmount(double a, double b) {
  return a - b;
}
