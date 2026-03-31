import 'package:flutter/material.dart';

class Article1 extends StatelessWidget {
  const Article1({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 200,
          width: double.infinity,
          margin: const EdgeInsets.only(right: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: const DecorationImage(
              image: NetworkImage('https://www.mykingdom.com.vn/cdn/shop/articles/y-nghia-ngay-30-4_c6334d5b-fbd1-4b48-b8a1-7a338483467c.jpg?v=1762054751'),
              fit: BoxFit.cover,
            ),
          ),
        ),

        const Padding(
          padding: EdgeInsets.only(top: 10, left: 5, right: 15),
          child: Text(
            'LỊCH NGHỈ LỄ GIỖ TỔ HÙNG VƯƠNG 30/4 NĂM 2026',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}