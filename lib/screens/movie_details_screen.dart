import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_booking_app/blocs/movie_details_bloc/movie_details_bloc.dart';
import 'package:movie_booking_app/blocs/movie_details_bloc/movie_details_event.dart';
import 'package:movie_booking_app/constant/color_constant.dart';
import 'package:movie_booking_app/models/movie_info_model.dart';

class MovieDetailsScreen extends StatefulWidget {
  final MovieInfoModel movieInfoModel;
  const MovieDetailsScreen({super.key, required this.movieInfoModel});

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  final MovieDetailsBloc _bloc = MovieDetailsBloc();

  @override
  void initState() {
    _bloc.add(InitEvent(widget.movieInfoModel));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final deviceHeight = MediaQuery.of(context).size.height;
    final deviceWidht = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (context) => _bloc,
      child: Scaffold(
        backgroundColor: ColorConstant.blackColor,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Image.asset(
                    _bloc.movieInfoModel.imageUrl ?? "",
                    height: deviceHeight * 0.4,
                    width: deviceWidht,
                    fit: BoxFit.cover,
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      margin: EdgeInsets.only(left: 20, top: 20),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: ColorConstant.whiteColor,
                        child: Icon(Icons.arrow_back),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _bloc.movieInfoModel.movieName ?? "",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: ColorConstant.whiteColor,
                      ),
                    ),
                    Text(
                      _bloc.movieInfoModel.movieType ?? "",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: ColorConstant.whiteColor,
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      _bloc.movieInfoModel.movieDescription ?? "",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: ColorConstant.lightGrey,
                      ),
                    ),
                    SizedBox(height: 15),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:
                            _bloc.movieInfoModel.dates!
                                .map(
                                  (dateItem) => InkWell(
                                    onTap: () {
                                      dateItem.isSelected =
                                          !(dateItem.isSelected ?? false);
                                      setState(() {});
                                    },
                                    child: Container(
                                      margin: EdgeInsets.only(right: 10),
                                      padding: EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 30,
                                      ),
                                      decoration: BoxDecoration(
                                        color: ColorConstant.yellowOrange,
                                        borderRadius: BorderRadius.circular(5),
                                        border:
                                            (dateItem.isSelected ?? false)
                                                ? Border.all(
                                                  color:
                                                      ColorConstant.whiteColor,
                                                  width: 5,
                                                )
                                                : null,
                                      ),
                                      child: Text(
                                        dateItem.dateOrTime ?? "",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color: ColorConstant.blackColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                    SizedBox(height: 15),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:
                            _bloc.movieInfoModel.timeSlots!
                                .map(
                                  (dateItem) => InkWell(
                                    onTap: () {
                                      dateItem.isSelected =
                                          !(dateItem.isSelected ?? false);
                                      setState(() {});
                                    },
                                    child: Container(
                                      margin: EdgeInsets.only(right: 10),
                                      padding: EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 30,
                                      ),
                                      decoration: BoxDecoration(
                                        color: ColorConstant.whiteColor,
                                        borderRadius: BorderRadius.circular(5),
                                        border:
                                            (dateItem.isSelected ?? false)
                                                ? Border.all(
                                                  color:
                                                      ColorConstant
                                                          .yellowOrange,
                                                  width: 5,
                                                )
                                                : null,
                                      ),
                                      child: Text(
                                        dateItem.dateOrTime ?? "",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color: ColorConstant.blackColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                    SizedBox(height: 25),
                    Container(
                      margin: EdgeInsets.only(left: deviceWidht * 0.1),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 5,
                              horizontal: 10,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: ColorConstant.whiteColor,
                                width: 4,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                InkWell(
                                  onTap: () {
                                    if ((_bloc.movieInfoModel.numberOfTicket ??
                                            0) >
                                        1) {
                                      _bloc.movieInfoModel.numberOfTicket =
                                          (_bloc
                                                  .movieInfoModel
                                                  .numberOfTicket ??
                                              0) -
                                          1;
                                    }
                                    setState(() {});
                                  },
                                  child: Icon(
                                    Icons.remove,
                                    color: ColorConstant.whiteColor,
                                    size: 40,
                                  ),
                                ),
                                SizedBox(width: 5),
                                Text(
                                  "${_bloc.movieInfoModel.numberOfTicket}",
                                  style: TextStyle(
                                    color: ColorConstant.whiteColor,
                                    fontSize: 18,
                                  ),
                                ),
                                SizedBox(width: 5),
                                InkWell(
                                  onTap: () {
                                    _bloc.movieInfoModel.numberOfTicket =
                                        (_bloc.movieInfoModel.numberOfTicket ??
                                            0) +
                                        1;

                                    setState(() {});
                                  },
                                  child: Icon(
                                    Icons.add,
                                    color: ColorConstant.whiteColor,
                                    size: 40,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 20),
                          Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 30,
                            ),
                            decoration: BoxDecoration(
                              color: ColorConstant.yellowOrange,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  "${_bloc.movieInfoModel.moviePrice! * _bloc.movieInfoModel.numberOfTicket!}",
                                  style: TextStyle(
                                    color: ColorConstant.blackColor,
                                    fontSize: 26,
                                  ),
                                ),
                                Icon(
                                  Icons.currency_rupee,
                                  color: ColorConstant.blackColor,
                                  size: 30,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    InkWell(
                      onTap: () {
                        _bloc.add(
                          MakePaymentEvent(
                            amount:
                                _bloc.movieInfoModel.moviePrice! *
                                _bloc.movieInfoModel.numberOfTicket!,
                            currency: "INR",
                          ),
                        );
                      },
                      child: Container(
                        margin: EdgeInsets.only(left: deviceWidht * 0.23),
                        padding: EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 30,
                        ),
                        decoration: BoxDecoration(
                          color: ColorConstant.yellowOrange,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          "Book now",
                          style: TextStyle(
                            color: ColorConstant.blackColor,
                            fontSize: 26,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
