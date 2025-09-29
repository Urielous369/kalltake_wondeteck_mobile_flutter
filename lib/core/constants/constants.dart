import 'package:flutter/material.dart';

const secondColor = Color.fromRGBO(52, 63, 86, 1.0);
const threeColor = Color.fromRGBO(30, 60, 87, 1);
const second26Color = Color.fromRGBO(52, 63, 86, 0.26);

const String defaultConfigKey = "defautlConfigKey";
String prefToken = "userToken";
String prefUser = "user";
String prefFirstTime = "first_time";
String prefUserExist = "user_exist";
String accessToken = "access_token";
String fcmToken = "fcm_token";
String prefFavoriteProducts = "favoriteProducts";
String prefProductsOnBasket = "carts";
String prefChooseWithoutLoginTypeAccount = "chooseWithoutLoginTypeAccount";

/// Authentication
const String strategy = "strategy";

/// User
const String firstname = "firstname";
const String lastname = "lastname";
const String adresse = "adresse";
const String birthday = "birthday";
const String phone_number = "phone_number";
const String message = "message";
const String role = "role";
const String email_address = "email_address";
const String referal_code = "referal_code";
const String password = "password";
const String code = "code";
const String code_pin = "code_pin";
const String identityId = "identity_id";
const String userId = "_id";

const String typeAccountClient = "customer";
const String typeAccountDeliverer = "deliverer";

const String typeCardCni = "cni";
const String typeCardPassport = "passport";

/// Product
const String products = "products";
const String productId = "_id";
const String productsIds = "_id[\$in][]";
const String productQuantity = "quantity";
const String getProductsLimit = "\$limit";
const String getProductsSkip = "\$skip";
const String getProductsVisibility = "visibility";
const String productName = "name";
const String productImage = "image";
const String productPrice = "price";
const String imageCropped = "image_cropped";

/// Product Category
const String category = "category";
const String categoryId = "_id";
const String categoryName = "name";

/// Merchant
const String merchant = "merchant";
const String merchantName = "name";
const String merchantLogo = "logo";
const String merchantEmail = "email";

/// Sector
const String sector = "sector";
const String sectorName = "name";
const String sectorDescription = "description";

/// Type Package
const String typesPackage = "type-packages";
const String deliveringPrice = "price_delivering";
const String typePackage = "type_package";
const String typePackageName = "name";
const String typePackageId = "_id";
const String pricePerKmForClient = "price_per_km_for_client";
const String pricePerKmForDelivery = "price_per_km_for_deliverer";

/// Map
const String latitude = "latitude";
const String longitude = "longitude";

/// Deliverer
const String deliverer = "deliverer";
const String identity = "identity";
const String cardTyp = "type_card";
const String cardNumber = "number_card";
const String cardFil = "file_card";
const String ifuNumber = "number_ifu";
const String ifuFil = "file_ifu";
const String residenceFil = "file_residence";
const String meAndCardFil = "file_me_and_card";
const String ray = "ray";

// ZP-447627

/// DeliveryMeans
const String travelTypeVehicule = "typeVehicule";
const String travelMeansModel = "model";
const String travelMeansMark = "mark";
const String travelMeansMatricule = "matricule";
const String travelMeansIsSelected = "selected";
const String travelMeansStatus = "status";
const String travelMeansPhotoComplet = "photo_complet";
const String travelMeansPhotoMatricule = "photo_matricule";


//String originUrl = "https://api.zpickupgroup.com/"; //online
String originUrl = "http://192.168.100.8:3000/";



String signUpWithPhoneUrl = originUrl + "users/register/phone_number";
String verifyCodeUrl = originUrl + "users/verify-code";
String completeRegistrationUrl = originUrl + "users/complete-registration";

String userLoginUrl = originUrl + "auth/login";
String getConnectedUserUrl = originUrl + "users/me";
String verifyPhoneUrl = originUrl + "users/verify-phone/send-code";
String resetPasswordUrl = originUrl + "users/reset-password";
String updateConnectedUserInfosUrl = originUrl + "users/complete-registration";
String becomeZemUrl = originUrl + "zems";
String updateTemporalZemDocumentsUrl = originUrl + "zems/update-temporal-documents";
String fetchZemForRaceUrl = originUrl + "races/available/zems";
String createRaceUrl = originUrl + "races";
String userRaceList = originUrl + "races";
String getAvailableRacesUrl = originUrl + "races/available/races";
String getUserRaceListUrl = originUrl + "races/user/races/list";
String getZemRaceListUrl = originUrl + "races/zem/races";
String raceHistoryUrl = originUrl + "race-history";
String raceLiveLocationUrl = raceHistoryUrl + "/live/locations";

// Compteur
String createCounterUrl = originUrl + "counter/create/";
String getZemCounterInfosUrl = originUrl + "counter/my-counter/";
String getCounterHistoryUrl = originUrl + "counter-history/";
String getRaceHistoryUrl = originUrl + "races/race-history/";
String paymentRechargeUrl = originUrl + "counter/payment/recharge/";
String buyKilometersByCounterUrl = originUrl + "counter/buy-kilometers/";

