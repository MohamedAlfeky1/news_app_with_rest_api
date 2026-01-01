import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_app/model/article_model.dart';

import '../../core/app_color.dart';

class NewsDetails extends StatelessWidget {
  const NewsDetails({super.key, required this.model});

  final ArticleModel model;

  @override
  Widget build(BuildContext context) {

    final formattedDate = model.publishedAt != null
        ? DateFormat('yyyy-MM-dd').format(DateTime.parse(model.publishedAt!))
        : 'N/A';

    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: AppColor.background,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          "News Details",
          style: TextStyle(fontSize: 19, color: Colors.black),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.bookmark_border_outlined),
            color: Colors.black,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 60),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 5),
                if (model.urlTOImage != null)
                  Image.network(model.urlTOImage!)
                else
                  Container(
                    height: 200,
                    color: Colors.grey[200],
                    child: Center(child: Icon(Icons.image_not_supported)),
                  ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      model.author ?? "Unknown Author",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Spacer(),
                    Row(
                      children: [
                        Icon(Icons.favorite_border, size: 18),
                        SizedBox(width: 5),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 18),
                Text(
                  "Updated: $formattedDate",
                  style: TextStyle(color: AppColor.greyTextColor, fontSize: 14),
                ),
                SizedBox(height: 18),
                Text(
                  model.title ?? "No Title",
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
                ),
                SizedBox(height: 20),
                Text(
                  model.description ?? "No Description",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                SizedBox(height: 20),
                Text(
                  model.content ?? "No Content",
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
