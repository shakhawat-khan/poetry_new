class AllAuthorModel {
  List<String>? authors;

  AllAuthorModel({this.authors});

  AllAuthorModel.fromJson(Map<String, dynamic> json) {
    authors = json['authors'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['authors'] = authors;
    return data;
  }
}
