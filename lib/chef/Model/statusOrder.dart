class PendingOrdersStatusModel {
  final int pending;
  final int scheduledPending;
  final int waitingChefApproval;
  final int waitingDeposit;
  final int depositUnderReview;

  PendingOrdersStatusModel({
    required this.pending,
    required this.scheduledPending,
    required this.waitingChefApproval,
    required this.waitingDeposit,
    required this.depositUnderReview,
  });

  factory PendingOrdersStatusModel.fromJson(Map<String, dynamic> json) {
    return PendingOrdersStatusModel(
      pending: json['pending'] ?? 0,
      scheduledPending: json['scheduled_pending'] ?? 0,
      waitingChefApproval: json['waiting_chef_approval'] ?? 0,
      waitingDeposit: json['waiting_deposit'] ?? 0,
      depositUnderReview: json['deposit_under_review'] ?? 0,
    );
  }
}
