import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/game_provider.dart';
import '../theme/app_theme.dart';class EmptyState extends StatelessWidget {
  const EmptyState({super.key});@override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding:const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.surface,borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.surfaceAlt),
      ),child: Column(
        children: [Container(
            padding:const EdgeInsets.all(18),
            decoration: const BoxDecoration(color: AppColors.surfaceAlt,shape: BoxShape.circle,),
            child: const Icon(Icons.sports_esports_outlined,
              size: 34,color: AppColors.primarySoft,),
          ),
          const SizedBox(height: 16),
          const Text('Game tidak ditemukan',style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),),
          const SizedBox(height:6),
          const Text(
            'Coba kata kunci lain atau reset filter.',textAlign: TextAlign.center,
            style: TextStyle(fontSize:12.5, color: AppColors.textSecondary),),
          const SizedBox(height: 16),
          TextButton(onPressed: () => context.read<GameProvider>().resetFilters(),style: TextButton.styleFrom(foregroundColor: AppColors.primarySoft,
            ),
            child:const Text(
              'Reset Filter',style: TextStyle(fontWeight:FontWeight.w700),
            ),),
        ],
      ),
    );
  }
}