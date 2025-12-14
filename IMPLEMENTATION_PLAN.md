# Dream Companion - Interactive AI Companion Implementation Plan

## Project Overview

Building a revolutionary mobile app: an AI companion with a floating, touch-reactive monkey character that provides emotional support, monitors user behavior, and responds intelligently using Gemini/Claude AI.

**Tech Stack:**
- Flutter 3.35.7 / Dart 3.9.2
- Android 8.0+ (API 26+)
- Rive animations with state machines
- Gemini API (primary), Claude (future)
- Clean Architecture pattern
- Kotlin native plugins for Android system integration

---

## Implementation Phases

### Phase 1: Project Foundation & Setup

**Goal:** Initialize Flutter project with complete Clean Architecture structure and all dependencies.

**Tasks:**

1. **Initialize Flutter Project**
   ```bash
   cd /home/mani/dream
   flutter create --org com.aicompanion --project-name dream_companion .
   ```

2. **Update [pubspec.yaml](pubspec.yaml)**
   - Add all dependencies (see detailed list below)
   - State management: `flutter_bloc`, `equatable`
   - DI: `get_it`, `injectable`
   - Network: `http`, `dio`, `google_generative_ai`
   - Animation: `rive`
   - Storage: `shared_preferences`, `hive`
   - Permissions: `permission_handler`
   - Utilities: `rxdart`, `dartz`, `logger`

3. **Create Complete Folder Structure**
   ```
   lib/
   ├── main.dart
   ├── injection_container.dart
   ├── core/
   │   ├── constants/
   │   │   ├── app_constants.dart
   │   │   ├── animation_constants.dart
   │   │   └── api_constants.dart
   │   ├── error/
   │   │   ├── failures.dart
   │   │   └── exceptions.dart
   │   ├── network/
   │   │   └── network_info.dart
   │   ├── platform/
   │   │   ├── platform_channels.dart
   │   │   └── permission_handler.dart
   │   └── utils/
   │       ├── logger.dart
   │       └── extensions.dart
   ├── features/
   │   └── companion/
   │       ├── data/
   │       │   ├── datasources/
   │       │   ├── models/
   │       │   └── repositories/
   │       ├── domain/
   │       │   ├── entities/
   │       │   ├── repositories/
   │       │   └── usecases/
   │       └── presentation/
   │           ├── bloc/
   │           ├── widgets/
   │           └── pages/
   ```

4. **Create Core Utilities**
   - [lib/core/utils/logger.dart](lib/core/utils/logger.dart) - Centralized logging
   - [lib/core/constants/api_constants.dart](lib/core/constants/api_constants.dart) - API keys, endpoints
   - [lib/core/error/failures.dart](lib/core/error/failures.dart) - Error handling types
   - [lib/core/platform/platform_channels.dart](lib/core/platform/platform_channels.dart) - Channel name constants

**Critical Files:**
- [pubspec.yaml](pubspec.yaml)
- [lib/core/platform/platform_channels.dart](lib/core/platform/platform_channels.dart)
- [lib/injection_container.dart](lib/injection_container.dart)

---

### Phase 2: Android Platform Integration

**Goal:** Set up all Android native plugins with platform channels for system-wide overlay, accessibility, usage stats, notifications, and battery monitoring.

**Tasks:**

1. **Configure Android Manifest**
   - File: [android/app/src/main/AndroidManifest.xml](android/app/src/main/AndroidManifest.xml)
   - Add permissions:
     - `SYSTEM_ALERT_WINDOW` (overlay)
     - `PACKAGE_USAGE_STATS`
     - `BIND_NOTIFICATION_LISTENER_SERVICE`
     - `BIND_ACCESSIBILITY_SERVICE`
   - Register services:
     - OverlayService
     - CompanionAccessibilityService
     - CompanionNotificationListenerService

2. **Implement MainActivity.kt**
   - File: [android/app/src/main/kotlin/com/aicompanion/dream_companion/MainActivity.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/MainActivity.kt)
   - Initialize all plugins
   - Register method channels

3. **Implement Overlay Plugin & Service**
   - [android/.../plugins/OverlayPlugin.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/plugins/OverlayPlugin.kt)
   - [android/.../services/OverlayService.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/services/OverlayService.kt)
   - [android/.../views/OverlayView.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/views/OverlayView.kt)
   - Methods: `showOverlay`, `hideOverlay`, `updatePosition`, `canDrawOverlays`

