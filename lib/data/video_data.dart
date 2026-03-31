class VideoModel {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String description;

  VideoModel({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    this.description = "",
  });
}
List<VideoModel> allVideoData = [
  VideoModel(
    id: 'voypO0L4knM',
    title: 'Nuôi côn trùng cực độc',
    thumbnailUrl: 'https://youtu.be/9q37Ga9ZJ68?si=Tx2fDiX6aZy7MEz_',
    description: 'Nguy hiểm cấm làm theo',
  ),
  VideoModel(
    id: 'F3A66B96Y8M',
    title: 'Học Tiếng Anh Qua Những Đoạn Video Ngắn',
    thumbnailUrl: 'https://youtu.be/n8xX8M0U3aY?si=k0Dak96Vi9KelXI2',
    description: 'Học Tiếng Anh Qua Những Đoạn Video Ngắn',
  ),
  VideoModel(
    id: 'nUf7v68A48U',
    title: 'Doraemon Tập 167 - Cánh cửa thần kỳ',
    thumbnailUrl: 'https://img.youtube.com/vi/nUf7v68A48U/0.jpg',
    description: 'Khám phá những vùng đất mới.',
  ),
];