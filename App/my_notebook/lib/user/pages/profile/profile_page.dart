// import 'package:flutter/material.dart';
// import 'package:my_notebook/services/api_services.dart';
// import 'package:my_notebook/user/pages/login/login.dart';

// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});

//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   bool isDarkMode = false;
//   bool notificationsEnabled = true;

//   String selectedLanguage = "English";

//   @override
//   void initState() {
//     super.initState();

//     isDarkMode =
//         WidgetsBinding.instance.platformDispatcher.platformBrightness ==
//             Brightness.dark;
//   }

//   Future<void> logout() async {
//     final shouldLogout = await showDialog<bool>(
//       context: context,
//       builder: (context) {
//         final theme = Theme.of(context);

//         return AlertDialog(
//           backgroundColor: theme.dialogBackgroundColor,
//           title: const Text("Logout"),
//           content: const Text(
//             "Are you sure you want to logout?",
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context, false);
//               },
//               child: const Text("Cancel"),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context, true);
//               },
//               child: const Text("Logout"),
//             ),
//           ],
//         );
//       },
//     );

//     if (shouldLogout != true) return;

//     try {
//       await ApiServices().logoutAPI();

//       if (!mounted) return;

//       Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(
//           builder: (context) => const LoginPage(),
//         ),
//         (route) => false,
//       );
//     } catch (e) {
//       if (!mounted) return;

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             e.toString().replaceFirst("Exception: ", ""),
//           ),
//         ),
//       );
//     }
//   }

//   void showLanguageDialog() {
//     final languages = [
//       "English",
//       "Hindi",
//       "Gujarati",
//     ];

//     showDialog(
//       context: context,
//       builder: (context) {
//         final theme = Theme.of(context);

//         return AlertDialog(
//           backgroundColor: theme.dialogBackgroundColor,
//           title: const Text("Select Language"),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: languages.map((language) {
//               return RadioListTile<String>(
//                 value: language,
//                 groupValue: selectedLanguage,
//                 title: Text(language),
//                 onChanged: (value) {
//                   if (value == null) return;

//                   setState(() {
//                     selectedLanguage = value;
//                   });

//                   Navigator.pop(context);
//                 },
//               );
//             }).toList(),
//           ),
//         );
//       },
//     );
//   }

//   void showEditProfileDialog() {
//     final firstNameController =
//         TextEditingController(text: "Bhavesh");

//     final lastNameController =
//         TextEditingController(text: "Suthar");

//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text("Edit Profile"),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               TextField(
//                 controller: firstNameController,
//                 decoration: const InputDecoration(
//                   labelText: "First Name",
//                 ),
//               ),
//               const SizedBox(height: 15),
//               TextField(
//                 controller: lastNameController,
//                 decoration: const InputDecoration(
//                   labelText: "Last Name",
//                 ),
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: const Text("Cancel"),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);

//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text("Profile updated"),
//                   ),
//                 );
//               },
//               child: const Text("Save"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;

//     return Scaffold(
//       backgroundColor: theme.scaffoldBackgroundColor,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.fromLTRB(
//             20,
//             20,
//             20,
//             30,
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // --------------------------------------------------
//               // PROFILE HEADER
//               // --------------------------------------------------
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(22),
//                 decoration: BoxDecoration(
//                   color: theme.cardColor,
//                   borderRadius: BorderRadius.circular(24),
//                   border: Border.all(
//                     color: theme.dividerColor.withOpacity(0.15),
//                   ),
//                 ),
//                 child: Column(
//                   children: [
//                     Stack(
//                       children: [
//                         CircleAvatar(
//                           radius: 48,
//                           backgroundColor:
//                               colorScheme.primary.withOpacity(0.12),
//                           child: Icon(
//                             Icons.person_rounded,
//                             size: 52,
//                             color: colorScheme.primary,
//                           ),
//                         ),

