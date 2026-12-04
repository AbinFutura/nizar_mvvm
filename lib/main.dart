import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/constants/api_endpoints.dart';
import 'package:mvvm_arc/core/network/dio_client.dart';
import 'package:mvvm_arc/features/address/model/address_model.dart';
import 'package:mvvm_arc/features/address/viewmodel/address_viewmodel.dart';
import 'package:mvvm_arc/features/products/repositories/product_repository.dart';
import 'package:mvvm_arc/features/products/services/product_service.dart';
import 'package:mvvm_arc/features/products/viewmodel/product_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

import 'package:mvvm_arc/app.dart';

import 'core/constants/storage_keys.dart';
import 'core/services/storage_service.dart';
import 'core/services/hive_service.dart';

import 'features/settings/viewmodel/theme_view_model.dart';
import 'features/address/repositories/address_repository.dart';


Future<void> main() async {
  
  WidgetsFlutterBinding.ensureInitialized();

  // Hive initialization
  await Hive.initFlutter();

  Hive.registerAdapter(AddressModelAdapter());

  final addressBox = await Hive.openBox<AddressModel>(
    StorageKeys.addressesBox,
  );

  // Existing theme configuration
  final storageService = StorageService();
  final themeVM = ThemeViewModel(storageService);
  await themeVM.loadTheme();

  runApp(
    MultiProvider(
      providers: [
        // Theme Provider
        ChangeNotifierProvider<ThemeViewModel>.value(
          value: themeVM,
        ),

        // Hive Service Provider
        Provider<HiveService<AddressModel>>(
          create: (_) => HiveService(addressBox),
        ),

        // Address Repository Provider
        Provider<AddressRepository>(
          create: (context) => AddressRepository(
            context.read<HiveService<AddressModel>>(),
          ),
        ),

        // Address ViewModel Provider
        ChangeNotifierProvider<AddressViewmodel>(
          create: (context) => AddressViewmodel(
            context.read<AddressRepository>(),
          ),
        ),


        Provider<DioClient>(create: (context)=>DioClient(baseUrl: ApiEndpoints.notebaseUrl)),

        Provider<ProductService>(create: (conttext)=>ProductService(conttext.read<DioClient>())),
        Provider<ProductRepository>(create: (conttext)=>ProductRepository(conttext.read<ProductService>())),

        ChangeNotifierProvider<ProductViewModel>(create: (context)=>
        ProductViewModel(context.read<ProductRepository>())
        )

      ],
      child: MyApp(),
    ),
  );
}