// Wallet
String getWalletBalanceUrl = originUrl + "wallet/balance/";
String getWalletHistoryUrl = originUrl + "wallet-history/";
String walletLinkUrl = originUrl + "wallet/";
String withdrawWalletUrl = originUrl + "wallet/withdraw/";
String absWalletBalanceUrl = originUrl + "wallet/ambassador/balance/";
String absWalletHistoryUrl = originUrl + "wallet-history/ambassador/";
String getWalletWithdrawInfoUrl = originUrl + "wallet/transactions/";

// Notification
String getUserNotificationUrl = originUrl + "notifications/";

// Config
String configsUrl = originUrl + "configs/";

// Users
String usersUrl = originUrl + "users/";

// Share
String shareStatsUrl = originUrl + "reference-history/referral-stats/";
String referralsListUrl = originUrl + "reference-history/referrer/";

// FAQ
String allFaqsUrl = originUrl + "faq/all-faq";
String faqSeedUrl = originUrl + "faq/";

// Default Notice
String allDefaultNotice = originUrl + "default-notice/all-default-notice";
String noticeZemUrl = originUrl + "notice-zem/";

// Message
String sendMessageUrl = originUrl + "message/send-to-zem";

// Delete account
String deleteAccountUrl = originUrl + "users/delete-account";

// Privacy policy
String privacyPolicyUrl = originUrl + "privacy-policy";

// Terms conditions
String termsConditionsUrl = originUrl + "terms-conditions";
// Send Audio Url
String sendMediaMessageUrl = originUrl + "discussions/upload";

// promotion history
String parrainageHistoryUrl = originUrl + "configs/parrainage-history";

// Chat
String discussionStatusUrl = originUrl + "discussions/status/";
String userDiscussionListUrl = originUrl + "discussions/user/";
String discussionMessageUrl = originUrl + "discussions/messages/";
String sendMessageToAdminUrl = originUrl + "discussions/message";
String createDiscussionUrl = originUrl + "discussions";

// Chat Zem-Client
String userZemClientDiscussionListUrl = originUrl + "discussion-zem-client/user-discussions";
String zemClientDiscussionMessageUrl = originUrl + "discussion-zem-client/messages/";
String sendMessageToZemClientUrl = originUrl + "discussion-zem-client/message";
String createZemClientDiscussionUrl = originUrl + "discussion-zem-client";
String sendMediaImageZemClientUrl = originUrl + "discussion-zem-client/upload/image";
String sendMediaVideoZemClientUrl = originUrl + "discussion-zem-client/upload/video";
String sendMediaAudioZemClientUrl = originUrl + "discussion-zem-client/upload/audio";

// create temporal zems
String createTemporalZemUrl = originUrl + "zems/create-temporary";
String checkTemporaryStatusUrl = originUrl + "zems/";

// Intram keys
String public_key =
    "6c711c0c70d6836ea92c1dbb0c120d5d085a8b769bbbd6bc510261273bfc9ff7";
String private_key =
    "tpk_3049cb4da74fb577d14f2b361650354c210f2e07a8d43b6bd2291a54f9500ec6";
String secret_key =
    "tsk_4ceadfd753e051ebf2a4458e0d66be591f0bee3b3963b5c985e98b02a51053e1";
String merchant_key = "67aa2c204c7a2f761f3ffc43";

// Intram keys
/*String public_key =
    "668a36547bf298c70ecbfc02b3e2efbb";
String private_key =
    "pk_a38116537d63bb1ca6072ed4962d937b";
String secret_key =
    "sk_66c68147e792c5d3d3104b5f2049a7c3";
String merchant_key = "67aa2c204c7a2f761f3ffc43";*/
bool pay_sandbox = true;



//Google key
String googleApiKey = "AIzaSyDX4MVyTaZuPq_c30dr7jKbIoFSjTzMo4Q";

String baseUrl = originUrl + "api/";
String urlUploadAdmin = originUrl + "api/";
String signInUrl = originUrl + "authentication/";
String validationUrl = originUrl + "user-validation-code/";
String forgetPasswordUrl = originUrl + "forget-password/";
String changePassword = forgetPasswordUrl + "6347de49ac0baab4189e4541/";
String updateUserInfoUrl = originUrl + "identity-user/";
String findAuthUserUrl = originUrl + "user-info/";
String getRecentProductUrl = originUrl + "recent-product-client";
String getCategoriesUrl = originUrl + "categories/";
String getProductsByCategoryUrl = originUrl + "recent-product-client/";
String typePackagesUrl = originUrl + "type-packages/";
String customerPricingDelivering = originUrl + "customer-pricing-delivering/";
String ordersUrl = originUrl + "orders/";
String sharePositionUrl = originUrl + "share-position/";
String identityUrl = originUrl + "identities/";
String delivererRegisterUrl = originUrl + "deliverer-register/";
String delivererUrl = originUrl + "deliverer/";
String delivererMeansOfTravelUrl = originUrl + "deliverer-means-of-travel/";
String typeVehiculeUrl = originUrl + "type-vehicules/";
String daysUrl = originUrl + "days/";
String timesUrl = originUrl + "times/";
String deliverTimingUrl = originUrl + "deliverer-choose-timing/";
String delivererOrderUrl = originUrl + "order-deliverer/";
String requestAcceptanceDeliveryUrl =
    originUrl + "order-request-acceptance-delivery/";
String orderMerchantUrl = originUrl + "order-merchant/";
String walletUrl = originUrl + "wallets";
String walletHistoricalUrl = originUrl + "wallet-historics";
