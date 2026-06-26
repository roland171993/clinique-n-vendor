import 'package:get/get.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:clinique_n_vendor/screens/clinique/model/clinics_res_modele.dart';

import '../../api/core_apis.dart';
import '../../utils/app_common.dart';
import '../../utils/constants.dart';
import '../Encounter/add_encounter/model/patient_modele.dart';

class AllPatientListcontroller extends GetxController {
  Rx<ClinicData> clinicData = ClinicData().obs;
  RxBool chargement = false.obs;
  Rx<Future<RxList<PatientModel>>> patientFuture = Future(() => RxList<PatientModel>()).obs;
  RxList<PatientModel> listePatients = RxList();
  RxBool isPatientLastPage = false.obs;
  RxInt patientPage = 1.obs;
  Rx<PatientModel> selectPatient = PatientModel().obs;

  @override
  void onInit() {
    getPatientList();
    super.onInit();
  }

  Future<void> getPatientList({bool showloader = true}) async {
    if (showloader) {
      chargement(true);
    }
    await patientFuture(
      CoreServiceApis.getPatientsList(
        patientsList: listePatients,
        page: patientPage.value,
        clinicId: loginUserData.value.userRole.contains(EmployeeKeyConst.doctor) ? selectedAppClinic.value.id : null,
        lastPageCallBack: (p0) {
          isPatientLastPage(p0);
        },
      ),
    ).then((value) {}).catchError((e) {
      toast("Error: $e");
      log("getPatientsList err: $e");
    }).whenComplete(() => chargement(false));
  }
}
