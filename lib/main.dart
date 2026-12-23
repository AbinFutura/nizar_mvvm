import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/network/interceptors/auth_interceptor.dart';
import 'package:mvvm_arc/features/address/model/address_model.dart';
import 'package:mvvm_arc/features/auth/viemodels/auth_view_model.dart';
import 'package:mvvm_arc/features/notes/repositories/note_repository.dart';
import 'package:mvvm_arc/features/notes/services/note_service.dart';
import 'package:mvvm_arc/features/notes/viemodels/note_viewmodel.dart';
import 'package:mvvm_arc/features/products/viewmodel/product_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import 'app.dart';

import 'core/constants/api_endpoints.dart';
import 'core/services/storage_service.dart';

import 'core/services/secure_storage_service.dart';
import 'core/network/dio_client.dart';

// THEME
import 'features/settings/viewmodel/theme_view_model.dart';

// ADDRESS

// PRODUCTS
import 'features/products/services/product_service.dart';
import 'features/products/repositories/product_repository.dart';

// AUTHENTICATION
import 'features/auth/services/auth_service.dart';
import 'features/auth/repositories/auth_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // EXISTING HIVE INITIALIZATION
  await Hive.initFlutter();

  Hive.registerAdapter(AddressModelAdapter());

  // final addressBox = await Hive.openBox<AddressModel>(
  //   StorageKeys.addressesBox,
  // );

  // EXISTING THEME CONFIGURATION
  final storageService = StorageService();

  final themeVM = ThemeViewModel(storageService);

  await themeVM.loadTheme();

  runApp(
    MultiProvider(
      providers: [
        // THEME
        ChangeNotifierProvider<ThemeViewModel>.value(value: themeVM),

        // // HIVE
        // Provider<HiveService<AddressModel>>(
        //   create: (_) => HiveService(addressBox),
        // ),

        // // ADDRESS REPOSITORY
        // Provider<AddressRepository>(
        //   create: (context) => AddressRepository(
        //     context.read<HiveService<AddressModel>>(),
        //   ),
        // ),

        // // ADDRESS VIEWMODEL
        // ChangeNotifierProvider<AddressViewModel>(
        //   create: (context) => AddressViewModel(
        //     context.read<AddressRepository>(),
        //   ),
        // ),

        // PRODUCT DIO CLIENT
        Provider<DioClient>(
          create: (_) => DioClient(baseUrl: ApiEndpoints.baseUrl),
        ),

        // PRODUCT SERVICE
        Provider<ProductService>(
          create: (context) => ProductService(context.read<DioClient>()),
        ),

        // PRODUCT REPOSITORY
        Provider<ProductRepository>(
          create: (context) =>
              ProductRepository(context.read<ProductService>()),
        ),

        // PRODUCT VIEWMODEL
        ChangeNotifierProvider<ProductViewModel>(
          create: (context) =>
              ProductViewModel(context.read<ProductRepository>()),
        ),

        // ===========================
        // NEW AUTHENTICATION PROVIDERS
        // ===========================
        Provider<SecureStorageService>(create: (_) => SecureStorageService()),

        Provider<AuthService>(
          create: (_) =>
              AuthService(DioClient(baseUrl: ApiEndpoints.notebaseUrl)),
        ),

        Provider<AuthRepository>(
          create: (context) => AuthRepository(
            context.read<AuthService>(),
            context.read<SecureStorageService>(),
          ),
        ),

        ChangeNotifierProvider<AuthViewModel>(
          lazy: false,
          create: (context) => AuthViewModel(context.read<AuthRepository>()),
        ),

        Provider<NoteService>(
          create: (context) {
            final dioClient = DioClient(baseUrl: ApiEndpoints.notebaseUrl);
            dioClient.dio.interceptors.add(
              AuthInterceptor(dioClient.dio, context.read<AuthViewModel>()),
            );
            return NoteService(dioClient);
          },
        ),

        Provider<NoteRepository>(create: (context)=> NoteRepository(context.read<NoteService>())),
        Provider<NoteViewmodel>(create: (context)=> NoteViewmodel(context.read<NoteRepository>()))
      ],

      child: MyApp(),
    ),
  );
}
