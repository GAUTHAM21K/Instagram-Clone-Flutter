import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../constants/app_color.dart';

class ShimmerLoader extends StatelessWidget {
  const ShimmerLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.lightGrey.withOpacity(0.5),
      highlightColor: AppColors.white,
      child: ListView.builder(
        itemCount: 3, // Shows 3 skeleton posts during the 1.5s delay
        itemBuilder: (_, __) => Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Shimmer
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 18,
                ),
                title: Container(height: 10, width: 100, color: Colors.white),
              ),
              // Image Shimmer (Square)
              Container(
                width: double.infinity,
                height: MediaQuery.of(context).size.width,
                color: Colors.white,
              ),
              // Action Bar & Text Shimmer
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(height: 10, width: 150, color: Colors.white),
                    const SizedBox(height: 8),
                    Container(height: 10, width: 250, color: Colors.white),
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
