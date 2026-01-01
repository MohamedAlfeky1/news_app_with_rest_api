import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/app_color.dart';

class NewsResult extends StatelessWidget {
  const NewsResult({
    super.key,
    required this.img,
    required this.title,
    required this.date,
    required this.publisher,
  });

  final String img;
  final String title;
  final String publisher;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(publisher,style: TextStyle(
                        color: AppColor.greyTextColor700,
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),),

                      Text(
                        " - $date",
                        style: TextStyle(
                          color: AppColor.greyTextColor700,
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(width: 15),
        Image.asset(img, width: 150, height: 100, fit: BoxFit.cover),
      ],
    );
  }
}
