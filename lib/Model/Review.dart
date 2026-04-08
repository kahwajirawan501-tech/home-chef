

class Reviews {
  String? comment;

  Reviews({this.comment});

  Reviews.fromJson(Map<String, dynamic> json) {
    comment = json['comment']; // التأكد من أن الـ 'comment' يتم جلبه بشكل صحيح
    print("Loaded comment: $comment");  // طباعة الـ comment للتحقق
  }
}
