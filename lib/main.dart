import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/theme/app_theme.dart';
import 'data/models/category.dart';
import 'data/models/meal.dart';
import 'data/models/filter.dart';
import 'data/repositories/meal_repository.dart';
import 'presentation/blocs/categories/categories_bloc.dart';
import 'presentation/blocs/favorites/favorites_bloc.dart';
import 'presentation/blocs/filter/filter_bloc.dart';
import 'presentation/blocs/filter/filter_event.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/pages/filter_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(CategoryAdapter());
  Hive.registerAdapter(ComplexityAdapter());
  Hive.registerAdapter(AffordabilityAdapter());
  Hive.registerAdapter(MealAdapter());
  Hive.registerAdapter(FilterAdapter());
  final mealRepository = MealRepository();
  await mealRepository.init();

  runApp(MyApp(mealRepository: mealRepository));
}

class MyApp extends StatelessWidget {
  final MealRepository mealRepository;

  const MyApp({super.key, required this.mealRepository});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [RepositoryProvider.value(value: mealRepository)],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                CategoriesBloc(mealRepository: context.read<MealRepository>()),
          ),
          BlocProvider(
            create: (context) =>
                FavoritesBloc(mealRepository: context.read<MealRepository>()),
          ),
          BlocProvider(
            create: (context) =>
                FilterBloc(mealRepository: context.read<MealRepository>())
                  ..add(LoadFilter()),
          ),
        ],
        child: MaterialApp(
          title: 'Food Items App',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          home: const HomePage(),
          routes: {'/filter': (context) => const FilterPage()},
        ),
      ),
    );
  }
}
