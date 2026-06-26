import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:clinique_n_vendor/main.dart';
import '../../components/app_scaffold.dart';
import '../../components/loader_widget.dart';
import '../../utils/empty_error_state_widget.dart';
import 'all_patient_list_controleur.dart';
import 'components/patient_card.dart';

class AllPatientList extends StatelessWidget {
  AllPatientList({super.key});

  final AllPatientListcontroller allPatientsCont = Get.put(AllPatientListcontroller());

  @override
  Widget build(BuildContext context) {
    return AppScaffoldNew(
      appBartitleText: locale.value.patients,
      appBarVerticalSize: Get.height * 0.12,
      chargement: allPatientsCont.chargement,
      body: SnapHelperWidget(
        future: allPatientsCont.patientFuture.value,
        loadingWidget: allPatientsCont.chargement.value ? const Offstage() : const LoaderWidget(),
        errorBuilder: (error) {
          return NoDataWidget(
            title: error,
            retryText: locale.value.reload,
            imageWidget: const ErrorStateWidget(),
            onRetry: () {
              allPatientsCont.patientPage(1);
              allPatientsCont.getPatientList();
            },
          );
        },
        onSuccess: (res) {
          return Obx(
            () => AnimatedListView(
              shrinkWrap: true,
              itemCount: allPatientsCont.listePatients.length,
              padding: EdgeInsets.zero,
              physics: const AlwaysScrollableScrollPhysics(),
              emptyWidget: NoDataWidget(
                title: locale.value.noPatientsFound,
                subTitle: locale.value.oppsNoPatientsFoundAtMomentTryAgainLater,
                imageWidget: const EmptyStateWidget(),
              ).paddingSymmetric(horizontal: 32).visible(!allPatientsCont.chargement.value),
              onSwipeRefresh: () async {
                allPatientsCont.patientPage(1);
                return allPatientsCont.getPatientList(showloader: false);
              },
              onNextPage: () async {
                if (!allPatientsCont.isPatientLastPage.value) {
                  allPatientsCont.patientPage++;
                  allPatientsCont.getPatientList();
                }
              },
              itemBuilder: (ctx, index) {
                return GestureDetector(
                  onTap: () {
                    // Get.to(() => PatientDetailScreen(), arguments: allPatientsCont.listePatients[index]);
                  },
                  child: PatientCardWid(patient: allPatientsCont.listePatients[index]).paddingBottom(16),
                );
              },
            ),
          );
        },
      ).paddingSymmetric(vertical: 16),
    );
  }
}
