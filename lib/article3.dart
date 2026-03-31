import 'package:flutter/material.dart';

class Article3 extends StatelessWidget {
  const Article3({super.key});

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
              image: NetworkImage('https://bcp.cdnchinhphu.vn/334894974524682240/2026/3/11/16574994398615-17297566862431181188166-1753342646311352406457-1773241507037642808607.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 10, left: 5, right: 15),
          child: Text(
            'Giá xăng, dầu ngày 30/3 giảm mạnh sau nhiều ngày tăng',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}