class Review {
  final int id;
  final String body;
  final String fullName;
  final String avatarUrl;

  Review({
    required this.id,
    required this.body,
    required this.fullName,
    required this.avatarUrl,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    final user = json['user'] ?? {};
    final fullName = user['fullName'] ?? "Anonymous";
    return Review(
      id: json['id'] ?? 0,
      body: json['body'] ?? "",
      fullName: fullName,
      avatarUrl: "https://ui-avatars.com/api/?name=${fullName.replaceAll(' ', '+')}&background=random",
    );
  }
}
