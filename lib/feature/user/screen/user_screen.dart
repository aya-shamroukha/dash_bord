import 'package:dash_bord/domain/model/user/add_user_model.dart';
import 'package:dash_bord/domain/model/user/update_user_model.dart';
import 'package:dash_bord/feature/app_drawer.dart';
import 'package:dash_bord/feature/user/bloc/user_bloc/users_bloc.dart';
import 'package:dash_bord/feature/user/bloc/user_bloc/users_event.dart';
import 'package:dash_bord/feature/user/bloc/user_bloc/users_state.dart';
import 'package:dash_bord/domain/model/user/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  final GlobalKey<FormState> _addFormKey = GlobalKey<FormState>();
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _addNameController = TextEditingController();
  final TextEditingController _addEmailController = TextEditingController();
  final TextEditingController _addPasswordController = TextEditingController();
  String? _addSelectedRole;

  int? _editingUserId;
  final _editNameController = TextEditingController();
  final _editEmailController = TextEditingController();
  String? _editSelectedRole;

  List<GetAllUsersModel> _users = [];

  @override
  void dispose() {
    _searchController.dispose();
    _addNameController.dispose();
    _addEmailController.dispose();
    _addPasswordController.dispose();
    _editNameController.dispose();
    _editEmailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const AppDrawer(), // القائمة الجانبية هنا
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "إدارة المستخدمين",
                        style: TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      //!for add user
                      ElevatedButton.icon(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("إضافة مستخدم جديد"),
                              content: DialogForAddUser(),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("إلغاء",
                                      style: TextStyle(color: Colors.red)),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    if (_addFormKey.currentState!.validate()) {
                                      context.read<UsersBloc>().add(
                                          AddUserEvent(
                                              userModel: AddUserModel(
                                                  email:
                                                      _addEmailController.text,
                                                  name: _addNameController.text,
                                                  password:
                                                      _addPasswordController
                                                          .text,
                                                  role: _addSelectedRole!)));
                                      _addNameController.clear();
                                      _addEmailController.clear();
                                      _addPasswordController.clear();
                                      setState(() {
                                        _addSelectedRole = null;
                                      });
                                      Navigator.pop(context);
                                    }
                                  },
                                  child: const Text("إضافة"),
                                ),
                              ],
                            ),
                          );
                        },
                        icon: const Icon(Icons.add, color: Colors.white),
                        label: const Text("إضافة مستخدم",
                            style: TextStyle(color: Colors.white)),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 15)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    onChanged: (value) {
                      final usersBloc = context.read<UsersBloc>();
                      if (value.trim().isEmpty) {
                        usersBloc.add(GetAllUserEvent());
                      } else {
                        usersBloc.add(SearchUserEvent(name: value));
                      }
                    },
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: "بحث عن مستخدم",
                      hintStyle: const TextStyle(color: Colors.grey),
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      border: OutlineInputBorder(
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
                  BlocConsumer<UsersBloc, UsersState>(
                    listener: (context, state) {
                      if (state is GetAllUserSuccessState) {
                        setState(() {
                          _users = state.getuser;
                        });
                      } else if (state is SearchUserSuccessState) {
                        setState(() {
                          _users = state.getuser;
                        });
                      } else if (state is DeleteUserSuccessState ||
                          state is AddUserSuccessState ||
                          state is UpdateUserSuccessState ||
                          state is ChangeUserStatusSuccessState) {
                        context.read<UsersBloc>().add(GetAllUserEvent());
                      }
                    },
                    builder: (context, state) {
                      if (state is GetAllUserLoadingState ||
                          state is SearchUserLoadingState ||
                          state is DeleteUserLoadingState ||
                          state is UpdateUserLoadingState ||
                          state is ChangeUserStatusLoadingState) {
                        return const Center(
                            child: CircularProgressIndicator(
                          color: Colors.blue,
                        ));
                      }

                      if (_users.isEmpty) {
                        return const Center(
                          child: Text('لا يوجد مستخدمين أو نتائج بحث.',
                              style: TextStyle(fontSize: 16)),
                        );
                      }
                      //!for users
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columns: const [
                            DataColumn(label: Text("الاسم")),
                            DataColumn(label: Text("البريد الإلكتروني")),
                            DataColumn(label: Text("الدور")),
                            DataColumn(label: Text("الحالة")),
                            DataColumn(label: Text("الإجراءات")),
                          ],
                          rows: _users.map((user) {
                            final isEditing = _editingUserId == user.id;
                            return DataRow(
                              //!for edit
                              //?اذا كان عم يتعدل يعرض هدول الداتا اذا لا يلي بعدن
                              cells: isEditing
                                  ? [
                                      DataCell(
                                        TextFormField(
                                          controller: _editNameController,
                                          decoration: const InputDecoration(
                                              border: UnderlineInputBorder()),
                                        ),
                                      ),
                                      DataCell(
                                        TextFormField(
                                          controller: _editEmailController,
                                          decoration: const InputDecoration(
                                              border: UnderlineInputBorder()),
                                        ),
                                      ),
                                      DataCell(
                                        DropdownButton<String>(
                                          value: _editSelectedRole,
                                          isExpanded: true,
                                          items: const [
                                            DropdownMenuItem(
                                                value: 'client',
                                                child: Text("مستخدم")),
                                            DropdownMenuItem(
                                                value: 'chef',
                                                child: Text("طباخ")),
                                          ],
                                          onChanged: (value) {
                                            setState(() {
                                              _editSelectedRole = value;
                                            });
                                          },
                                        ),
                                      ),
                                      DataCell(
                                        Text(
                                          user.is_blocked == 0
                                              ? 'نشط'
                                              : 'محظور',
                                          style: TextStyle(
                                            color: user.is_blocked == 0
                                                ? Colors.green
                                                : Colors.red,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      //!for update
                                      DataCell(
                                        Row(
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.check,
                                                  color: Colors.blue),
                                              tooltip: "حفظ",
                                              onPressed: () {
                                                final updatedUser =
                                                    UpdateUserModel(
                                                  name:
                                                      _editNameController.text,
                                                  email:
                                                      _editEmailController.text,
                                                  role: _editSelectedRole ??
                                                      'client',
                                                );
                                                context.read<UsersBloc>().add(
                                                    UpdateUserEvent(
                                                        model: updatedUser,
                                                        id: user.id));
                                                setState(() {
                                                  _editingUserId = null;
                                                });
                                              },
                                            ),
                                            IconButton(
                                              icon: const Icon(Icons.cancel,
                                                  color: Colors.red),
                                              tooltip: "إلغاء",
                                              onPressed: () {
                                                setState(() {
                                                  _editingUserId = null;
                                                });
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ]
                                  //? والا حيعرض هدول
                                  : [
                                      DataCell(Text(user.name)),
                                      DataCell(Text(user.email)),
                                      DataCell(Text(user.role_name)),
                                      DataCell(
                                        Text(
                                          user.is_blocked == 0
                                              ? 'نشط'
                                              : 'محظور',
                                          style: TextStyle(
                                            color: user.is_blocked == 0
                                                ? Colors.green
                                                : Colors.red,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      DataCell(
                                        Row(
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.edit,
                                                  color: Colors.blue),
                                              tooltip: "تعديل",
                                              onPressed: () {
                                                setState(() {
                                                  _editingUserId = user.id;
                                                  _editNameController.text =
                                                      user.name;
                                                  _editEmailController.text =
                                                      user.email;
                                                  _editSelectedRole =
                                                      user.role_name;
                                                });
                                              },
                                            ),
                                            //!forBlocked
                                            IconButton(
                                              icon: Icon(
                                                user.is_blocked == 0
                                                    ? Icons.lock_open
                                                    : Icons.lock,
                                                color: user.is_blocked == 0
                                                    ? Colors.green
                                                    : Colors.orange,
                                              ),
                                              tooltip: user.is_blocked == 0
                                                  ? "حظر"
                                                  : "فك الحظر",
                                              onPressed: () {
                                                context.read<UsersBloc>().add(
                                                    ChangeUserStatusEvent(
                                                        id: user.id));
                                              },
                                            ),
                                            //!for delete
                                            IconButton(
                                              icon: const Icon(Icons.delete,
                                                  color: Colors.red),
                                              tooltip: "حذف",
                                              onPressed: () {
                                                showDialog(
                                                    context: context,
                                                    builder:
                                                        (dialogContext) =>
                                                            AlertDialog(
                                                              title: const Text(
                                                                  "تأكيد الحذف"),
                                                              content: const Text(
                                                                  "هل تريد حذف هذا المستخدم؟"),
                                                              actions: [
                                                                TextButton(
                                                                  onPressed: () =>
                                                                      Navigator.pop(
                                                                          dialogContext),
                                                                  child: const Text(
                                                                      "إلغاء"),
                                                                ),
                                                                TextButton(
                                                                  onPressed:
                                                                      () {
                                                                    context
                                                                        .read<
                                                                            UsersBloc>()
                                                                        .add(DeleteUserEvent(
                                                                            id: user.id));
                                                                    Navigator.pop(
                                                                        dialogContext);
                                                                  },
                                                                  child: const Text(
                                                                      "حذف",
                                                                      style: TextStyle(
                                                                          color:
                                                                              Colors.red)),
                                                                )
                                                              ],
                                                            ));
                                              },
                                            ),
                                          ],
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

  Form DialogForAddUser() {
    return Form(
      key: _addFormKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            controller: _addNameController,
            decoration: const InputDecoration(labelText: "الاسم"),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'الرجاء إدخال الاسم';
              }
              return null;
            },
          ),
          TextFormField(
            controller: _addEmailController,
            decoration: const InputDecoration(labelText: "البريد الإلكتروني"),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'الرجاء إدخال البريد الإلكتروني';
              }
              if (!value.contains('@')) {
                return 'البريد الإلكتروني يجب أن يحتوي على @';
              }
              return null;
            },
          ),
          TextFormField(
            controller: _addPasswordController,
            decoration: const InputDecoration(labelText: "كلمة المرور"),
            obscureText: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'الرجاء إدخال كلمة المرور';
              }
              return null;
            },
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: _addSelectedRole,
            items: const [
              DropdownMenuItem(
                value: 'client',
                child: Text("مستخدم"),
              ),
              DropdownMenuItem(
                value: 'chef',
                child: Text("طباخ"),
              ),
            ],
            onChanged: (value) {
              setState(() {
                _addSelectedRole = value;
              });
            },
            decoration: const InputDecoration(
              labelText: "نوع الحساب",
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null) {
                return 'الرجاء اختيار نوع الحساب';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
