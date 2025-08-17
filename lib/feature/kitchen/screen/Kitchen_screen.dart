// ignore_for_file: file_names, library_private_types_in_public_api, use_build_context_synchronously

import 'package:dash_bord/domain/model/kitchen/all_kitchen_model.dart';
import 'package:dash_bord/domain/model/kitchen/add_kitchen_model.dart';
import 'package:dash_bord/domain/model/kitchen/update_kitchen_model.dart';
import 'package:dash_bord/domain/model/user/user_model.dart';
import 'package:dash_bord/feature/app_drawer.dart';
import 'package:dash_bord/feature/user/bloc/user_bloc/users_bloc.dart';
import 'package:dash_bord/feature/user/bloc/user_bloc/users_event.dart';
import 'package:dash_bord/feature/user/bloc/user_bloc/users_state.dart';
import 'package:dash_bord/feature/kitchen/bloc/kitchen_bloc.dart';
import 'package:dash_bord/feature/kitchen/bloc/kitchen_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

import '../bloc/kitchen_event.dart';

class KitchenPage extends StatefulWidget {
  const KitchenPage({super.key});

  @override
  _KitchenPageState createState() => _KitchenPageState();
}

class _KitchenPageState extends State<KitchenPage> {
  List<AllKitchenModel> _kitchen = [];
  final Set<int> _expandedDescriptions = {}; // لتتبع الوصف الموسع
  final TextEditingController _searchController = TextEditingController();

  // Controllers for editing
  int? _editingKitchenId;
  final _editNameController = TextEditingController();
  final _editchefController = TextEditingController();
  final _editDescriptionController = TextEditingController();
  final _editPhoneController = TextEditingController();
  final _editSecondPhoneController = TextEditingController();
  final _editOpenAtController = TextEditingController();
  final _editCloseAtController = TextEditingController();
  bool _editCanDeliver = false;

  @override
  void dispose() {
    _searchController.dispose();
    _editNameController.dispose();
    _editDescriptionController.dispose();
    _editPhoneController.dispose();
    _editSecondPhoneController.dispose();
    _editOpenAtController.dispose();
    _editCloseAtController.dispose();
    super.dispose();
  }

