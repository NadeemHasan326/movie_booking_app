import 'dart:developer';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_booking_app/blocs/home_bloc/home_bloc.dart';
import 'package:movie_booking_app/blocs/home_bloc/home_event.dart';
import 'package:movie_booking_app/constant/color_constant.dart';
import 'package:movie_booking_app/screens/movie_details_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeBloc _bloc = HomeBloc();
  int dotIndicatorIndex = 0;

  @override
  void initState() {
    _bloc.add(InitEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final deviceHeight = MediaQuery.of(context).size.height;
    final deviceWidht = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: ColorConstant.blackColor,
      body: BlocProvider(
        create: (context) => _bloc,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: kToolbarHeight + 20),
                _buildGreestingsAndProfileIcon(),
                SizedBox(height: 8),
                Text(
                  "Welcome to",
                  style: TextStyle(
                    fontSize: 18,
                    color: ColorConstant.whiteColor,
                  ),
                ),
                _buildBoldHeading(),
                SizedBox(height: 15),
                _buidCrouselForImage(deviceWidht),
                Padding(
                  padding: EdgeInsets.only(left: deviceWidht * 0.3),
                  child: AnimatedSmoothIndicator(
                    duration: Duration(milliseconds: 500),
                    activeIndex: dotIndicatorIndex,
                    count: _bloc.crouselMovieList.length,
                    effect: SwapEffect(
                      activeDotColor: ColorConstant.bruntOrange,
                      dotColor: ColorConstant.whiteColor,
                      dotHeight: 15,
                      dotWidth: 15,
                      spacing: 10,
                    ),
                  ),
                ),
                SizedBox(height: 25),
                Text(
                  "Top trending movies",
                  style: TextStyle(
                    fontSize: 28,
                    color: ColorConstant.whiteColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 15),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children:
                        _bloc.topTrendingMovies
                            .map(
                              (item) => InkWell(
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder:
                                          (context) => MovieDetailsScreen(
                                            movieInfoModel: item,
                                          ),
                                    ),
                                  );
                                },
                                child: Container(
                                  margin: EdgeInsets.only(right: 15),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: ColorConstant.whiteColor,
                                      width: 3,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: 15,
                                    horizontal: 20,
                                  ),
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        item.imageUrl!,
                                        height: 160,
                                        width: deviceWidht * 0.6,
                                        fit: BoxFit.cover,
                                      ),
                                      SizedBox(height: 10),
                                      SizedBox(
                                        width: deviceWidht * 0.58,
                                        child: Column(
                                          children: [
                                            Text(
                                              item.movieName ?? "",
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 20,
                                                color: ColorConstant.whiteColor,
                                              ),
                                            ),
                                            Text(
                                              item.movieDescription ?? "",
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: ColorConstant.whiteColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                  ),
                ),
                SizedBox(height: 90),
              ],
            ),
          ),
        ),
      ),
    );
  }

  CarouselSlider _buidCrouselForImage(double deviceWidht) {
    return CarouselSlider(
      items:
          _bloc.crouselMovieList
              .map(
                (item) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          item.imageUrl!,
                          height: 220,
                          width: deviceWidht,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        item.movieName ?? '',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: ColorConstant.whiteColor,
                        ),
                      ),
                      Text(
                        item.movieDescription ?? '',
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: ColorConstant.whiteColor,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
      options: CarouselOptions(
        height: 330,
        autoPlay: true,
        onPageChanged: (index, _) {
          dotIndicatorIndex = index;
          setState(() {});
        },
      ),
    );
  }

  Row _buildBoldHeading() {
    return Row(
      children: [
        Text(
          "Filmy",
          style: TextStyle(
            fontSize: 30,
            color: ColorConstant.whiteColor,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          "Fun",
          style: TextStyle(
            fontSize: 30,
            color: ColorConstant.bruntOrange,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildGreestingsAndProfileIcon() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Hello, Nadeem",
          style: TextStyle(
            fontSize: 27,
            color: ColorConstant.whiteColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        CircleAvatar(
          backgroundColor: ColorConstant.whiteColor,
          child: Icon(Icons.person_2_rounded),
        ),
      ],
    );
  }
}
