class MovieInfoModel {
  String? movieName;
  String? movieType;
  String? movieDescription;
  String? imageUrl;
  List<MovieDateOrTimeModel>? dates;
  List<MovieDateOrTimeModel>? timeSlots;
  int? moviePrice;
  int? numberOfTicket;
  MovieInfoModel({
    this.dates,
    this.imageUrl,
    this.movieDescription,
    this.movieName,
    this.moviePrice,
    this.numberOfTicket,
    this.timeSlots,
    this.movieType,
  });
}

class MovieDateOrTimeModel {
  String? dateOrTime;
  bool? isSelected;
  MovieDateOrTimeModel({this.dateOrTime, this.isSelected});
}