4. **Implement Accessibility Plugin**
   - [android/.../plugins/AccessibilityPlugin.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/plugins/AccessibilityPlugin.kt)
   - [android/.../services/CompanionAccessibilityService.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/services/CompanionAccessibilityService.kt)
   - Methods: `isAccessibilityEnabled`, `requestAccessibilityPermission`, `getScreenContent`

5. **Implement Usage Stats Plugin**
   - [android/.../plugins/UsageStatsPlugin.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/plugins/UsageStatsPlugin.kt)
   - Methods: `getAppUsageStats`, `getDailyUsageStats`, `isUsageStatsEnabled`

6. **Implement Notification & Battery Plugins**
   - [android/.../plugins/NotificationPlugin.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/plugins/NotificationPlugin.kt)
   - [android/.../plugins/BatteryPlugin.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/plugins/BatteryPlugin.kt)

7. **Create Flutter Platform Channel Wrappers**
   - [lib/core/platform/permission_handler.dart](lib/core/platform/permission_handler.dart)
   - Wrap platform channels for easy Dart usage

**Critical Files:**
- [android/app/src/main/AndroidManifest.xml](android/app/src/main/AndroidManifest.xml)
- [android/.../services/OverlayService.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/services/OverlayService.kt)
- [android/.../plugins/OverlayPlugin.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/plugins/OverlayPlugin.kt)

---

### Phase 3: Domain Layer - Entities & Repositories

**Goal:** Define core business entities and repository interfaces (no implementation yet).

**Tasks:**

1. **Create Emotion State Entity**
   - File: [lib/features/companion/domain/entities/emotion_state.dart](lib/features/companion/domain/entities/emotion_state.dart)
   - Enum: `idle, happy, sad, excited, warning, playful, sleepy, concerned`
   - Properties: `type`, `intensity`, `duration`
   - Method: `toRiveStateName()`

2. **Create Touch Event Entity**
   - File: [lib/features/companion/domain/entities/touch_event.dart](lib/features/companion/domain/entities/touch_event.dart)
   - Types: `tap, doubleTap, longPress, drag, swipe, pinch, rotate, pattern`
   - Zones: `head, belly, leftArm, rightArm, leftLeg, rightLeg, tail`
   - Properties: `type`, `zone`, `position`, `velocity`, `scale`

3. **Create System State Entity**
   - File: [lib/features/companion/domain/entities/system_state.dart](lib/features/companion/domain/entities/system_state.dart)
   - Properties: `batteryLevel`, `isCharging`, `currentApp`, `screenOnTime`, `mostUsedAppToday`

4. **Create AI Response Entity**
   - File: [lib/features/companion/domain/entities/ai_response.dart](lib/features/companion/domain/entities/ai_response.dart)
   - Properties: `text`, `suggestedEmotion`, `actionSuggestion`, `metadata`

5. **Define Repository Interfaces**
   - [lib/features/companion/domain/repositories/ai_repository.dart](lib/features/companion/domain/repositories/ai_repository.dart)
     - Methods: `sendMessage`, `analyzeSystemState`, `getContextualSuggestion`, `streamResponse`
   - [lib/features/companion/domain/repositories/system_monitor_repository.dart](lib/features/companion/domain/repositories/system_monitor_repository.dart)
     - Methods: `getSystemState`, `monitorSystemState` (stream)

**Critical Files:**
- [lib/features/companion/domain/entities/emotion_state.dart](lib/features/companion/domain/entities/emotion_state.dart)
- [lib/features/companion/domain/entities/touch_event.dart](lib/features/companion/domain/entities/touch_event.dart)
- [lib/features/companion/domain/repositories/ai_repository.dart](lib/features/companion/domain/repositories/ai_repository.dart)

---

### Phase 4: AI Integration - Gemini Provider

**Goal:** Implement swappable AI provider pattern with Gemini as primary implementation.

**Tasks:**

1. **Create AI Remote Data Source Interface**
   - File: [lib/features/companion/data/datasources/ai_remote_data_source.dart](lib/features/companion/data/datasources/ai_remote_data_source.dart)
   - Abstract methods for AI providers to implement

