class APIEndPoints {
  static const String appConfiguration = 'app-configuration';
  static const String aboutPages = 'page-list';

  // Authentification & Utilisateur
  static const String register = 'inscription';
  static const String socialLogin = 'social-login';
  static const String login = 'connexion';
  static const String logout = 'deconnexion';
  static const String changePassword = 'changer-mot-de-passe';
  static const String forgotPassword = 'mot-de-passe-oublie';
  static const String userDetail = 'user-detail';
  static const String updateProfile = 'update-profile';
  static const String deleteUserAccount = 'delete-account';
  static const String getNotification = 'notifications';
  static const String removeNotification = 'notifications/supprimer';
  static const String clearAllNotification = 'notifications/vider';

  // Tableau de bord
  static const String vendorDashboardList = 'tableau-de-bord';
  static const String receptionistDashboardList = 'receptionist-dashboard-list';
  static const String doctorDashboardList = 'tableau-de-bord';

  static const String getSystemService = 'get-system-service';
  static const String getServices = 'services';
  static const String getServiceDetail = 'services';
  static const String revenueDetails = 'medecin/revenus';

  static const String getDoctors = 'medecins';

  // Liste des rendez-vous
  static const String getAppointments = 'rendez-vous';
  static const String getEncounterList = 'consultations';
  static const String saveBooking = 'rendez-vous';
  static const String savePayment = 'save-payment';
  static const String bookingUpdate = 'rendez-vous';
  static const String updateStatus = 'rendez-vous/statut';

  // Détail rendez-vous
  static const String getAppointmentDetail = 'rendez-vous';

  // Avis
  static const String saveRating = 'avis';
  static const String getRating = 'avis';
  static const String deleteRating = 'delete-rating';

  // Vendeur/Clinique
  static const String updateClinicService = 'update-clinic-service';
  static const String deleteService = 'delete-service';
  static const String getCategoryList = 'get-category-list';
  static const String doctorCommissionList = 'doctor-commission-list';
  static const String addService = 'services';
  static const String getRequestList = 'get-request-service';
  static const String saveRequestService = 'save-request-service';
  static const String getReceptionistList = 'get-receptionists';
  static const String saveReceptionist = 'save-receptionist';

  // Cliniques
  static const String deleteClinic = 'delete-clinic';
  static const String updateClinic = 'cliniques';
  static const String saveClinic = 'cliniques';
  static const String getClinicGallery = 'get-clinic-gallery';
  static const String getClinics = 'cliniques';
  static const String getClinicListToRegister = 'cliniques';
  static const String getSpecializationList = 'specialization-list';
  static const String saveClinicSession = 'save-clinic-session';
  static const String clinicSessionList = 'clinic-session';
  static const String saveClinicGallery = 'save-clinic-gallery';
  static const String getClinicDetails = 'cliniques';

  // Patients
  static const String getPatientsList = 'patients';

  // Médicaments
  static const String getMedicineList = 'v1/medicine/list';

  // Paiements sortants
  static const String getDoctorPayoutHistory = 'paiements-sortants';

  // Médecins
  static const String updateDoctor = 'medecins';
  static const String saveDoctor = 'medecins';
  static const String deleteDoctor = 'delete-doctor';
  static const String deleteReceptionist = 'delete-receptionist';
  static const String saveSession = 'creneaux';
  static const String getDoctorSession = 'creneaux';
  static const String doctorDetails = 'medecins';
  static const String receptionistDetails = 'get-receptionist-details';
  static const String updateReceptionist = 'update-receptionist';
  static const String doctorSessionList = 'creneaux';
  static const String assignDoctor = 'assign-doctor';
  static const String assignDoctorService = 'assign-doctor-service';

  // Consultations
  static const String saveEncounter = 'consultations';
  static const String editEncounter = 'consultations';
  static const String deleteEncounter = 'delete-encounter';
  static const String getEncProblemObservations = 'encounter-dropdown-list';
  static const String getMedicalReport = 'consultations/rapport-medical';
  static const String deleteMedicalReport = 'delete-medical-report';
  static const String saveMedicalReport = 'consultations';
  static const String updateMedicalReport = 'consultations';
  static const String billingRecordDetail = 'billing-record-detail';
  static const String encounterDetail = 'consultations';
  static const String serviceDetail = 'services';
  static const String saveBillingDetails = 'save-billing-details';
  static const String saveBillingItems = 'save-billing-items';
  static const String deleteBillingItems = 'delete-billing-item';
  static const String encounterDashboardDetail = 'consultations';
  static const String saveEncounterDashboard = 'consultations';
  static const String getPrescription = 'consultations/ordonnances';
  static const String savePrescription = 'consultations/ordonnances';
  static const String updatePrescription = 'consultations/ordonnances';
  static const String deletePrescription = 'delete-prescription';
  static const String encounterInvoice = 'download-encounter-invoice';
  static const String downloadInvoice = 'download_invoice';
  static const String downloadPrescription = 'download-prescription';
  static const String saveBodychart = 'save-bodychart';
  static const String updateBodychart = 'update-bodychart';
  static const String deleteBodychart = 'delete-bodychart';
  static const String bodyChartDetails = 'bodychart-list';
  static const String getSOAP = 'get-soap';
  static const String saveSOAP = 'save-soap';

  // Adresses
  static const String countryList = 'country-list';
  static const String stateList = 'state-list';
  static const String cityList = 'city-list';

  // Créneaux horaires
  static const String getTimeSlots = 'creneaux';

  // Réservation pour un autre membre
  static const String otherMemberPatientList = 'other-members-list';
}
