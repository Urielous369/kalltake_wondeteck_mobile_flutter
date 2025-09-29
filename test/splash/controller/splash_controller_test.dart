import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mockito/mockito.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/presentation/accueil_screen/controller/accueil_controller.dart';
import 'package:zpickup_mobile/presentation/splash_screen/controller/splash_controller.dart';

class MockUserSessionServiceInjected extends Mock
    implements UserSessionServiceInjected {}

class MockApiClient extends Mock implements ApiClient {}

class MockAccueilController extends Mock implements AccueilController {}

void main() {
  late SplashController splashController;
  late MockUserSessionServiceInjected mockUserSessionService;
  late MockApiClient mockApiClient;
  late MockAccueilController mockAccueilController;

  setUp(() {
    mockUserSessionService = MockUserSessionServiceInjected();
    mockApiClient = MockApiClient();
    mockAccueilController = MockAccueilController();

    Get.put<UserSessionServiceInjected>(mockUserSessionService);
    // Get.put<ApiClient>(mockApiClient);
    Get.put<AccueilController>(mockAccueilController);

    splashController = SplashController();
  });

  tearDown(() {
    Get.reset();
  });

  group('SplashController Tests', () {
    test('should initialize with default values', () {
      expect(splashController.splashModelObj.value, isNotNull);
      expect(splashController.userSessionServiceInjected,
          equals(mockUserSessionService));
    });

    test('findAuthUser should handle customer user type correctly', () async {
      
      final mockResponse = {
        'result': {
          'user_type': 'customer',
          '_id': '123',
          'profile_validation_status': 'validated',
        }
      };

      when(mockApiClient.getFromApi(any)).thenAnswer((_) async => mockResponse);

      await splashController.findAuthUser();

      verify(mockUserSessionService.user_exist.value = true);
      verify(mockUserSessionService.user_token_exist.value = true);
      verify(mockUserSessionService.user = mockResponse['result']);
      
    });

    test('findAuthUser should handle zem user type correctly', () async {
  
      final mockResponse = {
        'result': {
          'user_type': 'zem',
          '_id': '123',
          'profile_validation_status': 'validated'
        }
      };

      when(mockApiClient.getFromApi(any)).thenAnswer((_) async => mockResponse);

      await splashController.findAuthUser();

      verify(mockUserSessionService.user_exist.value = true);
      verify(mockUserSessionService.user_token_exist.value = true);
      verify(mockUserSessionService.user = mockResponse['result']);
    });

    test('findAuthUser should handle error response', () async {
      // Arrange
      final mockResponse = {
        'result': {
          'errors': ['Some error']
        }
      };

      when(mockApiClient.getFromApi(any)).thenAnswer((_) async => mockResponse);

      // Act
      await splashController.findAuthUser();

      // Assert
      verifyNever(mockUserSessionService.user_exist.value = true);
    });
  });
}