2. **Implement Gemini Data Source**
   - File: [lib/features/companion/data/datasources/gemini_data_source.dart](lib/features/companion/data/datasources/gemini_data_source.dart)
   - Use `google_generative_ai` package
   - Model: `gemini-2.0-flash-exp`
   - System prompt: Define companion personality
   - Parse JSON responses: `{text, emotion, action}`

3. **Create AI Response Model**
   - File: [lib/features/companion/data/models/ai_response_model.dart](lib/features/companion/data/models/ai_response_model.dart)
   - Implement `fromJson` and `toEntity` methods
   - Map emotion strings to `EmotionType` enum

4. **Implement AI Repository**
   - File: [lib/features/companion/data/repositories/ai_repository_impl.dart](lib/features/companion/data/repositories/ai_repository_impl.dart)
   - Inject `AIRemoteDataSource` (strategy pattern)
   - Use `dartz` for `Either<Failure, Success>` pattern
   - Handle network errors, API exceptions

5. **Create Use Cases**
   - [lib/features/companion/domain/usecases/get_ai_response.dart](lib/features/companion/domain/usecases/get_ai_response.dart)
   - [lib/features/companion/domain/usecases/determine_emotion.dart](lib/features/companion/domain/usecases/determine_emotion.dart)
   - [lib/features/companion/domain/usecases/process_touch_input.dart](lib/features/companion/domain/usecases/process_touch_input.dart)

**Critical Files:**
- [lib/features/companion/data/datasources/gemini_data_source.dart](lib/features/companion/data/datasources/gemini_data_source.dart)
- [lib/features/companion/data/repositories/ai_repository_impl.dart](lib/features/companion/data/repositories/ai_repository_impl.dart)

**Note:** To add Claude later, just create `claude_data_source.dart` implementing `AIRemoteDataSource` and swap in DI.

---

### Phase 5: Rive Animation Integration

**Goal:** Integrate Rive animations with touch detection and state machine control.

**Tasks:**

1. **Create Placeholder Rive File**
   - File: [assets/animations/companion.riv](assets/animations/companion.riv)
   - Simple placeholder or use free Rive community asset
   - State machine name: `CompanionStateMachine`
   - Inputs:
     - `emotion` (number): 0=idle, 1=happy, 2=sad, etc.
     - `isTouched` (boolean)
     - `headPet` (trigger)
     - `bellyTickle` (trigger)
     - `swipe` (trigger)

2. **Implement Touch Detector Widget**
   - File: [lib/features/companion/presentation/widgets/touch_detector.dart](lib/features/companion/presentation/widgets/touch_detector.dart)
   - Wrap GestureDetector
   - Detect: tap, double tap, long press, pan, swipe, scale
   - Determine hit zones (head, belly, etc.)
   - Emit `TouchEvent` objects

3. **Implement Rive Companion Widget**
   - File: [lib/features/companion/presentation/widgets/rive_companion_widget.dart](lib/features/companion/presentation/widgets/rive_companion_widget.dart)
   - Load Rive file from assets
   - Initialize `StateMachineController`
   - Find inputs: `emotion`, `isTouched`, triggers
   - Update emotion when state changes
   - Fire triggers on touch events
   - Integrate TouchDetector

4. **Define Hit Zones**
   - Calculate hit zones based on character proportions
   - Map touch coordinates to zones (head, belly, etc.)

**Critical Files:**
- [lib/features/companion/presentation/widgets/rive_companion_widget.dart](lib/features/companion/presentation/widgets/rive_companion_widget.dart)
- [lib/features/companion/presentation/widgets/touch_detector.dart](lib/features/companion/presentation/widgets/touch_detector.dart)

---

### Phase 6: State Management - BLoC Architecture

**Goal:** Wire all components together with BLoC for state orchestration.

**Tasks:**

1. **Create Companion BLoC**
   - File: [lib/features/companion/presentation/bloc/companion_bloc.dart](lib/features/companion/presentation/bloc/companion_bloc.dart)
   - Inject use cases: `GetAIResponse`, `MonitorSystemState`, `ProcessTouchInput`, `DetermineEmotion`
   - Handle events:
     - `InitializeCompanion`
     - `TouchEventReceived`
     - `SystemStateUpdated`
     - `AIResponseReceived`
     - `EmotionChanged`
     - `ShowOverlay` / `HideOverlay`

