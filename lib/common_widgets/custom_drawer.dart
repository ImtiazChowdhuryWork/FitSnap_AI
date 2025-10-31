import 'dart:developer';

import 'package:fitai/common_widgets/custom_container.dart';
import 'package:fitai/common_widgets/custom_list_tile.dart';
import 'package:fitai/common_widgets/custom_toast.dart';
import 'package:fitai/helpers/ui_helpers.dart';
import 'package:fitai/networks/api_acess.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_constants.dart';
import '../gen/colors.gen.dart';
import '../helpers/all_routes.dart';
import '../helpers/di.dart';
import '../helpers/navigation_service.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            /// Drawer Header (Profile Info)
            UserAccountsDrawerHeader(
              margin: EdgeInsets.zero,
              decoration: BoxDecoration(
                color: AppColors.c0000ff.withAlpha(200),
              ),
              accountName: Text(
                appData.read(kKeyNickName) ?? "",
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              accountEmail: Text(
                appData.read(kEmail) ?? '',
                style: TextStyle(fontSize: 14.sp),
              ),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.person,
                  size: 40.sp,
                  color: AppColors.c000000,
                ),
              ),
            ),
            // UIHelper.verticalSpace(8.h),

            ///Profile
            ///Favourites
            ///Subscription & Billing
            ///Terms fo Services
            ///Privacy Policy
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(8.sp),
                child: Column(
                  spacing: 4.h,
                  children: [
                    /// Drawer Menu Items
                    CustomContainer(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerRight,
                      child: CustomListTile(
                        onTap: () {
                          NavigationService.navigateTo(Routes.profileScreen);
                        },
                        title: "Profile",
                        leadingIcon: Icons.person,
                      ),
                    ),
                    // UIHelper.verticalSpace(15.h),

                    ///Favourites
                    CustomContainer(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerRight,
                      child: CustomListTile(
                        onTap: () {
                          NavigationService.navigateTo(Routes.checkoutScreen);
                        },
                        title: "Favourites",
                        leadingIcon: Icons.favorite,
                      ),
                    ),
                    // UIHelper.verticalSpace(15.h),

                    ///Subscriptions & Billing
                    CustomContainer(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerRight,
                      child: CustomListTile(
                        onTap: () {
                          Navigator.pop(context);
                          NavigationService.navigateTo(
                              Routes.paywallScreen);
                        },
                        title: "Upgrade to Premium",
                        leadingIcon: Icons.workspace_premium_rounded,
                      ),
                    ),
                    // UIHelper.verticalSpace(15.h),

                    ///Terms of Services
                    CustomContainer(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerRight,
                      child: CustomListTile(
                        onTap: () {
                          NavigationService.navigateTo(
                              Routes.termsOfServicesScreen);
                        },
                        title: "Terms of Services",
                        leadingIcon: Icons.description,
                      ),
                    ),
                    // UIHelper.verticalSpace(15.h),

                    ///Privacy Policy
                    CustomContainer(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerRight,
                      child: CustomListTile(
                        onTap: () {
                          // await postLogOutRX
                          //     .logOut()
                          //     .waitingForFutureWithoutBg()
                          //     .then((value) {
                          //   if (value) {
                          //     NavigationService.navigateToUntilReplacement(
                          //         Routes.signinScreen);
                          //     appData.write(kKeyfirstTime, false);
                          //     appData.write(kKeyIsLoggedIn, false);
                          //     log("User First Time after logingout : ${appData.read(kKeyfirstTime)}");
                          //     log("User Logged In after logingout: ${appData.read(kKeyIsLoggedIn)}");
                          //   } else {
                          //     // Show some error message
                          //     CustomToastMessage(
                          //         title: value ? "Success" : "Error",
                          //         description:
                          //             "Logout failed. Please try again.");
                          //     log("Logout failed. Please try again.");
                          //     log("User First Time : ${appData.read(kKeyfirstTime)}");
                          //     log("User Logged In : ${appData.read(kKeyIsLoggedIn)}");
                          //   }
                          //   ;
                          // });
                          NavigationService.navigateTo(
                              Routes.privacyPolicyScreen);
                        },
                        title: "Privacy Policy",
                        leadingIcon: Icons.privacy_tip,
                      ),
                    ),
                    // UIHelper.verticalSpace(15.h),

                    // Spacer(),

                    /// Button : Logout Button
                    CustomContainer(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerRight,
                      child: CustomListTile(
                        onTap: () async {
                          // Show loading dialog
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) => const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                          
                          try {
                            // Perform logout
                            bool logoutSuccess = await postLogOutRX.logOut();
                            
                            // Close loading dialog
                            if (context.mounted) {
                              Navigator.of(context).pop();
                            }
                            
                            if (logoutSuccess) {
                              // Show success message
                              CustomToastMessage(
                                title: "Success",
                                description: "Logged out successfully"
                              );
                              
                              // Navigate to sign in screen
                              NavigationService.navigateToUntilReplacement(
                                Routes.signinScreen
                              );
                            } else {
                              // Show error message
                              CustomToastMessage(
                                title: "Error",
                                description: "Logout failed. Please try again."
                              );
                              log("Logout failed. Please try again.");
                            }
                          } catch (e) {
                            // Close loading dialog on error
                            if (context.mounted) {
                              Navigator.of(context).pop();
                            }
                            
                            // Show error message
                            CustomToastMessage(
                              title: "Error",
                              description: "An error occurred. Please try again."
                            );
                            log("Logout error: $e");
                          }
                        },
                        title: "Sign Out",
                        titleColor: AppColors.cdc2626,
                        isLeadingUsed: false,
                        trailingIcon: Icons.login_outlined,
                        trailingIconColor: AppColors.cdc2626,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            UIHelper.verticalSpace(15.h),
          ],
        ),
      ),
    );
  }
}
