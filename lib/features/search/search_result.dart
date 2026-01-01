import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/widegt/news_result.dart';

import '../../core/app_color.dart';
import '../../widegt/news_post.dart';
import '../../widegt/news_tab_bar.dart';
import '../home/home_cubit.dart';

class SearchResult extends StatelessWidget {
  const SearchResult({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> newsResults = [
      {
        "img": "assets/images/post-1.png",
        "title": "Chhattisgarh Polls: Ex Cong MLA Blames ",
        "description":
        "Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power",
        "publisher": "Rana Mohy",
        "date": "May 3, 2023"
      },
      {
        "img": "assets/images/post-2.png",
        "title": "Chhattisgarh Polls: Ex Cong MLA Blames ",
        "description":
        "Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power",
        "publisher": "Rana Mohy",
        "date": "June 10, 2023"
      },
      {
        "img": "assets/images/post-1.png",
        "title": "Rana Mahdy",
        "description":
        "Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power",
        "publisher": "Rana Mohy",
        "date": "May 3, 2023"
      },
    ];

    return BlocProvider(
      create: (context) => HomeCubit()..getHedlineData(),

      child: Scaffold(



        backgroundColor: AppColor.background,
        appBar: AppBar(
          backgroundColor: AppColor.background,
          elevation: 0,
          centerTitle: true,
          leading: Icon(Icons.arrow_back_ios_new, color: Colors.black),
          title: Text("Search Results"
            , style: TextStyle(
                fontSize: 19
            ),),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  itemCount: newsResults.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 15.0),
                      child: NewsResult(
                        img: newsResults[index]["img"],
                        title: newsResults[index]["title"],
                        date: newsResults[index]["date"],
                        publisher: newsResults[index]["publisher"],

                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}