// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:clinique_n_vendor/screens/paiement_sortant/payout_history.dart';
import '../../generated/assets.dart';
import '../../main.dart';
import '../../utils/app_common.dart';
import '../../utils/common_base.dart';
import '../../utils/constants.dart';
import '../../utils/local_storage.dart';
import '../../utils/push_notification_service.dart';
import '../payout/payout_history_controleur.dart';
import '../auth/other/settings_ecran.dart';
import '../auth/profile/profile_controleur.dart';
import '../auth/profile/profile_ecran.dart';
import '../../api/auth_apis.dart';
import '../appointment/appointments_controleur.dart';
import '../appointment/appointments_ecran.dart';
import '../home/home_controleur.dart';
import '../home/home_ecran.dart';
import '../auth/sign_in_sign_up/signin_ecran.dart';
import 'components/menu.dart';

class DashboardController extends GetxController {
  RxInt currentIndex = 0.obs;
  RxBool chargement = false.obs;

  RxList<BottomBarItem> bottomNavItems = [
    BottomBarItem(title: locale.value.home, icon: Assets.navigationIcHomeOutlined, activeIcon: Assets.navigationIcHomeFilled, type: BottomItem.home.name),
    BottomBarItem(title: locale.value.appointments, icon: Assets.navigationIcCalenderOutlined, activeIcon: Assets.navigationIcCalenderFilled, type: BottomItem.appointment.name),
    if (loginUserData.value.userRole.contains(EmployeeKeyConst.vendor)) BottomBarItem(title: locale.value.payouts, icon: Assets.iconsIcTotalPayout, activeIcon: Assets.iconsIcTotalPayout, type: BottomItem.payout.name),
    if (isLoggedIn.value) BottomBarItem(title: locale.value.profile, icon: Assets.navigationIcUserOutlined, activeIcon: Assets.navigationIcUserFilled, type: BottomItem.profile.name) else BottomBarItem(title: locale.value.settings, icon: Assets.iconsIcSettingOutlined, activeIcon: Assets.iconsIcSetting, type: BottomItem.settings.name),
  ].obs;

  Rx<BottomBarItem> selectedBottonNav = BottomBarItem(title: locale.value.home, icon: Assets.navigationIcHomeOutlined, activeIcon: Assets.navigationIcHomeFilled, type: BottomItem.home.name).obs;

  RxList<StatelessWidget> screen = [
    HomeScreen(),
    AppointmentsScreen(),
    if (loginUserData.value.userRole.contains(EmployeeKeyConst.vendor)) PayoutHistory(isFromBottomBar: true),
    if (isLoggedIn.value) ProfileScreen() else SettingScreen(),
  ].obs;

  @override
  void onInit() {
    if (!isLoggedIn.value) {
      ProfileController().getAboutPageData();
    }
    // Rebuild bottom tabs when language changes
    ever<String>(selectedLanguageCode, (_) {
      reloadBottomTabs();
    });
    PushNotificationService().registerFCMandTopics();
    getAppConfigurations(isFromDashboard: true).then((value) {
      Future.delayed(const Duration(seconds: 2), () {
        if (Get.context != null) {
          showForceUpdateDialog(Get.context!);
        }
      });
    });
    super.onInit();
  }

  @override
  void onReady() {
    reloadBottomTabs();
    if (Get.context != null) {
      View.of(Get.context!).platformDispatcher.onPlatformBrightnessChanged = () {
        WidgetsBinding.instance.handlePlatformBrightnessChanged();
        try {
          final getThemeFromLocal = getValueFromLocal(SettingsLocalConst.THEME_MODE);
          if (getThemeFromLocal is int) {
            toggleThemeMode(themeId: getThemeFromLocal);
          }
        } catch (e) {
          log('getThemeFromLocal from cache E: $e');
        }
      };
    }
    super.onReady();
  }

  void reloadBottomTabs() {
    log('reloadBottomTabs ISLOGGEDIN.VALUE: ${isLoggedIn.value}');
    bottomNavItems([
      BottomBarItem(title: locale.value.home, icon: Assets.navigationIcHomeOutlined, activeIcon: Assets.navigationIcHomeFilled, type: BottomItem.home.name),
      BottomBarItem(title: locale.value.appointments, icon: Assets.navigationIcCalenderOutlined, activeIcon: Assets.navigationIcCalenderFilled, type: BottomItem.appointment.name),
      if (loginUserData.value.userRole.contains(EmployeeKeyConst.vendor)) BottomBarItem(title: locale.value.payouts, icon: Assets.iconsIcTotalPayout, activeIcon: Assets.iconsIcTotalPayout, type: BottomItem.payout.name),
      if (isLoggedIn.value) BottomBarItem(title: locale.value.profile, icon: Assets.navigationIcUserOutlined, activeIcon: Assets.navigationIcUserFilled, type: BottomItem.profile.name) else BottomBarItem(title: locale.value.settings, icon: Assets.iconsIcSettingOutlined, activeIcon: Assets.iconsIcSetting, type: BottomItem.settings.name),
    ]);
    screen(<StatelessWidget>[
      HomeScreen(),
      AppointmentsScreen(),
      if (loginUserData.value.userRole.contains(EmployeeKeyConst.vendor)) PayoutHistory(isFromBottomBar: true),
      if (isLoggedIn.value) ProfileScreen() else SettingScreen(),
    ]);

    selectedBottonNav(bottomNavItems[currentIndex.value]);
  }
}

///Get ChooseService List
Future<void> getAppConfigurations({bool isFromDashboard = false}) async {
  await AuthServiceApis.getAppConfigurations().then((value) async {
    appConfigs(value);
    // Apply admin default language dynamically
    await applyLanguageFromConfigIfChanged(value.applicationLanguage);

    /// Place ChatGPT Key Here
    chatGPTAPIkey = value.chatgptKey;

    // Check if multi-vendor is turned off and current user is a Clinic Admin (Vendor)
    if (!value.isMultiVendor && loginUserData.value.userRole.contains(EmployeeKeyConst.vendor)) {
      AuthServiceApis.clearData();
      Get.offAll(() => SignInScreen());
      return;
    }
  }).onError((error, stackTrace) {
    toast(error.toString());
  });
}

void changebottomIndex(int index) {
  final DashboardController dCont = Get.find();
  dCont.selectedBottonNav(dCont.bottomNavItems[index]);
  dCont.currentIndex(index);
  try {
    if (index == 0 || (index == 3 && isLoggedIn.value)) {
      final HomeController hCont = Get.find();
      hCont.getDashboardDetail(showLoader: false);
    } else if (isLoggedIn.value && index == 1) {
      final AppointmentsController aCont = Get.find();
      aCont.page(1);
      aCont.getAppointmentList();
    } else if (index == 2) {
      if (loginUserData.value.userRole.contains(EmployeeKeyConst.vendor)) {
        final PayoutHistoryCont pCont = Get.find();
        pCont.page(1);
        pCont.getPayoutList();
      }
    }
  } catch (e) {
    log('onItemSelected Err: $e');
  }
}
