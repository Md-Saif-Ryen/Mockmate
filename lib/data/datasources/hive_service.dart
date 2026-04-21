// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:mockmate/data/models/user_model.dart' hide EducationAdapter;
// import 'package:mockmate/data/models/question_model.dart';
// import 'package:mockmate/data/models/education_model.dart';
//
// class HiveService {
//   static bool _initialized = false;
//
//   static Future<void> init() async {
//     if (_initialized) return;
//
//     await Hive.initFlutter();
//
//     /// Register adapters with unique IDs
//     _registerAdapter(0, UserModelAdapter());      // UserModel
//     _registerAdapter(1, EducationAdapter());      // Education
//     _registerAdapter(2, QuestionModelAdapter());  // QuestionModel (updated)
//     // _registerAdapter(3, UserProfileAdapter());    // UserProfile (updated)
//
//
//     /// 🔥 SAFE BOX OPENING
//     await Future.wait([
//       _openBox<UserModel>('userBox'),
//       _openBox<QuestionModel>('questionBox'),
//       _openBox('settingsBox'),
//     ]);
//
//     /// 🔥 Lazy (heavy data)
//     await Future.wait([
//       _openLazyBox('sessionBox'),
//       _openLazyBox('cacheBox'),
//     ]);
//
//     _initialized = true;
//   }
//
//   static void _registerAdapter(int id, TypeAdapter adapter) {
//     if (!Hive.isAdapterRegistered(id)) {
//       Hive.registerAdapter(adapter);
//     }
//   }
//
//   static Future<void> _openBox<T>(String name) async {
//     if (!Hive.isBoxOpen(name)) {
//       await Hive.openBox<T>(name);
//     }
//   }
//
//   static Future<void> _openLazyBox(String name) async {
//     if (!Hive.isBoxOpen(name)) {
//       await Hive.openLazyBox(name);
//     }
//   }
//
//   /// 🔥 OPTIONAL (app close)
//   static Future<void> dispose() async {
//     if (Hive.isBoxOpen('userBox')) {
//       await Hive.close();
//     }
//   }
// }

// lib/data/datasources/hive_service.dart

import 'package:hive_flutter/hive_flutter.dart';
import 'package:mockmate/data/models/user_model.dart';
import 'package:mockmate/data/models/question_model.dart';
import 'package:mockmate/data/models/education_model.dart';
import 'package:mockmate/data/models/user_profile.dart';
import 'package:mockmate/data/models/execution_result.dart';

class HiveService {
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;

    await Hive.initFlutter();

    /// 🔥 REGISTER ALL ADAPTERS (IN CORRECT ORDER BY TYPEID)

