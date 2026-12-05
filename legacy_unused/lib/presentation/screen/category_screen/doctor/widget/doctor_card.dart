import 'package:flutter/material.dart';
import '../../../../../core/responsive_layout/dimensions/dimensions.dart';
import '../../../../../utils/app_colors/app_colors.dart';
import '../../../../../utils/app_text_style/app_text_style.dart';

class DoctorsCard extends StatelessWidget {  // ✅ StatelessWidget
  final String name;
  final String type;
  final String address;
  final String imagePath;
  final List<String> services;
  final Map<String, String> availability;
  final bool isFavorite;           // ✅ from controller
  final VoidCallback? onFavoriteTap;
  final VoidCallback? onViewDetails;

  const DoctorsCard({
    super.key,
    required this.name,
    required this.type,
    required this.address,
    required this.imagePath,
    required this.services,
    required this.availability,
    required this.isFavorite,      // ✅ required
    this.onFavoriteTap,
    this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: AppColors.whiteColor,
          border: Border.all(color: AppColors.primaryColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ---------- TOP INFO ----------
            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// IMAGE
                  ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: imagePath.startsWith('http')
                        ? Image.network(
                      imagePath,
                      width: 116,
                      height: 98,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 116,
                          height: 98,
                          color: AppColors.greyColor,
                          child: const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 40,
                          ),
                        );
                      },
                    )
                        : Image.asset(
                      imagePath,
                      width: 116,
                      height: 98,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 10),

                  /// TEXT COLUMN + ICON
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  style: AppTextStyles.body.copyWith(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(type, style: AppTextStyles.body),
                                const SizedBox(height: 4),
                                Text(address, style: AppTextStyles.hint),
                              ],
                            ),
                          ),
                        ),

                        /// ✅ FAVORITE ICON — driven by controller
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          onPressed: onFavoriteTap != null ? () => onFavoriteTap!() : null,
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// ---------- SERVICES ----------
            if (services.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  "Services",
                  style: AppTextStyles.title.copyWith(fontWeight: FontWeight.normal),
                ),
              ),
            const SizedBox(height: 6),
            if (services.isNotEmpty)
              SizedBox(
                height: 30,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  itemCount: services.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(right: 5),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.greyColor.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Center(
                        child: Text(
                          services[index],
                          style: AppTextStyles.body.copyWith(fontSize: 12),
                        ),
                      ),
                    );
                  },
                ),
              ),
            const SizedBox(height: 12),

            /// ---------- AVAILABILITY ----------
            if (availability.isNotEmpty)
              Container(
                color: AppColors.primaryColor.withOpacity(0.1),
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        children: const [
                          Icon(Icons.calendar_month, size: 18, color: AppColors.primaryColor),
                          SizedBox(width: 6),
                          Text("Availability", style: AppTextStyles.body),
                        ],
                      ),
                    ),
                    SizedBox(height: Dimensions.h(10)),
                    SizedBox(
                      height: 80,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        itemCount: availability.length,
                        itemBuilder: (context, index) {
                          String day = availability.keys.elementAt(index);
                          String time = availability[day]!;
                          return Container(
                            width: 220,
                            margin: const EdgeInsets.only(right: 5),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  day,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  time,
                                  style: AppTextStyles.body.copyWith(
                                    fontSize: 12,
                                    color: AppColors.whiteColor,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 5),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: onViewDetails ?? () {},
                        child: Text(
                          "View Details",
                          style: AppTextStyles.hint.copyWith(
                            decoration: TextDecoration.underline,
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
    );
  }
}