//                         Positioned(
//                           right: 0,
//                           bottom: 0,
//                           child: Container(
//                             padding: const EdgeInsets.all(7),
//                             decoration: BoxDecoration(
//                               color: colorScheme.primary,
//                               shape: BoxShape.circle,
//                               border: Border.all(
//                                 color: theme.cardColor,
//                                 width: 3,
//                               ),
//                             ),
//                             child: Icon(
//                               Icons.edit_rounded,
//                               size: 15,
//                               color: colorScheme.onPrimary,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 15),

//                     Text(
//                       "Bhavesh Suthar",
//                       style: theme.textTheme.titleLarge?.copyWith(
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),

//                     const SizedBox(height: 5),

//                     Text(
//                       "bhavesh@example.com",
//                       style: theme.textTheme.bodyMedium?.copyWith(
//                         color: theme.textTheme.bodyMedium?.color
//                             ?.withOpacity(0.6),
//                       ),
//                     ),

//                     const SizedBox(height: 18),

//                     SizedBox(
//                       width: double.infinity,
//                       height: 45,
//                       child: OutlinedButton.icon(
//                         onPressed: showEditProfileDialog,
//                         icon: const Icon(
//                           Icons.edit_outlined,
//                           size: 18,
//                         ),
//                         label: const Text("Edit Profile"),
//                         style: OutlinedButton.styleFrom(
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 25),

//               // --------------------------------------------------
//               // SETTINGS
//               // --------------------------------------------------
//               Text(
//                 "Settings",
//                 style: theme.textTheme.titleMedium?.copyWith(
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),

//               const SizedBox(height: 12),

//               _settingsCard(
//                 context,
//                 children: [
//                   _settingsTile(
//                     context,
//                     icon: Icons.dark_mode_outlined,
//                     title: "Dark Mode",
//                     subtitle: "Use dark theme across the app",
//                     trailing: Switch(
//                       value: isDarkMode,
//                       onChanged: (value) {
//                         setState(() {
//                           isDarkMode = value;
//                         });

//                         // TODO:
//                         // Connect this with your ThemeProvider
//                         // so the complete application changes theme.
//                       },
//                     ),
//                   ),

//                   _divider(context),

//                   _settingsTile(
//                     context,
//                     icon: Icons.language_rounded,
//                     title: "Language",
//                     subtitle: selectedLanguage,
//                     trailing: const Icon(
//                       Icons.arrow_forward_ios_rounded,
//                       size: 16,
//                     ),
//                     onTap: showLanguageDialog,
//                   ),

//                   _divider(context),

//                   _settingsTile(
//                     context,
//                     icon: Icons.notifications_outlined,
//                     title: "Notifications",
//                     subtitle: "Receive app notifications",
//                     trailing: Switch(
//                       value: notificationsEnabled,
//                       onChanged: (value) {
//                         setState(() {
//                           notificationsEnabled = value;
//                         });
//                       },
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 25),

//               // --------------------------------------------------
//               // ACCOUNT
//               // --------------------------------------------------
//               Text(
//                 "Account",
//                 style: theme.textTheme.titleMedium?.copyWith(
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),

//               const SizedBox(height: 12),

//               _settingsCard(
//                 context,
//                 children: [
//                   _settingsTile(
//                     context,
//                     icon: Icons.lock_outline_rounded,
//                     title: "Privacy & Security",
//                     subtitle: "Manage your account security",
//                     trailing: const Icon(
//                       Icons.arrow_forward_ios_rounded,
//                       size: 16,
//                     ),
//                     onTap: () {},
//                   ),

//                   _divider(context),

//                   _settingsTile(
//                     context,
//                     icon: Icons.help_outline_rounded,
//                     title: "Help & Support",
//                     subtitle: "Get help with My Notebook",
//                     trailing: const Icon(
//                       Icons.arrow_forward_ios_rounded,
//                       size: 16,
//                     ),
//                     onTap: () {},
//                   ),

//                   _divider(context),

//                   _settingsTile(
//                     context,
//                     icon: Icons.info_outline_rounded,
//                     title: "About",
//                     subtitle: "My Notebook",
//                     trailing: const Icon(
//                       Icons.arrow_forward_ios_rounded,
//                       size: 16,
//                     ),
//                     onTap: () {},
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 25),

