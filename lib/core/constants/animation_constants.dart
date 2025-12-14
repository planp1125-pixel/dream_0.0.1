class AnimationConstants {
  // Rive Asset Paths
  static const String companionRiveAsset = 'assets/animations/companion.riv';

  // State Machine Names
  static const String mainStateMachine = 'CompanionStateMachine';

  // State Machine Inputs
  static const String emotionInput = 'emotion';
  static const String isTouchedInput = 'isTouched';

  // Triggers
  static const String headPetTrigger = 'headPet';
  static const String bellyTickleTrigger = 'bellyTickle';
  static const String swipeTrigger = 'swipe';
  static const String patternTrigger = 'pattern';

  // Emotion Values (mapped to Rive state machine)
  static const double idleEmotionValue = 0.0;
  static const double happyEmotionValue = 1.0;
  static const double sadEmotionValue = 2.0;
  static const double excitedEmotionValue = 3.0;
  static const double warningEmotionValue = 4.0;
  static const double playfulEmotionValue = 5.0;
  static const double sleepyEmotionValue = 6.0;
  static const double concernedEmotionValue = 7.0;

  // Touch Sensitivity
  static const double tapSensitivity = 1.0;
  static const double swipeSensitivity = 1.5;
  static const double dragSensitivity = 1.0;

  // Animation Durations
  static const Duration emotionChangeDuration = Duration(milliseconds: 300);
  static const Duration touchResponseDuration = Duration(milliseconds: 200);
}
