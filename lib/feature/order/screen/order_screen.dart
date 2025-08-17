import 'package:dash_bord/domain/model/order/get_order_model.dart';
import 'package:dash_bord/domain/model/order/show_order_model.dart';
import 'package:dash_bord/feature/app_drawer.dart';
import 'package:dash_bord/feature/order/bloc/order_bloc.dart';
import 'package:dash_bord/feature/order/bloc/order_state.dart';
import 'package:dash_bord/feature/order/bloc/order_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});
  @override
  _OrdersPageState createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  List<GetOrderModel> _allOrders = [];
  List<GetOrderModel> _filteredOrders = [];

  void _filterOrders(String query) {
    final lowerCaseQuery = query.toLowerCase();
    setState(() {
      _filteredOrders = _allOrders.where((order) {
        return order.id.toString().contains(lowerCaseQuery) ||
            order.meal_name.toLowerCase().contains(lowerCaseQuery) ||
            order.notes.toLowerCase().contains(lowerCaseQuery) ||
            order.status.toLowerCase().contains(lowerCaseQuery) ||
            order.phone_number.contains(lowerCaseQuery) ||
            order.created_from.toLowerCase().contains(lowerCaseQuery);
      }).toList();
    });
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return Colors.green;
      case 'canceled':
        return Colors.red;
      case 'done':
        return Colors.blue;
      default:
        return Colors.orange;
    }
  }

  void _showOrderDetailsDialog(ShowOrderModel order) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text("تفاصيل الطلب #${order.id}"),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailRow(
                  Icons.person, Colors.blue, "الزبون", order.user.name),
              _buildDetailRow(
                  Icons.phone, Colors.green, "الهاتف", order.phone_number),
              _buildDetailRow(Icons.restaurant, Colors.redAccent, "المطبخ",
                  order.kitchen.name),
              _buildDetailRow(
                  Icons.fastfood, Colors.orange, "الوجبة", order.meal.name),
              _buildDetailRow(Icons.production_quantity_limits, Colors.purple,
                  "الكمية", order.count.toString()),
              _buildDetailRow(
                  Icons.notes, Colors.grey, "الملاحظات", order.notes),
              _buildDetailRow(Icons.attach_money, Colors.teal, "الإجمالي",
                  "${order.total_price} ر.س"),
              _buildDetailRow(Icons.info_outline, _getStatusColor(order.status),
                  "الحالة", order.status),
              _buildDetailRow(Icons.calendar_today, Colors.cyan, "تاريخ الطلب",
                  order.created_from),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text("إغلاق"),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(
      IconData icon, Color color, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Text("$title: ", style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value.isNotEmpty ? value : 'لا يوجد')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const AppDrawer(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "إدارة الطلبات",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    decoration: InputDecoration(
                      labelText: "بحث عن طلب",
                      labelStyle: const TextStyle(color: Colors.grey),
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(13),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(13),
                        borderSide:
                            const BorderSide(color: Colors.blue, width: 2),
                      ),
                    ),
                    onChanged: (value) {
                      _filterOrders(value);
                    },
                  ),
                  const SizedBox(height: 20),
                  BlocConsumer<OrderBloc, OrderState>(
                    listener: (context, state) {
                      if (state is GetOrderSuccessState) {
                        setState(() {
                          _allOrders = state.order;
                          _filteredOrders = state.order;
                        });
                      } else if (state is ShowOrderSuccessState) {
                        if (state.order.isNotEmpty) {
                          _showOrderDetailsDialog(state.order.first);
                        }
                      } else if (state is ShowOrderFieldState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('فشل في عرض تفاصيل الطلب'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      if ((state is GetOrderLoadingState &&
                              _allOrders.isEmpty) ||
                          state is ShowOrderLoadingState) {
                        return const Center(
                            child: CircularProgressIndicator(
                          color: Colors.blue,
                        ));
                      }
                      if (_filteredOrders.isEmpty) {
                        return const Center(
                          child: Text('لا يوجد طلبات أو نتائج بحث.',
                              style: TextStyle(fontSize: 16)),
                        );
                      }
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columns: const [
                            DataColumn(label: Text("رقم الطلب")),
                            DataColumn(label: Text("اسم الوجبة")),
                            DataColumn(label: Text(" الملاحظات")),
                            DataColumn(label: Text("الكمية")),
                            DataColumn(label: Text("رقم الهاتف")),
                            DataColumn(label: Text(" تاريخ الطلب")),
                            DataColumn(label: Text("السعر الكلي")),
                            DataColumn(label: Text("الحالة")),
                            DataColumn(label: Text("الإجراءات")),
                          ],
                          rows: _filteredOrders.map((order) {
                            return DataRow(
                              cells: [
                                DataCell(Text(order.id.toString())),
                                DataCell(Text(order.meal_name)),
                                DataCell(Text(order.notes.toString())),
                                DataCell(Text(order.count.toString())),
                                DataCell(Text(order.phone_number)),
                                DataCell(Text(order.created_from.toString())),
                                DataCell(Text("${order.total_price} ل.س")),
                                DataCell(Text(
                                  order.status,
                                  style: TextStyle(
                                    color: _getStatusColor(order.status),
                                    fontWeight: FontWeight.bold,
                                  ),
                                )),
                                DataCell(
                                  IconButton(
                                    tooltip: "عرض التفاصيل",
                                    icon: const Icon(Icons.visibility,
                                        color: Colors.blue),
                                    onPressed: () {
                                      context
                                          .read<OrderBloc>()
                                          .add(ShowOrderEvent(id: order.id));
                                    },
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