//               // --------------------------------------------------
//               // LOGOUT
//               // --------------------------------------------------
//               SizedBox(
//                 width: double.infinity,
//                 height: 52,
//                 child: OutlinedButton.icon(
//                   onPressed: logout,
//                   icon: const Icon(
//                     Icons.logout_rounded,
//                   ),
//                   label: const Text(
//                     "Logout",
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   style: OutlinedButton.styleFrom(
//                     foregroundColor: colorScheme.error,
//                     side: BorderSide(
//                       color: colorScheme.error.withOpacity(0.5),
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               Center(
//                 child: Text(
//                   "My Notebook • Version 1.0.0",
//                   style: theme.textTheme.bodySmall?.copyWith(
//                     color: theme.textTheme.bodySmall?.color
//                         ?.withOpacity(0.45),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _settingsCard(
//     BuildContext context, {
//     required List<Widget> children,
//   }) {
//     final theme = Theme.of(context);

//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: theme.cardColor,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: theme.dividerColor.withOpacity(0.12),
//         ),
//       ),
//       child: Column(
//         children: children,
//       ),
//     );
//   }

//   Widget _settingsTile(
//     BuildContext context, {
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     Widget? trailing,
//     VoidCallback? onTap,
//   }) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;

//     return ListTile(
//       contentPadding: const EdgeInsets.symmetric(
//         horizontal: 16,
//         vertical: 5,
//       ),
//       onTap: onTap,
//       leading: Container(
//         width: 42,
//         height: 42,
//         decoration: BoxDecoration(
//           color: colorScheme.primary.withOpacity(0.10),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Icon(
//           icon,
//           color: colorScheme.primary,
//           size: 22,
//         ),
//       ),
//       title: Text(
//         title,
//         style: const TextStyle(
//           fontWeight: FontWeight.w600,
//         ),
//       ),
//       subtitle: Padding(
//         padding: const EdgeInsets.only(top: 3),
//         child: Text(
//           subtitle,
//           style: theme.textTheme.bodySmall?.copyWith(
//             color: theme.textTheme.bodySmall?.color
//                 ?.withOpacity(0.6),
//           ),
//         ),
//       ),
//       trailing: trailing,
//     );
//   }

//   Widget _divider(BuildContext context) {
//     return Divider(
//       height: 1,
//       indent: 74,
//       endIndent: 16,
//       color: Theme.of(context).dividerColor.withOpacity(0.12),
//     );
//   }
// }




// import 'package:flutter/material.dart';
// import 'package:my_notebook/services/api_services.dart';
// import 'package:my_notebook/theme/theme_provider.dart';
// import 'package:my_notebook/user/pages/login/login.dart';
// import 'package:provider/provider.dart';

// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});

//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   bool notificationsEnabled = true;

//   String selectedLanguage = "English";

//   // ============================================================
//   // LOGOUT
//   // ============================================================

//   Future<void> logout() async {
//     final shouldLogout = await showDialog<bool>(
//       context: context,
//       builder: (context) {
//         final theme = Theme.of(context);
//         final colorScheme = theme.colorScheme;

//         return AlertDialog(
//           backgroundColor: theme.dialogBackgroundColor,
//           title: const Text("Logout"),
//           content: const Text(
//             "Are you sure you want to logout?",
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context, false);
//               },
//               child: const Text("Cancel"),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context, true);
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: colorScheme.error,
//                 foregroundColor: colorScheme.onError,
//               ),
//               child: const Text("Logout"),
//             ),
//           ],
//         );
//       },
//     );

//     if (shouldLogout != true) return;

//     try {
//       await ApiServices().logoutAPI();

//       if (!mounted) return;

//       Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(
//           builder: (context) => const LoginPage(),
//         ),
//         (route) => false,
//       );
//     } catch (e) {
//       if (!mounted) return;

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             e.toString().replaceFirst("Exception: ", ""),
//           ),
//         ),
//       );
//     }
//   }

//   // ============================================================
//   // LANGUAGE DIALOG
//   // ============================================================

//   void showLanguageDialog() {
//     final languages = [
//       "English",
//       "Hindi",
//       "Gujarati",
//     ];

//     showDialog(
//       context: context,
//       builder: (context) {
//         final theme = Theme.of(context);

//         return AlertDialog(
//           backgroundColor: theme.dialogBackgroundColor,
//           title: const Text("Select Language"),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: languages.map((language) {
//               return RadioListTile<String>(
//                 value: language,
//                 groupValue: selectedLanguage,
//                 title: Text(language),
//                 onChanged: (value) {
//                   if (value == null) return;

//                   setState(() {
//                     selectedLanguage = value;
//                   });

//                   Navigator.pop(context);
//                 },
//               );
//             }).toList(),
//           ),
//         );
//       },
//     );
//   }

//   // ============================================================
//   // EDIT PROFILE DIALOG
//   // ============================================================

//   void showEditProfileDialog() {
//     final firstNameController =
//         TextEditingController(text: "Bhavesh");

//     final lastNameController =
//         TextEditingController(text: "Suthar");

//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text("Edit Profile"),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               TextField(
//                 controller: firstNameController,
//                 decoration: const InputDecoration(
//                   labelText: "First Name",
//                 ),
//               ),
//               const SizedBox(height: 15),
//               TextField(
//                 controller: lastNameController,
//                 decoration: const InputDecoration(
//                   labelText: "Last Name",
//                 ),
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: const Text("Cancel"),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);

