import 'package:flutter/material.dart';
import '../../data/badge_data.dart' as badge_lib;
import '../../utils/constants.dart';

class BadgePage extends StatefulWidget {
  const BadgePage({super.key});

  @override
  State<BadgePage> createState() => _BadgePageState();
}

class _BadgePageState extends State<BadgePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  final List<badge_lib.Badge> _primaryBadges = badge_lib.primaryBadges;
  final List<badge_lib.Badge> _intermediateBadges = badge_lib.intermediateBadges;
  final List<badge_lib.Badge> _advancedBadges = badge_lib.advancedBadges;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.rewardPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '🏅 我的徽章',
          style: TextStyle(
            color: AppColors.rewardPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.rewardPrimary,
          labelColor: AppColors.rewardPrimary,
          unselectedLabelColor: AppColors.textSecondary,
          tabs: const [
            Tab(text: '初级'),
            Tab(text: '中级'),
            Tab(text: '高级'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildBadgeGrid(_primaryBadges, badge_lib.BadgeLevel.primary),
          _buildBadgeGrid(_intermediateBadges, badge_lib.BadgeLevel.intermediate),
          _buildBadgeGrid(_advancedBadges, badge_lib.BadgeLevel.advanced),
        ],
      ),
    );
  }

  Widget _buildBadgeGrid(List<badge_lib.Badge> badges, badge_lib.BadgeLevel level) {
    final colors = {
      badge_lib.BadgeLevel.primary: AppColors.mathPrimary,
      badge_lib.BadgeLevel.intermediate: AppColors.englishPrimary,
      badge_lib.BadgeLevel.advanced: AppColors.rewardPrimary,
    };
    final color = colors[level]!;
    
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: badges.length,
      itemBuilder: (context, index) {
        final badge = badges[index];
        return _buildBadgeCard(badge, color);
      },
    );
  }

  Widget _buildBadgeCard(badge_lib.Badge badge, Color color) {
    final isUnlocked = badge.isUnlocked;
    
    return GestureDetector(
      onTap: () => _showBadgeDetail(badge, color),
      child: Container(
        decoration: BoxDecoration(
          color: isUnlocked ? color.withOpacity(0.1) : Colors.grey.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isUnlocked ? color.withOpacity(0.3) : Colors.grey.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: isUnlocked ? color.withOpacity(0.2) : Colors.grey.withOpacity(0.2),
                shape: BoxShape.circle,
                border: Border.all(
                  color: isUnlocked ? color : Colors.grey,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  isUnlocked ? badge.emoji : '🔒',
                  style: TextStyle(
                    fontSize: 32,
                    color: isUnlocked ? null : Colors.grey,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                badge.name,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isUnlocked ? color : Colors.grey,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBadgeDetail(badge_lib.Badge badge, Color color) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: color.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            // 徽章展示
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: badge.isUnlocked ? color.withOpacity(0.15) : Colors.grey.withOpacity(0.15),
                shape: BoxShape.circle,
                border: Border.all(color: badge.isUnlocked ? color : Colors.grey, width: 3),
              ),
              child: Center(
                child: Text(
                  badge.isUnlocked ? badge.emoji : '🔒',
                  style: const TextStyle(fontSize: 64),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // 徽章名称
            Text(
              badge.name,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: badge.isUnlocked ? color : Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            // 等级标签
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                badge_lib.getBadgeLevelName(badge.level),
                style: TextStyle(
                  fontSize: 14,
                  color: color,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // 描述
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.05),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    badge.description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: color.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('⭐', style: TextStyle(fontSize: 16)),
                      const SizedBox(width: 4),
                      Text(
                        '+${badge.points}积分',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // 状态
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: badge.isUnlocked ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    badge.isUnlocked ? Icons.check_circle : Icons.lock,
                    color: badge.isUnlocked ? Colors.green : Colors.orange,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    badge.isUnlocked ? '已获得' : '未获得',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: badge.isUnlocked ? Colors.green : Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
