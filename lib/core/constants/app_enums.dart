import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_colors.dart';
import 'app_strings.dart';

enum OrderStatus {
  preparing('preparing'),
  sent('sent'),
  delivered('delivered');

  final String apiValue; // القيمة اللي بيفهمها الخادم
  const OrderStatus(this.apiValue);

  static OrderStatus fromString(String v) => OrderStatus.values.firstWhere(
        (e) => e.apiValue == v,
        orElse: () => OrderStatus.preparing,
      );

  String get label {
    switch (this) {
      case OrderStatus.preparing:
        return AppStrings.preparing.tr;
      case OrderStatus.sent:
        return AppStrings.sent.tr;
      case OrderStatus.delivered:
        return AppStrings.delivered.tr;
    }
  }

  Color get color {
    switch (this) {
      case OrderStatus.preparing:
        return AppColors.sand;
      case OrderStatus.sent:
        return AppColors.cream;
      case OrderStatus.delivered:
        return AppColors.paidBg;
    }
  }
}

enum PaymentStatus {
  unpaid('unpaid'),
  paid('paid');

  final String apiValue;
  const PaymentStatus(this.apiValue);

  static PaymentStatus fromString(String v) => PaymentStatus.values
      .firstWhere((e) => e.apiValue == v, orElse: () => PaymentStatus.unpaid);

  String get label =>
      this == PaymentStatus.paid ? AppStrings.paid.tr : AppStrings.unpaid.tr;

  Color get color =>
      this == PaymentStatus.paid ? AppColors.paidBg : AppColors.unpaidBg;
}

// قيم الباك: customer (مستعير) / owner (صاحب المكتبة)
enum UserRole {
  customer('customer'),
  owner('owner');

  final String apiValue;
  const UserRole(this.apiValue);

  static UserRole fromString(String v) => UserRole.values
      .firstWhere((e) => e.apiValue == v, orElse: () => UserRole.customer);

  String get label => this == UserRole.owner
      ? AppStrings.librarian.tr
      : AppStrings.borrower.tr;
}