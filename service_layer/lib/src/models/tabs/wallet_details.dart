class WalletScreenLink {
  final String id;
  final String title;
  final String route;

  const WalletScreenLink({required this.id, required this.title, required this.route});

  factory WalletScreenLink.fromMap(Map<String, dynamic> map) => WalletScreenLink(
        id: map['id'] as String,
        title: map['title'] as String,
        route: map['route'] as String,
      );
}

class WalletDetails {
  final String id;
  final String name;
  final String currency;
  final double balance;
  final String description;
  final String icon;
  final List<WalletScreenLink> screens;

  const WalletDetails({
    required this.id,
    required this.name,
    required this.currency,
    required this.balance,
    required this.description,
    required this.icon,
    required this.screens,
  });

  factory WalletDetails.fromMap(Map<String, dynamic> map) {
    return WalletDetails(
      id: map['id'] as String,
      name: map['name'] as String,
      currency: map['currency'] as String,
      balance: (map['balance'] as num).toDouble(),
      description: map['description'] as String,
      icon: map['icon'] as String,
      screens: (map['screens'] as List)
          .map((e) => WalletScreenLink.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList(growable: false),
    );
  }
}
















