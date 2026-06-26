import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:clinique_n_vendor/api/core_apis.dart';
import 'package:clinique_n_vendor/screens/paiement_sortant/model/payout_modele.dart';
import 'package:clinique_n_vendor/screens/clinique/model/clinics_res_modele.dart';

class PayoutHistoryCont extends GetxController {
  Rx<ClinicData> clinicData = ClinicData().obs;

  RxBool chargement = false.obs;
  Rx<Future<RxList<PayoutModel>>> getPayoutFuture = Future(() => RxList<PayoutModel>()).obs;
  RxList<PayoutModel> payoutList = RxList();
  RxBool isLastPage = false.obs;
  RxInt page = 1.obs;

  @override
  void onInit() {
    getPayoutList();
    super.onInit();
  }

  Future<void> getPayoutList({bool showloader = true}) async {
    if (showloader) {
      chargement(true);
    }
    await getPayoutFuture(
      CoreServiceApis.getPayoutList(
        payoutList: payoutList,
        page: page.value,
        lastPageCallBack: (p0) {
          isLastPage(p0);
        },
      ),
    ).then((value) {}).catchError((e) {
      toast("Error: $e");
      log("getPayoutsList err: $e");
    }).whenComplete(() => chargement(false));
  }
}