2. **Define Companion Events**
   - File: [lib/features/companion/presentation/bloc/companion_event.dart](lib/features/companion/presentation/bloc/companion_event.dart)
   - All events listed above

3. **Define Companion State**
   - File: [lib/features/companion/presentation/bloc/companion_state.dart](lib/features/companion/presentation/bloc/companion_state.dart)
   - Status: `initial, initializing, ready, error`
   - Current emotion
   - System state
   - Last AI response
   - Overlay visibility

4. **Implement Event Handlers**
   - Touch event → process → update emotion
   - System state update → analyze with AI → update emotion
   - AI response → update emotion and display message

**Critical Files:**
- [lib/features/companion/presentation/bloc/companion_bloc.dart](lib/features/companion/presentation/bloc/companion_bloc.dart)

---

### Phase 7: System Monitoring Implementation

**Goal:** Connect platform channels to monitor app usage, notifications, battery, and screen content.

**Tasks:**

1. **Create System Monitoring Data Source**
   - File: [lib/features/companion/data/datasources/system_monitoring_data_source.dart](lib/features/companion/data/datasources/system_monitoring_data_source.dart)
   - Call platform channels for:
     - Current app
     - App usage stats
     - Battery level/status
     - Notifications
   - Stream system state updates

2. **Implement System Monitor Repository**
   - File: [lib/features/companion/data/repositories/system_monitor_repository_impl.dart](lib/features/companion/data/repositories/system_monitor_repository_impl.dart)
   - Aggregate data from platform channels
   - Emit `SystemState` stream every 5 seconds

3. **Create Monitor System State Use Case**
   - File: [lib/features/companion/domain/usecases/monitor_system_state.dart](lib/features/companion/domain/usecases/monitor_system_state.dart)
   - Stream system state to BLoC

4. **Implement Accessibility Service (Kotlin)**
   - File: [android/.../services/CompanionAccessibilityService.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/services/CompanionAccessibilityService.kt)
   - Override `onAccessibilityEvent`
   - Extract screen content
   - Send to Flutter via event channel

5. **Implement Notification Listener Service (Kotlin)**
   - File: [android/.../services/CompanionNotificationListenerService.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/services/CompanionNotificationListenerService.kt)
   - Override `onNotificationPosted`
   - Stream notifications to Flutter

**Critical Files:**
- [lib/features/companion/data/datasources/system_monitoring_data_source.dart](lib/features/companion/data/datasources/system_monitoring_data_source.dart)
- [android/.../services/CompanionAccessibilityService.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/services/CompanionAccessibilityService.kt)

---

### Phase 8: UI Implementation

**Goal:** Build user-facing pages with permission flows and overlay controls.

**Tasks:**

1. **Create Home Page**
   - File: [lib/features/companion/presentation/pages/home_page.dart](lib/features/companion/presentation/pages/home_page.dart)
   - Display companion preview (Rive widget)
   - Show status card (emotion, AI message)
   - Controls: Start/Stop overlay, Grant permissions
   - Use `BlocBuilder` to react to state changes

2. **Create Settings Page**
   - File: [lib/features/companion/presentation/pages/settings_page.dart](lib/features/companion/presentation/pages/settings_page.dart)
   - Feature toggles:
     - Enable/disable monitoring
     - Choose AI provider (Gemini/Claude)
     - Animation sensitivity
   - Privacy settings

3. **Create Permissions Page**
   - File: [lib/features/companion/presentation/pages/permissions_page.dart](lib/features/companion/presentation/pages/permissions_page.dart)
   - Explain each permission
   - Deep links to system settings
   - Visual permission status

4. **Implement Companion Overlay Widget**
   - File: [lib/features/companion/presentation/widgets/companion_overlay.dart](lib/features/companion/presentation/widgets/companion_overlay.dart)
   - Floating draggable widget
   - Call platform channel to show system overlay
   - Embed Rive widget

5. **Update Main.dart**
   - File: [lib/main.dart](lib/main.dart)
   - Wrap with `MultiBlocProvider`
   - Initialize DI
   - Set up routing

**Critical Files:**
- [lib/features/companion/presentation/pages/home_page.dart](lib/features/companion/presentation/pages/home_page.dart)
- [lib/main.dart](lib/main.dart)

