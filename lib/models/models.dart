import 'package:material_ui/material_ui.dart';

enum ActivityKind { irrigation, fertilization, pestControl }

enum NotificationKind { task, alert, update }

class CropCatalogItem {
  final String name;
  final String category; // Grains, Vegetables, Fruits
  final String subtitle;
  final String? imageAsset;
  final IconData fallbackIcon;
  final Color fallbackBg;
  final Color fallbackColor;

  const CropCatalogItem({
    required this.name,
    required this.category,
    required this.subtitle,
    this.imageAsset,
    required this.fallbackIcon,
    required this.fallbackBg,
    required this.fallbackColor,
  });
}

class FarmPlot {
  final String id;
  final String farmName;
  final String name;
  final String cropName;
  final double area;
  final String areaUnit;
  final String soilType;
  final String irrigationType;
  final String status; // Growing, Planned, Harvested
  final String plantingDate;
  final String harvestDate;
  final String variety;
  final String growthStage;
  final int growthPercent;
  final double estimatedYieldTon;
  final String? imageAsset;

  const FarmPlot({
    required this.id,
    required this.farmName,
    required this.name,
    required this.cropName,
    required this.area,
    required this.areaUnit,
    required this.soilType,
    required this.irrigationType,
    required this.status,
    required this.plantingDate,
    required this.harvestDate,
    required this.variety,
    required this.growthStage,
    required this.growthPercent,
    required this.estimatedYieldTon,
    this.imageAsset,
  });

  FarmPlot copyWith({
    String? cropName,
    String? status,
    String? plantingDate,
    String? harvestDate,
    String? variety,
    String? growthStage,
    int? growthPercent,
    double? estimatedYieldTon,
    String? imageAsset,
  }) {
    return FarmPlot(
      id: id,
      farmName: farmName,
      name: name,
      cropName: cropName ?? this.cropName,
      area: area,
      areaUnit: areaUnit,
      soilType: soilType,
      irrigationType: irrigationType,
      status: status ?? this.status,
      plantingDate: plantingDate ?? this.plantingDate,
      harvestDate: harvestDate ?? this.harvestDate,
      variety: variety ?? this.variety,
      growthStage: growthStage ?? this.growthStage,
      growthPercent: growthPercent ?? this.growthPercent,
      estimatedYieldTon: estimatedYieldTon ?? this.estimatedYieldTon,
      imageAsset: imageAsset ?? this.imageAsset,
    );
  }
}

class FarmActivity {
  final String id;
  final ActivityKind kind;
  final String title;
  final String plotLabel;
  final String dateLabel;
  final String timeLabel;
  final int dayOfMonth;
  final String status; // Due Today, Completed, Upcoming
  final String details;

  const FarmActivity({
    required this.id,
    required this.kind,
    required this.title,
    required this.plotLabel,
    required this.dateLabel,
    required this.timeLabel,
    required this.dayOfMonth,
    required this.status,
    this.details = '',
  });

  FarmActivity copyWith({String? status}) {
    return FarmActivity(
      id: id,
      kind: kind,
      title: title,
      plotLabel: plotLabel,
      dateLabel: dateLabel,
      timeLabel: timeLabel,
      dayOfMonth: dayOfMonth,
      status: status ?? this.status,
      details: details,
    );
  }
}

class IrrigationSchedule {
  final String id;
  final String plotLabel;
  final String dateLabel;
  final String timeLabel;
  final String status;
  final String? imageAsset;

  const IrrigationSchedule({
    required this.id,
    required this.plotLabel,
    required this.dateLabel,
    required this.timeLabel,
    required this.status,
    this.imageAsset,
  });
}

class FinanceTransaction {
  final String id;
  final bool isIncome;
  final String title;
  final String category;
  final String plotLabel;
  final String dateLabel;
  final double amount;
  final String note;

  const FinanceTransaction({
    required this.id,
    required this.isIncome,
    required this.title,
    required this.category,
    required this.plotLabel,
    required this.dateLabel,
    required this.amount,
    this.note = '',
  });
}

class AppNotification {
  final String id;
  final NotificationKind kind;
  final String title;
  final String body;
  final String timeAgo;
  final bool unread;

  const AppNotification({
    required this.id,
    required this.kind,
    required this.title,
    required this.body,
    required this.timeAgo,
    required this.unread,
  });

  AppNotification copyWith({bool? unread}) {
    return AppNotification(
      id: id,
      kind: kind,
      title: title,
      body: body,
      timeAgo: timeAgo,
      unread: unread ?? this.unread,
    );
  }
}

class FarmReport {
  final String id;
  final String title;
  final String period;

  const FarmReport({
    required this.id,
    required this.title,
    required this.period,
  });
}

class UserProfile {
  final String name;
  final String email;
  final String phone;
  final String governorate;
  final String role;
  final String language;
  final String measurementUnit;
  final bool notificationsEnabled;

  const UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.governorate,
    required this.role,
    required this.language,
    required this.measurementUnit,
    required this.notificationsEnabled,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    String? governorate,
    String? role,
    String? language,
    String? measurementUnit,
    bool? notificationsEnabled,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      governorate: governorate ?? this.governorate,
      role: role ?? this.role,
      language: language ?? this.language,
      measurementUnit: measurementUnit ?? this.measurementUnit,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}
