class WalletTab {
  final String id;
  final String name;

  const WalletTab({required this.id, required this.name});

  factory WalletTab.fromMap(Map<String, dynamic> map) {
    return WalletTab(
      id: map['id'] as String,
      name: map['name'] as String,
    );
  }
}















