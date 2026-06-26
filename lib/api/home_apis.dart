import '../network/network_utils.dart';
import '../screens/accueil/model/revenue_resp.dart';
import '../utils/api_end_points.dart';
import '../screens/accueil/model/dashboard_res_modele.dart';
import '../utils/app_common.dart';
import '../utils/constants.dart';

class HomeServiceApis {
  static Future<DashboardRes> getDashboard() async {
    if (loginUserData.value.userRole.contains(EmployeeKeyConst.vendor)) {
      return DashboardRes.fromJson(await handleResponse(await buildHttpResponse(APIEndPoints.vendorDashboardList)));
    } else if (loginUserData.value.userRole.contains(EmployeeKeyConst.doctor)) {
      return DashboardRes.fromJson(await handleResponse(await buildHttpResponse("${APIEndPoints.doctorDashboardList}?clinic_id=${selectedAppClinic.value.id}")));
    } else {
      return DashboardRes.fromJson(await handleResponse(await buildHttpResponse(APIEndPoints.receptionistDashboardList)));
    }
  }

  static Future<RevenueResp> getRevenue() async {
    return RevenueResp.fromJson(await handleResponse(await buildHttpResponse(APIEndPoints.revenueDetails)));
  }
}
