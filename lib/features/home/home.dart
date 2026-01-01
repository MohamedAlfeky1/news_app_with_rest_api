import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/NewsDate/news_details.dart';
import 'package:news_app/features/home/home_cubit.dart';

import '../../core/app_color.dart';
import '../../widegt/news_post.dart';
import '../../widegt/news_tab_bar.dart';
import '../search/search.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {"tabName": "All", "isSelected": true},
      {"tabName": "travel", "isSelected": false},
      {"tabName": "Technology", "isSelected": false},
      {"tabName": "Business", "isSelected": false},
      {"tabName": "Entertainment", "isSelected": false},
    ];

    return BlocProvider(
      create: (context) => HomeCubit()..getHedlineData(),
      child: Scaffold(
        backgroundColor: AppColor.background,
        appBar: AppBar(
          backgroundColor: AppColor.background,
          elevation: 0,
          centerTitle: true,
          leading: const Icon(Icons.menu, color: Colors.black),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const Search(),
                  ),
                );
              },
              icon: const Icon(Icons.search),
              color: Colors.black,
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_outlined),
              color: Colors.black,
            ),
          ],
        ),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is HomeFailure) {
              return Center(child: Text(state.msg));
            }

            if (state is HomeSuccess) {
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (state.model.isNotEmpty) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    NewsDetails(model: state.model[0]),
                              ),
                            );
                          }
                        },
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const Text(
                                  "Breaking News",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  "Show More",
                                  style: TextStyle(
                                    color: AppColor.secondaryTextColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            if (state.model.isNotEmpty)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  state.model[0].urlTOImage ??
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT3fGg33KuieCuoDec57yDDJCiFcNmSLMBSwg&s",
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Tab Bar
                      SizedBox(
                        height: 40,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: categories.length,
                          itemBuilder: (context, index) {
                            final category = categories[index];
                            return GestureDetector(
                              onTap: () {
                                String query = category["tabName"];
                                if (query == "All") {
                                  query = "everything";
                                }
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        SearchResultScreen(query: query),
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: NewsTabBar(
                                  tabName: category["tabName"],
                                  isSelected: category["isSelected"],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 25),

                      // News For You
                      Row(
                        children: [
                          const Text(
                            "News For You",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            "Show More",
                            style: TextStyle(
                              color: AppColor.secondaryTextColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                      // News Posts
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        scrollDirection: Axis.vertical,
                        itemCount: state.model.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) =>
                                    NewsDetails(model: state.model[index]),
                              ));
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: NewsPost(
                                img: state.model[index].urlTOImage ?? "",
                                title: state.model[index].title ?? "",
                                date: state.model[index].publishedAt ?? "",
                                content: state.model[index].content ?? "",
                                description:
                                    state.model[index].description ?? "",
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
