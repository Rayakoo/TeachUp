import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hackjam_raion/features/presentation/provider/group_provider.dart';
import 'package:hackjam_raion/features/presentation/style/color.dart';
import 'package:go_router/go_router.dart';

class KomunitasScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<GroupProvider>(context);
    final userId = provider.userId;

    // Ambil group_id yang sudah join
    final joinedGroupIds =
        provider.userGroups.map((g) => g['group_id']).toSet();

    // Filter rekomendasi: hanya grup yang belum join dan tidak duplikat
    final uniqueRecommendations = <String, Map<String, dynamic>>{};
    for (final rec in provider.recommendations) {
      final groupId = rec['group_id'];
      if (!joinedGroupIds.contains(groupId) &&
          !uniqueRecommendations.containsKey(groupId)) {
        uniqueRecommendations[groupId] = rec;
      }
    }
    final filteredRecommendations = uniqueRecommendations.values.toList();

    return Scaffold(
      backgroundColor: AppColors.blu50,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.blu500,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Text(
                  'Komunitas',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: provider.userGroups.map((g) {
                    final namaGrup = g['groups']['nama_grup'] ?? '-';
                    final groupId = g['group_id'];
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      color: AppColors.blu100,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppColors.blu200,
                          radius: 22,
                        ),
                        title: Text(
                          namaGrup,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Text('...'),
                        trailing: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.blu400,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {
                            context.push('/group-chat/$groupId');
                          },
                          child: Text('Chat'),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Rekomendasi untuk Anda',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: AppColors.blu700,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: filteredRecommendations.map((rec) {
                    final namaGrup = rec['nama_grup'] ?? '-';
                    final groupId = rec['group_id'];
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      color: AppColors.blu100,
                      margin: EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppColors.blu200,
                          radius: 22,
                        ),
                        title: Text(
                          namaGrup,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        trailing: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.warning400,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {
                            Future.microtask(() async {
                              await provider.joinGroup(groupId);
                            });
                          },
                          child: Text('Gabung'),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