---

### Phase 9: Dependency Injection & Wiring

**Goal:** Wire all components together with GetIt dependency injection.

**Tasks:**

1. **Complete Injection Container**
   - File: [lib/injection_container.dart](lib/injection_container.dart)
   - Register all dependencies:
     - BLoCs (factory)
     - Use cases (lazy singleton)
     - Repositories (lazy singleton)
     - Data sources (lazy singleton)
     - Core services (singleton)
   - Initialize SharedPreferences, HTTP client

2. **Initialize in Main**
   - Call `di.init()` before `runApp()`
   - Access dependencies via `sl<Type>()`

**Critical Files:**
- [lib/injection_container.dart](lib/injection_container.dart)

---

### Phase 10: Testing & Optimization

**Goal:** Ensure 60fps animations, battery efficiency, and robust error handling.

**Tasks:**

1. **Performance Testing**
   - Profile with Flutter DevTools
   - Ensure Rive animations run at 60fps
   - Use `RepaintBoundary` around Rive widget
   - Monitor CPU/GPU usage

2. **Battery Optimization**
   - Throttle system monitoring (5-second intervals)
   - Reduce AI API calls (cache responses)
   - Use efficient platform channel communication

3. **Error Handling**
   - Test permission denials
   - Handle network failures gracefully
   - Fallback to default emotion if AI fails

4. **Edge Cases**
   - Test on different Android versions
   - Test with various screen sizes
   - Handle rapid touch inputs
   - Test overlay across different apps

**Testing Checklist:**
- [ ] Overlay displays correctly over all apps
- [ ] Touch events trigger correct animations
- [ ] AI responses update emotion state
- [ ] System monitoring streams data correctly
- [ ] Permissions flow works smoothly
- [ ] No memory leaks in long-running overlay
- [ ] Battery usage acceptable (<5% per hour)

---

## Critical Files Summary

**Top Priority (implement first):**

1. [lib/core/platform/platform_channels.dart](lib/core/platform/platform_channels.dart) - Platform channel constants
2. [android/.../services/OverlayService.kt](android/app/src/main/kotlin/com/aicompanion/dream_companion/services/OverlayService.kt) - System overlay service
3. [lib/features/companion/domain/entities/emotion_state.dart](lib/features/companion/domain/entities/emotion_state.dart) - Core emotion entity
4. [lib/features/companion/data/datasources/gemini_data_source.dart](lib/features/companion/data/datasources/gemini_data_source.dart) - AI provider
5. [lib/features/companion/presentation/widgets/rive_companion_widget.dart](lib/features/companion/presentation/widgets/rive_companion_widget.dart) - Animation widget
6. [lib/features/companion/presentation/bloc/companion_bloc.dart](lib/features/companion/presentation/bloc/companion_bloc.dart) - State orchestration
7. [lib/injection_container.dart](lib/injection_container.dart) - Dependency injection

**Complete Dependencies (pubspec.yaml):**

```yaml
dependencies:
  flutter_bloc: ^8.1.6
  equatable: ^2.0.5
  get_it: ^7.7.0
  injectable: ^2.4.4
  http: ^1.2.2
  dio: ^5.7.0
  google_generative_ai: ^0.4.6
  rive: ^0.13.13
  shared_preferences: ^2.3.3
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  permission_handler: ^11.3.1
  android_intent_plus: ^5.1.0
  package_info_plus: ^8.1.0
  device_info_plus: ^10.1.2
  rxdart: ^0.28.0
  dartz: ^0.10.1
  internet_connection_checker: ^2.0.0
  intl: ^0.19.0
  logger: ^2.4.0
```

---

## Architecture Decisions

### 1. Clean Architecture
- **Domain layer:** Pure business logic, no dependencies
- **Data layer:** Repository implementations, API calls, platform channels
- **Presentation layer:** UI, BLoC, widgets

### 2. Swappable AI Providers (Strategy Pattern)
```dart
abstract class AIRemoteDataSource { ... }

class GeminiDataSource implements AIRemoteDataSource { ... }
class ClaudeDataSource implements AIRemoteDataSource { ... } // future

// In DI:
sl.registerLazySingleton<AIRemoteDataSource>(
  () => GeminiDataSource(), // Easy to swap!
);
```

