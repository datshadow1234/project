// lib/data/news.dart
import 'package:flutter/material.dart';
import '../article1.dart';
import '../article2.dart';
import '../article3.dart';

class NewsArticle {
  final String title;
  final String author;
  final String imageUrl;
  final String content;
  final Widget widget;

  NewsArticle({
    required this.title,
    required this.author,
    required this.imageUrl,
    required this.content,
    required this.widget,
  });
}

final List<NewsArticle> allNewsData = [
  NewsArticle(
    title: 'LỊCH NGHỈ LỄ GIỖ TỔ HÙNG VƯƠNG 30/4 NĂM 2026',
    author: 'Nguyễn Minh Thuận',
    imageUrl:
        'https://www.mykingdom.com.vn/cdn/shop/articles/y-nghia-ngay-30-4_c6334d5b-fbd1-4b48-b8a1-7a338483467c.jpg?v=1762054751',
    content: '''
Theo thông báo chính thức, lịch nghỉ Tết Âm lịch 2026 sẽ kéo dài 9 ngày.

Hiện hành, căn cứ tại Điều 112 Bộ luật Lao động 2019 quy định về nghỉ lễ, tết như sau:

Người lao động được nghỉ làm việc, hưởng nguyên lương trong những ngày lễ, tết sau đây:

- Tết Dương lịch: 01 ngày (ngày 01 tháng 01 dương lịch)
- Tết Âm lịch: 05 ngày
- Ngày Chiến thắng: 01 ngày (ngày 30 tháng 4 dương lịch)
- Ngày Quốc tế lao động: 01 ngày (ngày 01 tháng 5 dương lịch)
- Quốc khánh: 02 ngày
- Ngày Giỗ Tổ Hùng Vương: 01 ngày (ngày 10 tháng 3 âm lịch)

Theo đó, vào ngày Giỗ Tổ Hùng Vương, ngày 30/4 và 1/5 hàng năm người lao động cả nước sẽ được nghỉ hưởng nguyên lương ít nhất 03 ngày.

Căn cứ theo lịch vạn niên 2026, các ngày nghỉ lễ rơi vào giữa tuần và nếu doanh nghiệp áp dụng phương án hoán đổi ngày làm việc hợp lý thì người lao động có thể được nghỉ liên tiếp đến 09 ngày.

Theo Điều 111 Bộ luật Lao động 2019:

- Mỗi tuần người lao động được nghỉ ít nhất 24 giờ liên tục.
- Người sử dụng lao động có quyền sắp xếp ngày nghỉ hằng tuần.
- Nếu ngày nghỉ hằng tuần trùng ngày lễ thì được nghỉ bù vào ngày làm việc kế tiếp.

Do đó năm 2026, nếu kết hợp nghỉ cuối tuần và hoán đổi ngày làm việc, lịch nghỉ lễ có thể kéo dài liên tục tạo điều kiện thuận lợi cho người lao động nghỉ ngơi và du lịch cùng gia đình.
''',
    widget: const Article1(),
  ),
  NewsArticle(
    title: 'Dấu hiệu của bệnh não mô cầu và cách phòng tránh',
    author: 'Bác sĩ Thanh Dat',
    imageUrl:
        'https://benhviendongdo.com.vn/wp-content/uploads/2025/04/490242269_1184548546805945_2802523784872448461_n.jpg',
    content: '''
    Viêm màng não mô cầu là một bệnh truyền nhiễm cấp tính qua đường hô hấp, do vi khuẩn não mô cầu Neisseria meningitidis gây ra. Bệnh xuất hiện tái phát trong năm, tuy nhiên có thể thành dịch vào mùa thu, mùa đông và mùa xuân. Theo số liệu của Viện vệ sinh dịch tễ trung ương, tỷ lệ mắc là: 2.3/100.000 dân.

Não mô cầu được chia thành 4 nhóm chính là A, B, C, và D. Trong đó, não mô cầu nhóm A thường gặp nhất ở nước ta. Ngoài ra người ta còn bổ sung thêm những nhóm huyết thanh gây bệnh của vi khuẩn não mô cầu như: W-135, X, Y và Z. Những vi khuẩn thuộc nhóm huyết thanh này có thể có ít độc lực nhưng vẫn gây bệnh nặng.

Bệnh viêm màng não mô cầu hoàn toàn có thể điều trị được. Nếu phát hiện kịp thời, điều trị tích cực, đúng phác đồ thì tỷ lệ khỏi bệnh đạt 85 - 95%.


Não mô cầu Neisseria meningitidis
Não mô cầu Neisseria meningitidis
2. Triệu chứng khi mắc bệnh viêm màng não mô cầu là gì?
Viêm màng não mô cầu là bệnh truyền nhiễm cấp tính, do đó các triệu chứng của bệnh xuất hiện đột ngột, bao gồm:

Sốt cao đột ngột.
Đau đầu dữ dội.
Buồn nôn, nôn.
Cổ cứng.
Có thể lơ mơ hoặc hôn mê.
Xuất hiện tử ban điển hình: Xảy ra 1-2 ngày sau sốt, lúc đầu dạng chấm sau đó lan nhanh như hình bản đồ hay dạng bọng nước, kích thước 1-2mm đến vài cm. Tử ban có màu đỏ thẫm hoặc tím thẩm, bờ không đều, bề mặt phẳng đôi khi có hoại từ ở trung tâm, thường xuất hiện ở vùng hông và hai chi dưới.

Ở những địa phương có bệnh lưu hành, số người nhiễm não mô cầu mà không có triệu chứng lâm sàng chiếm 5 - 10%, là nguồn lây truyền rất quan trọng trong cộng đồng.
    ''',
    widget: const Article2(),
  ),
  NewsArticle(
    title: 'Giá xăng, dầu ngày 30/3 giảm mạnh sau nhiều ngày tăng',
    author: 'Trần Thanh Trà',
    imageUrl:
        'https://bcp.cdnchinhphu.vn/334894974524682240/2026/3/11/16574994398615-17297566862431181188166-1753342646311352406457-1773241507037642808607.jpg',
    content: '''
    Giá xăng dầu thế giới hôm nay

Giá xăng dầu thế giới tiếp tục tăng. Vào 9h37 (giờ Việt Nam) giá dầu WTI ở mức 102,25 USD/thùng, tăng 2,61 USD/thùng, tương ứng tăng 2,62%. Dầu WTI đóng cửa phiên giao dịch trước đó với mức giá 99,64 USD/thùng; và mở cửa phiên hôm nay với giá 102,60 USD/thùng.

Dầu Brent ở mức 108,57 USD/thùng, tăng 3,25 USD/thùng, tương ứng tăng 3,09%. Dầu Brent đóng cửa phiên giao dịch trước đó với mức giá 105,32 USD/thùng; và mở cửa phiên hôm nay với giá 107,53 USD/thùng.

Giá xăng dầu trong nước hôm nay

Ngày 30.3, giá xăng dầu bán lẻ theo bảng giá công bố của Petrolimex tại vùng 1 và vùng 2 như sau:

Giá xăng dầu trong nước ngày 30.3 theo bảng giá công bố của Petrolimex.
Giá xăng dầu trong nước ngày 30.3 theo bảng giá công bố của Petrolimex.
Chiết khấu xăng dầu hôm nay

- Công ty TNHH Thương mại Tổng hợp Hoàng Trọng:

+ Kho Petec, Đình Vũ: Dầu Diesel 0,05S: 0 đồng/lít; Xăng RON 95 - III: 200 đồng/lít.

+ Kho Bắc Ninh: Dầu Diesel 0,05S: 150 đồng/lít; Xăng RON 95 - III: 50 đồng/lít.

+ Kho Nghi Sơn: Dầu Diesel 0,05S: 50 đồng/lít; Xăng RON 95 - III: 200 đồng/lít.

- CTCP Xăng dầu Tự Lực 1:

+ Dầu Diesel 0,05S - II: 50 đồng/lít;

+ Dầu Diesel 0,001S-V: 50 đồng/lít;

+ Xăng RON 95 - III: 300 đồng/lít;

+ Xăng E5: 300 đồng/lít.

- Công ty TNHH MTV Kinh doanh Thương mại Xăng dầu MIPEC - MIPEC Petro (áp dụng đối với khu vực miền Bắc):

+ Xăng RON 95 - III: 300 đồng/lít.

+ Dầu Diesel 0,05S-II: 200 đồng/lít.

+ Dầu Diesel 0,05S: 100 đồng/lít.
    ''',
    widget: const Article3(),
  ),
];
