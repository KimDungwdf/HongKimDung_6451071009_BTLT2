// Tạo danh sách 8 đường link ảnh ngẫu nhiên
final List<String> galleryImages = List.generate(
  8,
  (index) => 'https://picsum.photos/id/${index + 10}/500/500', 
);