//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text("Profile updated"),
//                   ),
//                 );
//               },
//               child: const Text("Save"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   // ============================================================
//   // BUILD
//   // ============================================================

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;

//     return Scaffold(
//       backgroundColor: theme.scaffoldBackgroundColor,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.fromLTRB(
//             20,
//             20,
//             20,
//             30,
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [

//               // ==================================================
//               // PROFILE HEADER
//               // ==================================================

//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(22),
//                 decoration: BoxDecoration(
//                   color: theme.cardColor,
//                   borderRadius: BorderRadius.circular(24),
//                   border: Border.all(
//                     color: theme.dividerColor.withOpacity(0.15),
//                   ),
//                 ),
//                 child: Column(
//                   children: [

//                     // PROFILE IMAGE
//                     Stack(
//                       children: [
//                         CircleAvatar(
//                           radius: 48,
//                           backgroundColor:
//                               colorScheme.primary.withOpacity(0.12),
//                           child: Icon(
//                             Icons.person_rounded,
//                             size: 52,
//                             color: colorScheme.primary,
//                           ),
//                         ),

//                         Positioned(
//                           right: 0,
//                           bottom: 0,
//                           child: Container(
//                             padding: const EdgeInsets.all(7),
//                             decoration: BoxDecoration(
//                               color: colorScheme.primary,
//                               shape: BoxShape.circle,
//                               border: Border.all(
//                                 color: theme.cardColor,
//                                 width: 3,
//                               ),
//                             ),
//                             child: Icon(
//                               Icons.edit_rounded,
//                               size: 15,
//                               color: colorScheme.onPrimary,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 15),

//                     // NAME
//                     Text(
//                       "Bhavesh Suthar",
//                       style: theme.textTheme.titleLarge?.copyWith(
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),

//                     const SizedBox(height: 5),

//                     // EMAIL
//                     Text(
//                       "bhavesh@example.com",
//                       style: theme.textTheme.bodyMedium?.copyWith(
//                         color: theme.textTheme.bodyMedium?.color
//                             ?.withOpacity(0.6),
//                       ),
//                     ),

//                     const SizedBox(height: 18),

//                     // EDIT PROFILE BUTTON
//                     SizedBox(
//                       width: double.infinity,
//                       height: 45,
//                       child: OutlinedButton.icon(
//                         onPressed: showEditProfileDialog,
//                         icon: const Icon(
//                           Icons.edit_outlined,
//                           size: 18,
//                         ),
//                         label: const Text("Edit Profile"),
//                         style: OutlinedButton.styleFrom(
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 25),

//               // ==================================================
//               // SETTINGS
//               // ==================================================

