import 'dart:convert';

class Category {
  String? slug;
  String? name;
  String? url;

  Category({this.slug, this.name, this.url});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      slug: json['slug'] ?? '',
      name: json['name'] ?? '',
      url: json['url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {'slug': slug, 'name': name, 'url': url};

  @override
  String toString() =>'Category${jsonEncode(toJson())}';
}