    // TypeId 0 - UserModel
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(UserModelAdapter());
      print('✅ Registered UserModelAdapter (typeId: 0)');
    }

    // TypeId 1 - Education
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(EducationAdapter());
      print('✅ Registered EducationAdapter (typeId: 1)');
    }

    // TypeId 2 - QuestionModel
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(QuestionModelAdapter());
      print('✅ Registered QuestionModelAdapter (typeId: 2)');
    }

    // TypeId 3 - McqData
    if (!Hive.isAdapterRegistered(3)) {
      Hive.registerAdapter(McqDataAdapter());
      print('✅ Registered McqDataAdapter (typeId: 3)');
    }

    // TypeId 4 - SubjectiveData
    if (!Hive.isAdapterRegistered(4)) {
      Hive.registerAdapter(SubjectiveDataAdapter());
      print('✅ Registered SubjectiveDataAdapter (typeId: 4)');
    }

    // TypeId 5 - DsaData
    if (!Hive.isAdapterRegistered(5)) {
      Hive.registerAdapter(DsaDataAdapter());
      print('✅ Registered DsaDataAdapter (typeId: 5)');
    }

    // TypeId 6 - SolutionApproach
    if (!Hive.isAdapterRegistered(6)) {
      Hive.registerAdapter(SolutionApproachAdapter());
      print('✅ Registered SolutionApproachAdapter (typeId: 6)');
    }

    // TypeId 7 - TestCase
    if (!Hive.isAdapterRegistered(7)) {
      Hive.registerAdapter(TestCaseAdapter());
      print('✅ Registered TestCaseAdapter (typeId: 7)');
    }

    // TypeId 8 - QuestionType (Enum)
    if (!Hive.isAdapterRegistered(8)) {
      Hive.registerAdapter(QuestionTypeAdapter());
      print('✅ Registered QuestionTypeAdapter (typeId: 8)');
    }

    // TypeId 9 - ExecutionResult
    if (!Hive.isAdapterRegistered(9)) {
      Hive.registerAdapter(ExecutionResultAdapter());
      print('✅ Registered ExecutionResultAdapter (typeId: 9)');
    }

    // TypeId 100 - UserProfile
    if (!Hive.isAdapterRegistered(100)) {
      Hive.registerAdapter(UserProfileAdapter());
      print('✅ Registered UserProfileAdapter (typeId: 100)');
    }

    /// 🔥 OPEN BOXES
    await Future.wait([
      Hive.openBox<UserModel>('userBox'),
      Hive.openBox<QuestionModel>('questionBox'),
      Hive.openBox<ExecutionResult>('executionBox'),  // New box for results
      Hive.openBox<UserProfile>('profileBox'),        // New box for profiles
      Hive.openBox('settingsBox'),
    ]);

    /// 🔥 Lazy (heavy data)
    await Future.wait([
      Hive.openLazyBox('sessionBox'),
      Hive.openLazyBox('cacheBox'),
    ]);

    _initialized = true;

    print('\n🎉 Hive Service initialized successfully!');
    print('📊 Registered TypeIds: 0,1,2,3,4,5,6,7,8,9,100');
    print('📦 Open Boxes: userBox, questionBox, executionBox, profileBox, settingsBox');
  }

  /// 🔹 HELPERS
  static Box<UserModel> get userBox => Hive.box<UserModel>('userBox');
  static Box<QuestionModel> get questionBox => Hive.box<QuestionModel>('questionBox');
  static Box<ExecutionResult> get executionBox => Hive.box<ExecutionResult>('executionBox');
  static Box<UserProfile> get profileBox => Hive.box<UserProfile>('profileBox');
  static Box get settingsBox => Hive.box('settingsBox');

  /// 🔹 CLEAR ALL DATA (Use carefully!)
  static Future<void> clearAllData() async {
    await userBox.clear();
    await questionBox.clear();
    await executionBox.clear();
    await profileBox.clear();
    await settingsBox.clear();
    print('🗑️ All boxes cleared');
  }

  /// 🔹 DELETE BOXES FROM DISK
  static Future<void> deleteAllBoxes() async {
    await Hive.deleteBoxFromDisk('userBox');
    await Hive.deleteBoxFromDisk('questionBox');
    await Hive.deleteBoxFromDisk('executionBox');
    await Hive.deleteBoxFromDisk('profileBox');
    await Hive.deleteBoxFromDisk('settingsBox');
    await Hive.deleteBoxFromDisk('sessionBox');
    await Hive.deleteBoxFromDisk('cacheBox');
    print('🗑️ All boxes deleted from disk');
  }

  static Future<void> dispose() async {
    await Hive.close();
    _initialized = false;
  }
}

// import 'package:hive_flutter/hive_flutter.dart';
// import 'package:mockmate/data/models/user_model.dart';
// import 'package:mockmate/data/models/question_model.dart';
// import 'package:mockmate/data/models/education_model.dart';
// import 'package:mockmate/data/models/user_profile.dart';
//
// class HiveService {
//   static bool _initialized = false;
//
//   static Future<void> init() async {
//     if (_initialized) return;
//
//     await Hive.initFlutter();
//
//     /// 🔥 Register adapters with EXPLICIT GENERIC TYPES
//     Hive.registerAdapter<UserModel>(UserModelAdapter());
//     Hive.registerAdapter<Education>(EducationAdapter());
//     Hive.registerAdapter<QuestionModel>(QuestionModelAdapter());
//     // Hive.registerAdapter<UserProfile>(UserProfileAdapter());
//
//     /// 🔥 Open boxes with proper types
//     await Future.wait([
//       Hive.openBox<UserModel>('userBox'),
//       Hive.openBox<QuestionModel>('questionBox'),
//       Hive.openBox<Education>('educationBox'),  // Separate box for Education
//       Hive.openBox<UserProfile>('profileBox'),
//       Hive.openBox('settingsBox'),  // For dynamic/settings data
//     ]);
//
//     /// 🔥 Lazy boxes for heavy data
//     await Future.wait([
//       Hive.openLazyBox('sessionBox'),
//       Hive.openLazyBox('cacheBox'),
//     ]);
//
//     _initialized = true;
//   }
//
//   /// Optional: Helper to get boxes
//   static Box<UserModel> get userBox => Hive.box<UserModel>('userBox');
//   static Box<QuestionModel> get questionBox => Hive.box<QuestionModel>('questionBox');
//   static Box<Education> get educationBox => Hive.box<Education>('educationBox');
//   static Box<UserProfile> get profileBox => Hive.box<UserProfile>('profileBox');
//   static Box get settingsBox => Hive.box('settingsBox');
//   static LazyBox get sessionBox => Hive.lazyBox('sessionBox');
//   static LazyBox get cacheBox => Hive.lazyBox('cacheBox');
//
//   static Future<void> dispose() async {
//     await Hive.close();
//   }
// }