//               Text(
//                 "Settings",
//                 style: theme.textTheme.titleMedium?.copyWith(
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),

//               const SizedBox(height: 12),

//               _settingsCard(
//                 context,
//                 children: [

//                   // ==================================================
//                   // DARK MODE
//                   // ==================================================

//                   _settingsTile(
//                     context,
//                     icon: Icons.dark_mode_outlined,
//                     title: "Dark Mode",
//                     subtitle: "Use dark theme across the app",

//                     trailing: Consumer<ThemeProvider>(
//                       builder: (
//                         context,
//                         themeProvider,
//                         child,
//                       ) {
//                         return Switch(
//                           value: themeProvider.isDarkMode,
//                           onChanged: (value) {
//                             themeProvider.toggleTheme(value);
//                           },
//                         );
//                       },
//                     ),
//                   ),

//                   _divider(context),

//                   // ==================================================
//                   // LANGUAGE
//                   // ==================================================

//                   _settingsTile(
//                     context,
//                     icon: Icons.language_rounded,
//                     title: "Language",
//                     subtitle: selectedLanguage,
//                     trailing: const Icon(
//                       Icons.arrow_forward_ios_rounded,
//                       size: 16,
//                     ),
//                     onTap: showLanguageDialog,
//                   ),

//                   _divider(context),

//                   // ==================================================
//                   // NOTIFICATIONS
//                   // ==================================================

//                   _settingsTile(
//                     context,
//                     icon: Icons.notifications_outlined,
//                     title: "Notifications",
//                     subtitle: "Receive app notifications",
//                     trailing: Switch(
//                       value: notificationsEnabled,
//                       onChanged: (value) {
//                         setState(() {
//                           notificationsEnabled = value;
//                         });
//                       },
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 25),

//               // ==================================================
//               // ACCOUNT
//               // ==================================================

//               Text(
//                 "Account",
//                 style: theme.textTheme.titleMedium?.copyWith(
//                   fontWeight: FontWeight.w700,
//                 ),
//               ),

//               const SizedBox(height: 12),

//               _settingsCard(
//                 context,
//                 children: [

//                   // PRIVACY
//                   _settingsTile(
//                     context,
//                     icon: Icons.lock_outline_rounded,
//                     title: "Privacy & Security",
//                     subtitle: "Manage your account security",
//                     trailing: const Icon(
//                       Icons.arrow_forward_ios_rounded,
//                       size: 16,
//                     ),
//                     onTap: () {},
//                   ),

//                   _divider(context),

//                   // HELP
//                   _settingsTile(
//                     context,
//                     icon: Icons.help_outline_rounded,
//                     title: "Help & Support",
//                     subtitle: "Get help with My Notebook",
//                     trailing: const Icon(
//                       Icons.arrow_forward_ios_rounded,
//                       size: 16,
//                     ),
//                     onTap: () {},
//                   ),

//                   _divider(context),

//                   // ABOUT
//                   _settingsTile(
//                     context,
//                     icon: Icons.info_outline_rounded,
//                     title: "About",
//                     subtitle: "My Notebook",
//                     trailing: const Icon(
//                       Icons.arrow_forward_ios_rounded,
//                       size: 16,
//                     ),
//                     onTap: () {},
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 25),

//               // ==================================================
//               // LOGOUT
//               // ==================================================

