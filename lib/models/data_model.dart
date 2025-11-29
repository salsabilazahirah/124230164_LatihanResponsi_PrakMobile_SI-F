class SpaceData {
  final int id;
  final String title;
  final String url;
  final String imageUrl;
  final String newsSite; // Tambahan sesuai gambar
  final String summary;
  final String publishedAt;

  SpaceData({
    required this.id,
    required this.title,
    required this.url,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    required this.publishedAt,
  });

  factory SpaceData.fromJson(Map<String, dynamic> json) {
    return SpaceData(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'No Title',
      url: json['url'] ?? '',
      // Sesuai gambar: key di JSON adalah 'image_url'
      imageUrl: json['image_url'] ?? 'https://via.placeholder.com/150', 
      // Sesuai gambar: key di JSON adalah 'news_site'
      newsSite: json['news_site'] ?? 'Unknown Source',
      summary: json['summary'] ?? 'No summary available.',
      // Sesuai gambar: key di JSON adalah 'published_at'
      publishedAt: json['published_at'] ?? '',
    );
  }
}