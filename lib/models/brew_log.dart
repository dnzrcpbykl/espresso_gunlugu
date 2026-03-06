class BrewLog {
  final String coffeeName;
  final String beanName;
  final double rating;
  final DateTime date;
  final String note;

  BrewLog({
    required this.coffeeName,
    required this.beanName,
    required this.rating,
    required this.date,
    required this.note,
  });
}

// Şimdilik boş bir liste ile başlıyoruz, kullanıcı ekledikçe dolacak
List<BrewLog> userBrewLogs = [];