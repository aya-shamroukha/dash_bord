import 'package:dash_bord/domain/model/order/statistics_model.dart';
import 'package:dash_bord/feature/app_drawer_fixed.dart';
import 'package:dash_bord/feature/order/bloc/main_dash_bloc.dart';
import 'package:dash_bord/feature/order/bloc/main_dash_state.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Dash_main extends StatelessWidget {
  const Dash_main({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const AppDrawer(),
          Expanded(
            child: BlocBuilder<MainDashBloc, MainDashState>(
              builder: (context, state) {
                if (state is MainDashLoading || state is MainDashInitial) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is MainDashError) {
                  return const Center(child: Text('حدث خطأ في تحميل البيانات'));
                }
                if (state is MainDashSuccess) {
                  final stats = state.model;
                  return _buildSuccessBody(stats);
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessBody(StatisticsModel stats) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "لوحة التحكم",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 45,
            runSpacing: 30,
            children: [
              Dashboardcard(
                icon: Icons.group_outlined,
                label: "عدد المستخدمين",
                value: stats.users.toString(),
                color: const Color(0xFF6A4C93),
              ),
              Dashboardcard(
                icon: Icons.soup_kitchen_outlined,
                label: "عدد المطابخ",
                value: stats.kitchens.toString(),
                color: const Color(0xFF1DD1A1),
              ),
              Dashboardcard(
                icon: Icons.person_outline,
                label: "عدد الزبائن",
                value: stats.clients.toString(),
                color: const Color(0xFF5567FF),
              ),
              Dashboardcard(
                icon: Icons.shopping_cart_outlined,
                label: "الطلبات",
                value: stats.orders.toString(),
                color: const Color(0xFFFF6B6B),
              ),
            ],
          ),
          const SizedBox(height: 40),
          // حالة الطلبات
          const Text("حالة الطلبات",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          if (stats.acceptedOrders == 0 && stats.rejectedOrders == 0)
            const Center(child: Text("لا توجد بيانات لعرضها"))
          else
            SizedBox(
              height: 400,
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(
                      value: stats.acceptedOrders.toDouble(),
                      title: 'الطلبات\nالمقبولة',
                      color: Colors.green.shade400,
                      radius: 60,
                      titleStyle:
                          const TextStyle(fontSize: 14, color: Colors.white),
                    ),
                    PieChartSectionData(
                      value: stats.rejectedOrders.toDouble(),
                      title: 'الطلبات\nالمرفوضة',
                      color: Colors.red.shade400,
                      radius: 60,
                      titleStyle:
                          const TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ],
                  sectionsSpace: 3,
                  centerSpaceRadius: 80,
                ),
              ),
            ),
          const SizedBox(height: 40),

          // الوجبات الأكثر طلبًا
          const Text("الوجبات الأكثر طلبًا",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: stats.topMeals.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final meal = stats.topMeals[index];
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // الاسم + عدد الطلبات
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            meal.name,
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          Chip(
                            label: Text("${meal.orderCount} مرة"),
                            backgroundColor: Colors.blue.shade50,
                            labelStyle: TextStyle(color: Colors.blue.shade800),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // المطبخ
                      Text("🏠 المطبخ: ${meal.kitchenName}"),

                      const SizedBox(height: 6),

                      // السعر
                      Text("💰 السعر: ${meal.price} ر.س"),

                      const SizedBox(height: 6),

                      // حالة البيع والتوصيل
                      Row(
                        children: [
                          Icon(
                            meal.isOnSales
                                ? Icons.local_offer
                                : Icons.local_offer_outlined,
                            color: meal.isOnSales ? Colors.green : Colors.grey,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            meal.isOnSales ? "معروض للبيع" : "غير معروض للبيع",
                            style: TextStyle(
                                color: meal.isOnSales
                                    ? Colors.green
                                    : Colors.grey),
                          ),
                          const Spacer(),
                          Icon(
                            meal.canBeDelivered
                                ? Icons.delivery_dining
                                : Icons.cancel,
                            color: meal.canBeDelivered
                                ? Colors.orange
                                : Colors.red,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            meal.canBeDelivered
                                ? "يمكن التوصيل"
                                : "لا يمكن التوصيل",
                            style: TextStyle(
                                color: meal.canBeDelivered
                                    ? Colors.orange
                                    : Colors.red),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// تعريف كلاس Dashboardcard بشكل منفصل خارج الكلاس الرئيسي
class Dashboardcard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const Dashboardcard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
      child: Container(
        width: 200,
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white, size: 30),
            const SizedBox(height: 16),
            Text(
              value,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