### 3. State Management (BLoC)
- Single source of truth: `CompanionBloc`
- Events: User actions, system updates, AI responses
- States: Status, emotion, system data, overlay visibility
- Use `flutter_bloc` for reactive UI updates

### 4. Platform Channels (Method Channels + Event Channels)
- Method channels: Request-response (permissions, show overlay)
- Event channels: Continuous streams (notifications, battery)
- All channel names in `platform_channels.dart`

### 5. Touch-to-Animation Flow
```
User Touch → TouchDetector → TouchEvent →
CompanionBloc → ProcessTouchInput UseCase →
Emotion Update → RiveCompanionWidget →
Rive State Machine Input → Animation Change
```

### 6. System-to-AI Flow
```
System Monitor (5s interval) → Platform Channels →
SystemState → CompanionBloc → DetermineEmotion UseCase →
Gemini API → AI Response → Emotion Update → Rive Animation
```

---

## Privacy & Data Handling

### Data Flow with Privacy Filter

```
Screen Content → Local Filter (strip PII) →
Context Summary → AI API (only summary sent)
```

### User Controls (Settings Page)
- Toggle screen reading on/off
- Toggle app usage monitoring on/off
- Toggle notification access on/off
- Choose what data is sent to AI (local filtering)
- View/export/delete collected data

### Permission Flow
1. User launches app
2. Home page shows companion preview
3. User clicks "Start Overlay"
4. App requests overlay permission
5. If granted, overlay starts
6. On first overlay activation, request other permissions:
   - Accessibility (manual settings)
   - Usage stats (manual settings)
   - Notification listener (manual settings)
7. Show tutorial explaining each permission's purpose

---

## Performance Targets

- **Animation FPS:** 60fps (use Flutter DevTools profiler)
- **Battery drain:** <5% per hour with overlay active
- **Memory usage:** <100MB for overlay service
- **AI response time:** <2 seconds (cached responses faster)
- **System monitoring interval:** 5 seconds (configurable)

---

## Future Enhancements (Post-MVP)

1. **Claude AI Integration:** Create `claude_data_source.dart`, swap in DI
2. **Advanced Touch Patterns:** Recognize hearts, circles, custom gestures
3. **Voice Interaction:** Add speech-to-text, text-to-speech
4. **Customization:** User-uploadable Rive characters
5. **Social Features:** Share companion states with friends
6. **Analytics Dashboard:** Productivity insights, app usage trends
7. **iOS Support:** Swift plugins, iOS platform channels

---

## Implementation Order Checklist

- [ ] **Phase 1:** Project foundation (2 days)
- [ ] **Phase 2:** Android platform integration (3 days)
- [ ] **Phase 3:** Domain layer entities (1 day)
- [ ] **Phase 4:** AI integration - Gemini (2 days)
- [ ] **Phase 5:** Rive animation integration (2 days)
- [ ] **Phase 6:** BLoC state management (2 days)
- [ ] **Phase 7:** System monitoring (3 days)
- [ ] **Phase 8:** UI implementation (2 days)
- [ ] **Phase 9:** Dependency injection wiring (1 day)
- [ ] **Phase 10:** Testing & optimization (2 days)

**Total estimated time:** 20 days

---

## Key Technical Notes

1. **Overlay Service Must Run as Foreground Service** (Android 8+)
   - Add notification for foreground service
   - User can dismiss notification but service continues

2. **Rive State Machine Setup**
   - Create inputs for each emotion (or use single number input)
   - Create triggers for touch zones
   - Test state transitions in Rive editor first

3. **Gemini API Key Security**
   - Store in `api_constants.dart` (gitignored)
   - Consider backend proxy for production
   - Use environment variables or Firebase Remote Config

4. **Testing Platform Channels**
   - Use Flutter integration tests
   - Mock platform channels in unit tests
   - Test on real device (emulator has limited permissions)

5. **Handling Permission Denials**
   - Gracefully degrade features
   - Show explanatory dialogs
   - Provide manual settings deeplinks

---

## Repository Structure for Future Reference

This plan will be saved at: `/home/mani/.claude/plans/wise-splashing-grove.md`

All code will reside in: `/home/mani/dream/`

---

**Ready to implement!** Start with Phase 1: Project Foundation.
