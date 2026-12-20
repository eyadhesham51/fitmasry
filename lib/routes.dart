import 'package:flutter/material.dart';

import 'core/app_state.dart';
import 'core/theme.dart';
import 'core/widgets.dart';
import 'screens/additions/additions_screens.dart';
import 'screens/coaching/coaching_screens.dart';
import 'screens/core/goal_screen.dart';
import 'screens/core/main_shell.dart';
import 'screens/core/welcome_screen.dart';
import 'screens/diet/diet_chat_screen.dart';
import 'screens/diet/diet_screens.dart';
import 'screens/diet/food_detail_screen.dart';
import 'screens/progress/progress_screens.dart';
import 'screens/setup/auth_screens.dart';
import 'screens/setup/setup_screens.dart';
import 'screens/workout/weekly_plan_screen.dart';
import 'screens/workout/workout_screens.dart';

/// Route names for every screen in the Figma file.
abstract final class Routes {
  // Core
  static const welcome = '/';
  static const goal = '/goal';
  static const home = '/home';
  static const weeklyPlan = '/workout/weekly-plan';
  static const foodDetail = '/nutrition/food';
  // Setup
  static const signUp = '/sign-up';
  static const verifyPhone = '/verify-phone';
  static const logIn = '/log-in';
  static const setupAbout = '/setup/about';
  static const setupBody = '/setup/body';
  static const setupInBody = '/setup/inbody';
  static const setupLifestyle = '/setup/lifestyle';
  static const setupTraining = '/setup/training';
  static const setupFood = '/setup/food';
  static const setupHealth = '/setup/health';
  static const buildingPlan = '/setup/building';
  static const results = '/setup/results';
  // Diet
  static const dietPlan = '/diet/plan';
  static const mealDetail = '/diet/meal';
  static const swapMeal = '/diet/swap';
  static const dietChat = '/diet/chat';
  static const ramadanPlan = '/diet/ramadan';
  // Workout
  static const workoutSplit = '/workout/split';
  static const weeklySchedule = '/workout/schedule';
  static const workoutDay = '/workout/day';
  static const exerciseDetail = '/workout/exercise';
  static const activeWorkout = '/workout/active';
  static const workoutComplete = '/workout/complete';
  // Coaching
  static const coachingIntro = '/coach/intro';
  static const coachList = '/coach/list';
  static const coachProfile = '/coach/profile';
  static const coachingPlans = '/coach/plans';
  static const checkout = '/coach/checkout';
  static const subscriptionSuccess = '/coach/success';
  static const coachChat = '/coach/chat';
  static const applyCoach = '/coach/apply';
  // Progress
  static const progress = '/progress';
  static const weeklyCheckIn = '/progress/check-in';
  static const photosInBody = '/progress/photos';
  // Additions
  static const logFood = '/log/food';
  static const addPortion = '/log/portion';
  static const todaysLog = '/log/today';
  static const injurySafe = '/workout/injury-safe';
  static const reminders = '/reminders';
  static const aiSafety = '/diet/chat/safety';
  static const healthResult = '/setup/health/result';
  static const ramadanStarts = '/ramadan/starts';
  static const ramadanEnded = '/ramadan/ended';
}

final Map<String, WidgetBuilder> appRoutes = {
  Routes.welcome: (_) => const WelcomeScreen(),
  Routes.goal: (_) => const GoalScreen(),
  Routes.home: (_) => const MainShell(),
  Routes.weeklyPlan: (_) => const WeeklyPlanScreen(),
  Routes.foodDetail: (_) => const FoodDetailScreen(),
  Routes.signUp: (_) => const SignUpScreen(),
  Routes.verifyPhone: (_) => const VerifyPhoneScreen(),
  Routes.logIn: (_) => const LogInScreen(),
  Routes.setupAbout: (_) => const SetupAboutScreen(),
  Routes.setupBody: (_) => const SetupBodyScreen(),
  Routes.setupInBody: (_) => const SetupInBodyScreen(),
  Routes.setupLifestyle: (_) => const SetupLifestyleScreen(),
  Routes.setupTraining: (_) => const SetupTrainingScreen(),
  Routes.setupFood: (_) => const SetupFoodScreen(),
  Routes.setupHealth: (_) => const SetupHealthScreen(),
  Routes.buildingPlan: (_) => const BuildingPlanScreen(),
  Routes.results: (_) => const ResultsScreen(),
  Routes.dietPlan: (_) => const DietPlanScreen(),
  Routes.mealDetail: (_) => const MealDetailScreen(),
  Routes.swapMeal: (_) => const SwapMealScreen(),
  Routes.dietChat: (_) => const DietChatScreen(),
  Routes.aiSafety: (_) => const DietChatScreen(),
  Routes.ramadanPlan: (_) => const RamadanPlanScreen(),
  Routes.ramadanStarts: (_) => const RamadanStartsScreen(),
  Routes.ramadanEnded: (_) => const RamadanEndedScreen(),
  Routes.workoutSplit: (_) => const WorkoutSplitScreen(),
  Routes.weeklySchedule: (_) => const WeeklyScheduleScreen(),
  Routes.workoutDay: (_) => const WorkoutDayScreen(),
  Routes.exerciseDetail: (_) => const ExerciseDetailScreen(),
  Routes.activeWorkout: (_) => const ActiveWorkoutScreen(),
  Routes.workoutComplete: (_) => const WorkoutCompleteScreen(),
  Routes.injurySafe: (_) => const InjurySafePlanScreen(),
  Routes.coachingIntro: (_) => const CoachingIntroScreen(),
  Routes.coachList: (_) => const CoachListScreen(),
  Routes.coachProfile: (_) => const CoachProfileScreen(),
  Routes.coachingPlans: (_) => const CoachingPlansScreen(),
  Routes.checkout: (_) => const CheckoutScreen(),
  Routes.subscriptionSuccess: (_) => const SubscriptionSuccessScreen(),
  Routes.coachChat: (_) => const CoachChatScreen(),
  Routes.applyCoach: (_) => const ApplyCoachScreen(),
  Routes.progress: (_) => const ProgressScreen(),
  Routes.weeklyCheckIn: (_) => const WeeklyCheckInScreen(),
  Routes.photosInBody: (_) => const PhotosInBodyScreen(),
  Routes.logFood: (_) => const LogFoodScreen(),
  Routes.addPortion: (_) => const AddPortionScreen(),
  Routes.todaysLog: (_) => const TodaysLogScreen(),
  Routes.reminders: (_) => const RemindersScreen(),
  Routes.healthResult: (_) => const HealthResultScreen(),
};

/// Fallback for screens not built yet, so navigation never crashes.
Route<dynamic> unknownRoute(RouteSettings settings) => MaterialPageRoute(
  settings: settings,
  builder: (context) => ScreenScaffold(
    header: const TitleBar(''),
    children: [
      const SizedBox(height: 120),
      Center(child: Text('Coming soon'.tr(context), style: AppText.h2)),
      Center(
        child: Text(
          settings.name ?? '',
          style: AppText.caption.copyWith(color: AppColors.textSecondary),
        ),
      ),
    ],
  ),
);
