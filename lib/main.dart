import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:billing/database/local/db_helper.dart';
import 'package:billing/screens/splash/splash_page.dart';
import 'package:billing/screens/home/add%20Customer%20and%20products/customer%20bloc/customer%20bloc.dart';
import 'package:billing/screens/home/add%20Customer%20and%20products/product%20bloc/product%20bloc.dart';
import 'package:billing/screens/login%20and%20signup/user%20bloc/user_bloc.dart';
import 'package:billing/screens/selector/quotation%20bloc/quotation%20bloc.dart';
import 'package:billing/screens/selector/invoice%20bloc/invoice%20bloc.dart';
import 'package:billing/screens/selector/purchase%20bloc/purchase%20bloc.dart';
import 'package:billing/screens/selector/proforma%20bloc/proforma%20bloc.dart';
import 'package:billing/screens/selector/delivery%20bloc/delivery%20bloc.dart';
import 'package:billing/screens/selector/reciept%20bloc/reciept%20bloc.dart';
import 'package:billing/screens/home/setting/business/business%20bloc/bussiness_bloc.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/quotation%20condition%20model/quotation_condition_bloc.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/invoice_condition_bloc/invoice_condition_bloc.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/purchase%20condition%20model/purchase_condition_bloc.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/proforma_condition_bloc/proforma_condition_bloc.dart';
import 'package:billing/screens/home/genral/terms%20and%20condition/delivery%20condition%20bloc/delivery_condition_bloc.dart';
import 'package:billing/screens/home/genral/genral_page.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  /// Lock orientation to portrait only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  /// Set global status bar style (black background, white icons)
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.black,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark, // for iOS
    ),
  );
  /// Initialize and run the app with Bloc + Provider setup
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CustomberBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => ProductBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => UserBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => QuotationBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => InvoiceBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => PurchaseBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => ProformaBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => DeliveryBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => RecieptBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => BusinessBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => QuotationConditionBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => InvoiceConditionBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => PurchaseConditionBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => ProformaConditionBloc(dbHelper: DbHelper.getInstance())),
        BlocProvider(create: (_) => DeliveryConditionBloc(dbHelper: DbHelper.getInstance())),
         ChangeNotifierProvider(create: (_) => GeneralState()),

      ],
      child: const MainApp(),
    ),
  );
}
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 784),
      minTextAdapt: true,
      splitScreenMode: false,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            /// Consistent AppBar & status bar styling for all screens
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.black,
              iconTheme: IconThemeData(color: Colors.white),
              systemOverlayStyle: SystemUiOverlayStyle(
                statusBarColor: Colors.black,
                statusBarIconBrightness: Brightness.light,
                statusBarBrightness: Brightness.dark,
              ),
            ),
          ),
          home: const SplashPageWrapper(),
        );
      },
    );
  }
}
class SplashPageWrapper extends StatelessWidget {
  const SplashPageWrapper({super.key});
  @override
  Widget build(BuildContext context) {
    /// Enforce status bar style on entry screen (like splash or home)
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
      ),
    );
    return  SplashPage(); /// Your existing splash page
  }
}