//               SizedBox(
//                 width: double.infinity,
//                 height: 52,
//                 child: OutlinedButton.icon(
//                   onPressed: logout,
//                   icon: const Icon(
//                     Icons.logout_rounded,
//                   ),
//                   label: const Text(
//                     "Logout",
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   style: OutlinedButton.styleFrom(
//                     foregroundColor: colorScheme.error,
//                     side: BorderSide(
//                       color: colorScheme.error.withOpacity(0.5),
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // ==================================================
//               // VERSION
//               // ==================================================

//               Center(
//                 child: Text(
//                   "My Notebook • Version 1.0.0",
//                   style: theme.textTheme.bodySmall?.copyWith(
//                     color: theme.textTheme.bodySmall?.color
//                         ?.withOpacity(0.45),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ============================================================
//   // SETTINGS CARD
//   // ============================================================

//   Widget _settingsCard(
//     BuildContext context, {
//     required List<Widget> children,
//   }) {
//     final theme = Theme.of(context);

//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: theme.cardColor,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: theme.dividerColor.withOpacity(0.12),
//         ),
//       ),
//       child: Column(
//         children: children,
//       ),
//     );
//   }

//   // ============================================================
//   // SETTINGS TILE
//   // ============================================================

//   Widget _settingsTile(
//     BuildContext context, {
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     Widget? trailing,
//     VoidCallback? onTap,
//   }) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;

//     return ListTile(
//       contentPadding: const EdgeInsets.symmetric(
//         horizontal: 16,
//         vertical: 5,
//       ),

//       onTap: onTap,

//       leading: Container(
//         width: 42,
//         height: 42,
//         decoration: BoxDecoration(
//           color: colorScheme.primary.withOpacity(0.10),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Icon(
//           icon,
//           color: colorScheme.primary,
//           size: 22,
//         ),
//       ),

//       title: Text(
//         title,
//         style: const TextStyle(
//           fontWeight: FontWeight.w600,
//         ),
//       ),

//       subtitle: Padding(
//         padding: const EdgeInsets.only(top: 3),
//         child: Text(
//           subtitle,
//           style: theme.textTheme.bodySmall?.copyWith(
//             color: theme.textTheme.bodySmall?.color
//                 ?.withOpacity(0.6),
//           ),
//         ),
//       ),

//       trailing: trailing,
//     );
//   }

//   // ============================================================
//   // DIVIDER
//   // ============================================================

//   Widget _divider(BuildContext context) {
//     return Divider(
//       height: 1,
//       indent: 74,
//       endIndent: 16,
//       color: Theme.of(context).dividerColor.withOpacity(0.12),
//     );
//   }
// }
















import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:my_notebook/services/api_services.dart';
import 'package:my_notebook/theme/theme_provider.dart';
import 'package:my_notebook/user/pages/login/login.dart';
import 'package:my_notebook/user/pages/profile/change_email_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ApiServices _apiServices = ApiServices();

  bool isLoading = true;
  bool notificationsEnabled = true;

  String selectedLanguage = 'English';

  String firstName = '';
  String lastName = '';
  String email = '';

  String get fullName {
    final name = '$firstName $lastName'.trim();
    return name.isEmpty ? 'User' : name;
  }

  String get initials {
    final first = firstName.trim();
    final last = lastName.trim();

    final firstInitial = first.isNotEmpty ? first[0] : '';
    final lastInitial = last.isNotEmpty ? last[0] : '';

    final result = '$firstInitial$lastInitial'.toUpperCase();
    return result.isEmpty ? 'U' : result;
  }

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  // ============================================================
  // LOAD PROFILE
  // ============================================================

  Future<void> loadProfile() async {
    if (mounted) {
      setState(() => isLoading = true);
    }

    try {
      final profile = await _apiServices.getProfileAPI();

      if (!mounted) return;

      setState(() {
        firstName = (profile['firstname'] ?? '').toString();
        lastName = (profile['lastname'] ?? '').toString();
        email = (profile['email'] ?? '').toString();
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() => isLoading = false);
      _showMessage(_errorMessage(e));
    }
  }

  // ============================================================
  // EDIT PROFILE DIALOG
  // ============================================================

  Future<void> showEditProfileDialog() async {
    final firstNameController =
        TextEditingController(text: firstName);

    final lastNameController =
        TextEditingController(text: lastName);

    final formKey = GlobalKey<FormState>();

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        bool isSaving = false;

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Edit Profile'),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: firstNameController,
                        textCapitalization:
                            TextCapitalization.words,
                        enabled: !isSaving,
                        decoration: const InputDecoration(
                          labelText: 'First Name',
                          prefixIcon: Icon(Icons.person_outline),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null ||
                              value.trim().isEmpty) {
                            return 'Enter your first name';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 16),

                      TextFormField(
                        controller: lastNameController,
                        textCapitalization:
                            TextCapitalization.words,
                        enabled: !isSaving,
                        decoration: const InputDecoration(
                          labelText: 'Last Name',
                          prefixIcon: Icon(Icons.person_outline),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null ||
                              value.trim().isEmpty) {
                            return 'Enter your last name';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      Text(
                        'To change your email address, use the Change Email option in your profile settings.',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall,
                      ),
                    ],
                  ),
                ),
              ),

              actions: [
                TextButton(
                  onPressed: isSaving
                      ? null
                      : () {
                          Navigator.pop(dialogContext, false);
                        },
                  child: const Text('Cancel'),
                ),

                ElevatedButton(
                  onPressed: isSaving
                      ? null
                      : () async {
                          if (!formKey.currentState!.validate()) {
                            return;
                          }

                          setDialogState(() {
                            isSaving = true;
                          });

                          try {
                            await _apiServices.updateProfileAPI(
                              firstname:
                                  firstNameController.text.trim(),
                              lastname:
                                  lastNameController.text.trim(),
                            );

                            if (!mounted) return;

                            Navigator.pop(dialogContext, true);
                          } catch (e) {
                            setDialogState(() {
                              isSaving = false;
                            });

                            if (!mounted) return;

                            _showMessage(_errorMessage(e));
                          }
                        },
                  child: isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );

    firstNameController.dispose();
    lastNameController.dispose();

    if (result == true && mounted) {
      await loadProfile();
      if (!mounted) return;
      _showMessage('Profile updated successfully');
    }
  }

  // ============================================================
  // CHANGE EMAIL
  // ============================================================

  Future<void> openChangeEmailPage() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => const ChangeEmailPage(),
      ),
    );

    if (result == true && mounted) {
      await loadProfile();

      if (!mounted) return;
      _showMessage('Email updated successfully');
    }
  }

  // ============================================================
  // LANGUAGE DIALOG
  // ============================================================

  void showLanguageDialog() {
    final languages = ['English', 'Hindi', 'Gujarati'];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Select Language'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: languages.map((language) {
                  return RadioListTile<String>(
                    value: language,
                    groupValue: selectedLanguage,
                    title: Text(language),
                    onChanged: (value) {
                      if (value == null) return;

                      setState(() {
                        selectedLanguage = value;
                      });

                      Navigator.pop(dialogContext);
                    },
                  );
                }).toList(),
              ),
            );
          },
        );
      },
    );
  }

  // ============================================================
  // LOGOUT
  // ============================================================

  Future<void> logout() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text(
            'Are you sure you want to logout?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
                foregroundColor: Theme.of(context).colorScheme.onError,
              ),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );

    if (shouldLogout != true) return;

    try {
      await _apiServices.logoutAPI();

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginPage(),
        ),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      _showMessage(_errorMessage(e));
    }
  }

  // ============================================================
  // HELPERS
  // ============================================================

  String _errorMessage(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message)),
      );
  }

  void _showInfoDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 4,
        top: 24,
        bottom: 10,
      ),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }

  Widget _settingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
    Widget? trailing,
    Color? iconColor,
  }) {
    final theme = Theme.of(context);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 3,
      ),
      leading: Container(
        height: 42,
        width: 42,
        decoration: BoxDecoration(
          color: (iconColor ?? theme.colorScheme.primary)
              .withOpacity(0.10),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: iconColor ?? theme.colorScheme.primary,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: trailing ??
          const Icon(
            Icons.chevron_right_rounded,
            size: 22,
          ),
      onTap: onTap,
    );
  }

  Widget _settingsCard(List<Widget> children) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: theme.dividerColor.withOpacity(0.15),
        ),
      ),
      child: Column(children: children),
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,
      indent: 70,
      endIndent: 16,
      color: Theme.of(context).dividerColor.withOpacity(0.2),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : RefreshIndicator(
                onRefresh: loadProfile,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(
                    20,
                    20,
                    20,
                    30,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ------------------------------------------
                      // PAGE TITLE
                      // ------------------------------------------

                      Text(
                        'My Profile',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // ------------------------------------------
                      // PROFILE HEADER
                      // ------------------------------------------

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: theme.cardColor,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: theme.dividerColor.withOpacity(0.15),
                          ),
                        ),
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 48,
                              backgroundColor:
                                  colorScheme.primary.withOpacity(0.12),
                              child: Text(
                                initials,
                                style: TextStyle(
                                  color: colorScheme.primary,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            Text(
                              fullName,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              email.isEmpty ? 'No email available' : email,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.textTheme.bodyMedium?.color
                                    ?.withOpacity(0.65),
                              ),
                            ),

                            const SizedBox(height: 18),

                            SizedBox(
                              width: double.infinity,
                              height: 46,
                              child: OutlinedButton.icon(
                                onPressed: showEditProfileDialog,
                                icon: const Icon(
                                  Icons.edit_outlined,
                                  size: 18,
                                ),
                                label: const Text('Edit Profile'),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ------------------------------------------
                      // ACCOUNT SETTINGS
                      // ------------------------------------------

                      _sectionTitle('Account'),

                      _settingsCard([
                        _settingsTile(
                          icon: Icons.person_outline,
                          title: 'Personal Information',
                          subtitle: 'Update your first and last name',
                          onTap: showEditProfileDialog,
                        ),

                        _divider(),

                        _settingsTile(
                          icon: Icons.email_outlined,
                          title: 'Change Email',
                          subtitle: email,
                          onTap: openChangeEmailPage,
                        ),

                        _divider(),

                        _settingsTile(
                          icon: Icons.lock_outline,
                          title: 'Privacy & Security',
                          subtitle: 'Manage your account security',
                          onTap: openChangeEmailPage,
                        ),
                      ]),

                      // ------------------------------------------
                      // APP SETTINGS
                      // ------------------------------------------

                      _sectionTitle('App Settings'),

                      _settingsCard([
                        Consumer<ThemeProvider>(
                          builder: (context, themeProvider, child) {
                            return _settingsTile(
                              icon: Icons.dark_mode_outlined,
                              title: 'Dark Mode',
                              subtitle: 'Change app appearance',
                              trailing: Switch(
                                value: themeProvider.isDarkMode,
                                onChanged: (value) {
                                  themeProvider.toggleTheme(value);
                                },
                              ),
                            );
                          },
                        ),

                        _divider(),

                        _settingsTile(
                          icon: Icons.language_outlined,
                          title: 'Language',
                          subtitle: selectedLanguage,
                          onTap: showLanguageDialog,
                        ),

                        _divider(),

                        _settingsTile(
                          icon: Icons.notifications_outlined,
                          title: 'Notifications',
                          subtitle: 'Manage notifications',
                          trailing: Switch(
                            value: notificationsEnabled,
                            onChanged: (value) {
                              setState(() {
                                notificationsEnabled = value;
                              });
                            },
                          ),
                        ),
                      ]),

                      // ------------------------------------------
                      // SUPPORT
                      // ------------------------------------------

                      _sectionTitle('Support'),

                      _settingsCard([
                        _settingsTile(
                          icon: Icons.help_outline,
                          title: 'Help & Support',
                          onTap: () {
                            _showInfoDialog(
                              'Help & Support',
                              'Contact us if you need help with My Notebook.',
                            );
                          },
                        ),

                        _divider(),

                        _settingsTile(
                          icon: Icons.info_outline,
                          title: 'About',
                          onTap: () {
                            _showInfoDialog(
                              'About My Notebook',
                              'My Notebook is your personal note-taking application.',
                            );
                          },
                        ),
                      ]),

                      const SizedBox(height: 25),

                      // ------------------------------------------
                      // LOGOUT
                      // ------------------------------------------

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: OutlinedButton.icon(
                          onPressed: logout,
                          icon: const Icon(Icons.logout_rounded),
                          label: const Text('Logout'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: colorScheme.error,
                            side: BorderSide(
                              color: colorScheme.error.withOpacity(0.5),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Center(
                        child: Text(
                          'My Notebook • Version 1.0.0',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.textTheme.bodySmall?.color
                                ?.withOpacity(0.55),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