  Future<void> _selectTime(
      BuildContext context, TextEditingController controller) async {
    TimeOfDay initialTime = TimeOfDay.now();
    if (controller.text.isNotEmpty) {
      try {
        // Handles "HH:mm" or "HH:mm:ss"
        final parts = controller.text.split(':');
        if (parts.length >= 2) {
          initialTime =
              TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
        }
      } catch (e) {}
    }

    final TimeOfDay? picked =
        await showTimePicker(context: context, initialTime: initialTime);
    if (picked != null) {
      final hour = picked.hour.toString().padLeft(2, '0');
      final minute = picked.minute.toString().padLeft(2, '0');
      setState(() => controller.text = '$hour:$minute');
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "إدارة المطابخ",
                        style: TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      BlocBuilder<UsersBloc, UsersState>(
                        builder: (context, userState) {
                          List<GetAllUsersModel> chefs = [];
                          if (userState is GetAllUserSuccessState) {
                            // Filter the list to include only users with the 'chef' role
                            chefs = userState.getuser
                                .where((user) => user.role_name == 'chef')
                                .toList();
                          }

                          // The button is disabled if the user list is loading or if there are no chefs.
                          final bool isLoadingUsers =
                              userState is GetAllUserLoadingState;
                          final bool canAdd =
                              !isLoadingUsers && chefs.isNotEmpty;

                          return ElevatedButton.icon(
                            onPressed: canAdd
                                ? () {
                                    showDialog(
                                      context: context,
                                      builder: (dialogContext) =>
                                          BlocProvider.value(
                                        value: BlocProvider.of<KitchenBloc>(
                                            context),
                                        child: _AddKitchenDialog(chefs: chefs),
                                      ),
                                    );
                                  }
                                : null, // Disable the button
                            icon: isLoadingUsers
                                ? Container(
                                    width: 24,
                                    height: 24,
                                    padding: const EdgeInsets.all(2.0),
                                    child: const CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 3,
                                    ),
                                  )
                                : const Icon(Icons.add, color: Colors.white),
                            label: const Text("إضافة مطبخ",
                                style: TextStyle(color: Colors.white)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              disabledBackgroundColor: Colors.grey.shade400,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      final usersBloc = context.read<KitchenBloc>();
                      if (value.trim().isEmpty) {
                        usersBloc.add(GetAllKitchenEvent());
                      } else {
                        usersBloc.add(SearchKitchenEvent(name: value));
                      }
                    },
                    decoration: InputDecoration(
                      labelText: "بحث عن مطبخ",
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
                  ),
                  const SizedBox(height: 20),
                  BlocConsumer<KitchenBloc, KitchenState>(
                    listener: (context, state) {
                      if (state is GetAllKitchenSuccessState) {
                        setState(() {
                          _kitchen = state.kitchens;
                        });
                      } else if (state is SearchKitchenSuccessState) {
                        setState(() {
                          _kitchen = state.getKitchen;
                        });
                      } else if (state is ShowKitchenDetailsSuccessState) {
                        if (state.showKitchenDetails.isNotEmpty) {
                          final details = state.showKitchenDetails.first;
                          final kitchenDetails = details.allKitchenModel;
                          final meals = details.meal;

                          final userState = context.read<UsersBloc>().state;
                          String chefName = 'غير معروف';
                          if (userState is GetAllUserSuccessState) {
                            final aChef = userState.getuser.where(
                                (user) => user.id == kitchenDetails.user_id);
                            if (aChef.isNotEmpty) {
                              chefName = aChef.first.name;
                            }
                          }

                          showDialog(
                            context: context,
                            builder: (dialogContext) => AlertDialog(
                              title: const Text(
                                "تفاصيل المطبخ",
                                style: TextStyle(color: Colors.blue),
                              ),
                              content: SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text("📌 الاسم: ${kitchenDetails.name}"),
                                    Text("👨‍🍳 اسم الطباخ: $chefName"),
                                    Text(
                                        "📝 الوصف: ${kitchenDetails.description}"),
                                    Text(
                                        "📞 الهاتف: ${kitchenDetails.phone_number}"),
                                    if (kitchenDetails.second_phone_number !=
                                            null &&
                                        kitchenDetails
                                            .second_phone_number!.isNotEmpty)
                                      Text(
                                          "📱 الهاتف الثاني: ${kitchenDetails.second_phone_number!}"),
                                    Text(
                                        "🚚 خدمة التوصيل: ${kitchenDetails.can_deliver ? 'نعم' : 'لا'}"),
                                    Text(
                                        "🕒 يفتح: ${kitchenDetails.open_at.substring(0, 5)}"),
                                    Text(
                                        "🕒 يغلق: ${kitchenDetails.close_at.substring(0, 5)}"),
                                    const SizedBox(height: 15),
                                    const Text("🍽 قائمة الوجبات:",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.blue)),
                                    if (meals.isEmpty)
                                      const Text("لا يوجد وجبات متاحة حالياً.")
                                    else
                                      ...meals.map((meal) => ListTile(
                                            title: Text(meal.name),
                                            subtitle: Text(meal.ingredients),
                                            trailing: Text("${meal.price} ل.س"),
                                          )),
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
                      } else if (state is ShowKitchenDetailsFieldState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('فشل في عرض تفاصيل المطبخ'),
                              backgroundColor: Colors.red),
                        );
                      } else if (state is UpdateKitchenSuccessState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('تم تحديث المطبخ بنجاح'),
                              backgroundColor: Colors.green),
                        );
                        context.read<KitchenBloc>().add(GetAllKitchenEvent());
                      } else if (state is UpdateKitchenFieldState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('فشل تحديث المطبخ'),
                              backgroundColor: Colors.red),
                        );
                      } else if (state is DeleteKitchenSuccessState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('تم حذف المطبخ بنجاح'),
                              backgroundColor: Colors.green),
                        );
                        context.read<KitchenBloc>().add(GetAllKitchenEvent());
                      } else if (state is AddKitchenSuccessState) {
                        Navigator.of(context).pop(); // Close dialog
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('تم إضافة المطبخ بنجاح'),
                              backgroundColor: Colors.green),
                        );
                        context.read<KitchenBloc>().add(GetAllKitchenEvent());
                      } else if (state is AddKitchenFieldState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text(
                                  'فشل إضافة المطبخ. الرجاء التأكد من البيانات'),
                              backgroundColor: Colors.red),
                        );
                      } else if (state is DeleteKitchenFieldState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('فشل حذف المطبخ'),
                              backgroundColor: Colors.red),
                        );
                      }
                    },
                    builder: (context, state) {
                      final userState = context.watch<UsersBloc>().state;
                      List<GetAllUsersModel> allUsers = [];
                      if (userState is GetAllUserSuccessState) {
                        allUsers = userState.getuser;
                      } else if (userState is GetAllUserLoadingState) {
                        return const Center(
                            child: CircularProgressIndicator(
                          color: Colors.blue,
                        ));
                      }

                      if (state is GetAllKitchenLoadingState ||
                          state is DeleteKitchenLoadingState ||
                          state is SearchKitchenLoadingState ||
                          state is UpdateKitchenLoadingState ||
                          state is ShowKitchenDetailsLoadingState) {
                        return const Center(
                            child: CircularProgressIndicator(
                          color: Colors.blue,
                        ));
                      }

                      if (_kitchen.isEmpty) {
                        return const Center(
                          child: Text('لا يوجد مطاعم   .',
                              style: TextStyle(fontSize: 16)),
                        );
                      }
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          dataRowMinHeight: 48.0,
                          dataRowMaxHeight:
                              double.infinity, // السماح للصفوف بالتمدد
                          columns: const [
                            DataColumn(label: Text("الاسم")),
                            DataColumn(label: Text("اسم الطباخ")),
                            DataColumn(label: Text("الوصف")),
                            DataColumn(label: Text("رقم الهاتف")),
                            DataColumn(label: Text(" رقم الهاتف الثاني")),
                            DataColumn(label: Text("خدمة التوصيل")),
                            DataColumn(label: Text("يفتح")),
                            DataColumn(label: Text("يغلق")),
                            DataColumn(label: Text("الإجراءات")),
                          ],
                          rows: _kitchen.map((kitchen) {
                            final isExpanded =
                                _expandedDescriptions.contains(kitchen.id);
                            final isEditing = _editingKitchenId == kitchen.id;

                            String chefName = 'غير معروف';
                            if (allUsers.isNotEmpty) {
                              // I'm assuming `kitchen.user_id` exists on your `AllKitchenModel`
                              final aChef = allUsers
                                  .where((user) => user.id == kitchen.user_id);
                              if (aChef.isNotEmpty) {
                                chefName = aChef.first.name;
                              }
                            }

                            return DataRow(
                              cells: isEditing
                                  ? [
                                      // Name
                                      DataCell(TextFormField(
                                          controller: _editNameController)),
                                      DataCell(TextFormField(
                                          controller: _editchefController)),
                                      // Description
                                      DataCell(TextFormField(
                                          controller:
                                              _editDescriptionController)),
                                      // Phone
                                      DataCell(TextFormField(
                                          controller: _editPhoneController)),
                                      // Second Phone
                                      DataCell(TextFormField(
                                          controller:
                                              _editSecondPhoneController)),
                                      // Can Deliver
                                      DataCell(Checkbox(
                                        value: _editCanDeliver,
                                        onChanged: (value) {
                                          setState(() {
                                            _editCanDeliver = value ?? false;
                                          });
                                        },
                                      )),
                                      // Open At
                                      DataCell(
                                        TextFormField(
                                          controller: _editOpenAtController,
                                          readOnly: true,
                                          decoration: const InputDecoration(
                                              hintText: "وقت الفتح"),
                                          onTap: () => _selectTime(
                                              context, _editOpenAtController),
                                        ),
                                      ),
                                      // Close At
                                      DataCell(
                                        TextFormField(
                                          controller: _editCloseAtController,
                                          readOnly: true,
                                          decoration: const InputDecoration(
                                              hintText: "وقت الإغلاق"),
                                          onTap: () => _selectTime(
                                              context, _editCloseAtController),
                                        ),
                                      ),
                                      // Actions
                                      DataCell(
                                        Row(
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.check,
                                                  color: Colors.blue),
                                              tooltip: "حفظ",
                                              onPressed: () {
                                                final updatedKitchen =
                                                    UpdateKitchenModel(
                                                  latitude: kitchen.latitude,
                                                  longitude: kitchen.longitude,
                                                  name:
                                                      _editNameController.text,
                                                  description:
                                                      _editDescriptionController
                                                          .text,
                                                  phone_number:
                                                      _editPhoneController.text,
                                                  second_phone_number:
                                                      _editSecondPhoneController
                                                          .text,
                                                  can_deliver: _editCanDeliver,
                                                  open_at: _editOpenAtController
                                                      .text,
                                                  close_at:
                                                      _editCloseAtController
                                                          .text,
                                                );
                                                print(updatedKitchen);
                                                print(kitchen.id);
                                                context
                                                    .read<KitchenBloc>()
                                                    .add(UpdateKitchenEvent(
                                                      model: updatedKitchen,
                                                      id: kitchen.id,
                                                    ));

                                                setState(() {
                                                  _editingKitchenId = null;
                                                });
                                              },
                                            ),
                                            IconButton(
                                              icon: const Icon(Icons.cancel,
                                                  color: Colors.red),
                                              tooltip: "إلغاء",
                                              onPressed: () {
                                                setState(() {
                                                  _editingKitchenId = null;
                                                });
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]
                                  : [
                                      DataCell(Text(kitchen.name)),
                                      DataCell(Text(chefName)),
                                      DataCell(
                                        SizedBox(
                                          width: screenWidth * 0.17,
                                          child: Text(kitchen.description,
                                              maxLines: isExpanded ? null : 1,
                                              overflow: isExpanded
                                                  ? TextOverflow.visible
                                                  : TextOverflow.ellipsis),
                                        ),
                                        onTap: () {
                                          setState(() {
                                            if (isExpanded) {
                                              _expandedDescriptions
                                                  .remove(kitchen.id);
                                            } else {
                                              _expandedDescriptions
                                                  .add(kitchen.id);
                                            }
                                          });
                                        },
                                      ),
                                      DataCell(Text(kitchen.phone_number)),
                                      DataCell(Text(
                                          kitchen.second_phone_number ?? '')),
                                      DataCell(
                                        Text(
                                          kitchen.can_deliver
                                              ? 'يوجد'
                                              : 'لا يوجد',
                                          style: TextStyle(
                                            color: kitchen.can_deliver
                                                ? Colors.green
                                                : Colors.red,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      DataCell(Text(kitchen.open_at)),
                                      DataCell(Text(kitchen.close_at)),
                                      DataCell(Row(
                                        children: [
                                          IconButton(
                                            tooltip: "تعديل",
                                            icon: const Icon(Icons.edit,
                                                color: Color(0xFF607D8B)),
                                            onPressed: () {
                                              setState(() {
                                                _editingKitchenId = kitchen.id;
                                                _editNameController.text =
                                                    kitchen.name;
                                                _editDescriptionController
                                                    .text = kitchen.description;
                                                _editPhoneController.text =
                                                    kitchen.phone_number;
                                                _editSecondPhoneController
                                                    .text = kitchen
                                                        .second_phone_number ??
                                                    '';
                                                _editOpenAtController.text =
                                                    // Ensure format is HH:mm by removing seconds
                                                    kitchen.open_at
                                                        .substring(0, 5);
                                                _editCloseAtController.text =
                                                    // Ensure format is HH:mm by removing seconds
                                                    kitchen.close_at
                                                        .substring(0, 5);
                                                _editCanDeliver =
                                                    kitchen.can_deliver;
                                              });
                                            },
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.delete,
                                                color: Colors.red),
                                            onPressed: () {
                                              showDialog(
                                                context:
                                                    context, // استخدام context الأصلي
                                                builder: (dialogContext) =>
                                                    AlertDialog(
                                                  title:
                                                      const Text("تأكيد الحذف"),
                                                  content: const Text(
                                                      "هل تريد حذف هذا المطبخ؟"),
                                                  actions: [
                                                    TextButton(
                                                      child:
                                                          const Text("إلغاء"),
                                                      onPressed: () =>
                                                          Navigator.pop(
                                                              dialogContext),
                                                    ),
                                                    TextButton(
                                                      child: const Text("حذف",
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.red)),
                                                      onPressed: () {
                                                        context
                                                            .read<KitchenBloc>()
                                                            .add(
                                                                DeleteKitchenEvent(
                                                                    id: kitchen
                                                                        .id));
                                                        Navigator.pop(
                                                            dialogContext); // إغلاق الحوار
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.visibility,
                                                color: Colors.blue),
                                            tooltip: "عرض التفاصيل",
                                            onPressed: () {
                                              context.read<KitchenBloc>().add(
                                                  ShowKitchenDetailsEvent(
                                                      id: kitchen.id));
                                            },
                                          ),
                                        ],
                                      )),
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

class _AddKitchenDialog extends StatefulWidget {
  final List<GetAllUsersModel> chefs;
  const _AddKitchenDialog({required this.chefs});

  @override
  State<_AddKitchenDialog> createState() => _AddKitchenDialogState();
}

class _AddKitchenDialogState extends State<_AddKitchenDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _phoneController = TextEditingController();
  final _secondPhoneController = TextEditingController();
  final _openAtController = TextEditingController();
  final _closeAtController = TextEditingController();

  int? _selectedChefId;
  bool _canDeliver = false;
  Position? _currentPosition;
  bool _isFetchingLocation = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _phoneController.dispose();
    _secondPhoneController.dispose();
    _openAtController.dispose();
    _closeAtController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    setState(() => _isFetchingLocation = true);
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('خدمات الموقع معطلة. الرجاء تفعيلها.')));
        setState(() => _isFetchingLocation = false);
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تم رفض أذونات الموقع.')));
          setState(() => _isFetchingLocation = false);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text(
                'أذونات الموقع مرفوضة بشكل دائم, لا يمكننا طلب الأذونات.')));
        setState(() => _isFetchingLocation = false);
        return;
      }

      _currentPosition = await Geolocator.getCurrentPosition();
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('فشل تحديد الموقع: $e')));
    } finally {
      setState(() => _isFetchingLocation = false);
    }
  }

  Future<void> _selectTime(
      BuildContext context, TextEditingController controller) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        final hour = picked.hour.toString().padLeft(2, '0');
        final minute = picked.minute.toString().padLeft(2, '0');
        controller.text = '$hour:$minute';
      });
    }
  }

  void _addKitchen() {
    if (_formKey.currentState!.validate()) {
      if (_currentPosition == null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('الرجاء تحديد موقع المطبخ أولاً.'),
          backgroundColor: Colors.orange,
        ));
        return;
      }

      final model = AddKitchenModel(
        user_id: _selectedChefId!,
        name: _nameController.text,
        description: _descriptionController.text,
        latitude: _currentPosition!.latitude,
        longitude: _currentPosition!.longitude,
        phone_number: _phoneController.text,
        second_phone_number: _secondPhoneController.text.isEmpty
            ? null
            : _secondPhoneController.text,
        can_deliver: _canDeliver,
        open_at: _openAtController.text,
        close_at: _closeAtController.text,
      );

      context.read<KitchenBloc>().add(AddKitchenEvent(kitchenModel: model));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("إضافة مطبخ جديد"),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<int>(
                value: _selectedChefId,
                items: widget.chefs.map((chef) {
                  return DropdownMenuItem<int>(
                    value: chef.id,
                    child: Text(chef.name),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _selectedChefId = value),
                decoration: const InputDecoration(labelText: "اختيار الطاهي"),
                validator: (value) =>
                    value == null ? 'الرجاء اختيار طاهي' : null,
              ),
              TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: "اسم المطبخ"),
                  validator: (v) => v!.isEmpty ? 'مطلوب' : null),
              TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(labelText: "الوصف"),
                  validator: (v) => v!.isEmpty ? 'مطلوب' : null),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(labelText: "رقم الهاتف"),
                validator: (value) {
                  if (value == null || value.length != 10) {
                    return 'رقم الهاتف يجب أن يكون 10 أرقام';
                  }
                  return null;
                },
              ),
              TextFormField(
                  controller: _secondPhoneController,
                  validator: (value) {
                    if (value == null || value.length != 10) {
                      return 'رقم الهاتف يجب أن يكون 10 أرقام';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                      labelText: "رقم هاتف ثاني (اختياري)")),
              TextFormField(
                  controller: _openAtController,
                  decoration: const InputDecoration(labelText: "وقت الفتح"),
                  readOnly: true,
                  onTap: () => _selectTime(context, _openAtController),
                  validator: (v) => v!.isEmpty ? 'مطلوب' : null),
              TextFormField(
                  controller: _closeAtController,
                  decoration: const InputDecoration(labelText: "وقت الإغلاق"),
                  readOnly: true,
                  onTap: () => _selectTime(context, _closeAtController),
                  validator: (v) => v!.isEmpty ? 'مطلوب' : null),
              CheckboxListTile(
                title: const Text("خدمة التوصيل متاحة"),
                value: _canDeliver,
                onChanged: (value) =>
                    setState(() => _canDeliver = value ?? false),
              ),
              const SizedBox(height: 16),
              if (_isFetchingLocation)
                const CircularProgressIndicator()
              else if (_currentPosition != null)
                Text(
                    'الموقع المحدد: ${_currentPosition!.latitude.toStringAsFixed(4)}, ${_currentPosition!.longitude.toStringAsFixed(4)}',
                    style: const TextStyle(color: Colors.green))
              else
                ElevatedButton.icon(
                  onPressed: _getCurrentLocation,
                  icon: const Icon(Icons.location_on),
                  label: const Text("تحديد الموقع الحالي"),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("إلغاء", style: TextStyle(color: Colors.red)),
        ),
        ElevatedButton(
          onPressed: _addKitchen,
          child: const Text("إضافة"),
        ),
      ],
    );
  }
}
