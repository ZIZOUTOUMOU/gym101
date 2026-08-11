import 'package:gym101/models/exercise.dart';

class ExerciseData {
  ExerciseData._();

  static const List<String> muscleGroups = [
    'Chest',
    'Back',
    'Shoulders',
    'Biceps',
    'Triceps',
    'Quads',
    'Hamstrings',
    'Glutes',
    'Calves',
    'Core',
  ];

  static final List<Exercise> allExercises = [
    // ─── CHEST ──────────────────────────────────────────────────────────
    Exercise(
      id: 'bench_press',
      name: 'Bench Press',
      description:
          'The barbell bench press is the king of chest exercises, building mass and strength across the entire pectoral region.',
      instructions: '''1. Lie flat on a bench with your eyes under the bar.
2. Grip the bar slightly wider than shoulder-width.
3. Unrack the bar and hold it over your chest with arms locked.
4. Lower the bar to your mid-chest in a controlled manner.
5. Press the bar back up until your arms are fully extended.
6. Keep your feet flat on the floor and a slight arch in your back throughout.''',
      difficulty: 'Intermediate',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Chest'],
      secondaryMuscles: ['Front Delts', 'Triceps'],
      muscleActivation: {'Chest': 65.0, 'Front Delts': 20.0, 'Triceps': 15.0},
    ),
    Exercise(
      id: 'incline_bench_press',
      name: 'Incline Bench Press',
      description:
          'An upper-chest focused variation performed on an incline bench, emphasising the clavicular head of the pectorals.',
      instructions: '''1. Set the bench to a 30-45 degree incline.
2. Lie back and grip the bar slightly wider than shoulder-width.
3. Unrack the bar and hold it above your upper chest.
4. Lower the bar in a controlled line to your upper chest.
5. Press the bar back up to the starting position.
6. Avoid flaring your elbows out past 75 degrees.''',
      difficulty: 'Intermediate',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Chest'],
      secondaryMuscles: ['Front Delts', 'Triceps'],
      muscleActivation: {'Chest': 60.0, 'Front Delts': 25.0, 'Triceps': 15.0},
    ),
    Exercise(
      id: 'decline_bench_press',
      name: 'Decline Bench Press',
      description:
          'A lower-chest focused press performed on a decline bench, targeting the sternocostal head of the pectorals.',
      instructions: '''1. Set the bench to a slight decline (15-30 degrees).
2. Secure your feet under the pads and lie back.
3. Grip the bar slightly wider than shoulder-width and unrack.
4. Lower the bar to your lower chest with control.
5. Press the bar back up to full extension.
6. Keep your core braced throughout the movement.''',
      difficulty: 'Intermediate',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Chest'],
      secondaryMuscles: ['Front Delts', 'Triceps'],
      muscleActivation: {'Chest': 70.0, 'Front Delts': 15.0, 'Triceps': 15.0},
    ),
    Exercise(
      id: 'dumbbell_press',
      name: 'Dumbbell Press',
      description:
          'A flat bench press variation using dumbbells, allowing a greater range of motion and more balanced development.',
      instructions: '''1. Sit on a flat bench with a dumbbell on each knee.
2. Lie back and press the dumbbells up over your chest.
3. Lower the dumbbells out to the sides until your elbows reach 90 degrees.
4. Press the dumbbells back up, bringing them slightly together at the top.
5. Keep a slight bend in your elbows at the top to maintain tension.
6. Repeat for the desired number of reps.''',
      difficulty: 'Intermediate',
      equipment: 'Dumbbell',
      category: 'Compound',
      primaryMuscles: ['Chest'],
      secondaryMuscles: ['Front Delts', 'Triceps'],
      muscleActivation: {'Chest': 65.0, 'Front Delts': 20.0, 'Triceps': 15.0},
    ),
    Exercise(
      id: 'incline_dumbbell_press',
      name: 'Incline Dumbbell Press',
      description:
          'An incline dumbbell press that isolates the upper chest while demanding greater stabiliser activation than the barbell version.',
      instructions: '''1. Set the bench to a 30-45 degree incline.
2. Hold a dumbbell in each hand and lie back on the bench.
3. Start with the dumbbells at shoulder level, palms facing forward.
4. Press the dumbbells up and slightly inward.
5. Lower them back to the starting position with control.
6. Keep your core tight and feet flat on the floor.''',
      difficulty: 'Intermediate',
      equipment: 'Dumbbell',
      category: 'Compound',
      primaryMuscles: ['Chest'],
      secondaryMuscles: ['Front Delts', 'Triceps'],
      muscleActivation: {'Chest': 60.0, 'Front Delts': 25.0, 'Triceps': 15.0},
    ),
    Exercise(
      id: 'cable_fly',
      name: 'Cable Fly',
      description:
          'A cable isolation movement that keeps constant tension on the pecs throughout the entire range of motion.',
      instructions: '''1. Set the pulleys to shoulder height or slightly above.
2. Grab a handle in each hand and step forward to create tension.
3. Stand with one foot slightly in front of the other for balance.
4. With a slight bend in your elbows, bring your hands together in front of your chest.
5. Squeeze your chest at the peak contraction.
6. Slowly return to the starting position, feeling the stretch in your chest.''',
      difficulty: 'Beginner',
      equipment: 'Cable',
      category: 'Isolation',
      primaryMuscles: ['Chest'],
      secondaryMuscles: ['Front Delts'],
      muscleActivation: {'Chest': 85.0, 'Front Delts': 15.0},
    ),
    Exercise(
      id: 'push_ups',
      name: 'Push-ups',
      description:
          'A fundamental bodyweight exercise that builds chest strength and endurance with zero equipment required.',
      instructions: '''1. Start in a plank position with hands slightly wider than shoulder-width.
2. Keep your body in a straight line from head to heels.
3. Lower your chest toward the floor by bending your elbows.
4. Push back up to the starting position.
5. Keep your core engaged and hips level throughout.
6. Modify on your knees or elevate your hands to adjust difficulty.''',
      difficulty: 'Beginner',
      equipment: 'Bodyweight',
      category: 'Compound',
      primaryMuscles: ['Chest'],
      secondaryMuscles: ['Front Delts', 'Triceps', 'Core'],
      muscleActivation: {'Chest': 60.0, 'Front Delts': 20.0, 'Triceps': 15.0, 'Core': 5.0},
    ),
    Exercise(
      id: 'chest_dip',
      name: 'Chest Dip',
      description:
          'A bodyweight dip variation performed with a forward lean to emphasise the chest over the triceps.',
      instructions: '''1. Grip parallel dip bars and push yourself up to the starting position.
2. Lean your torso forward about 30 degrees.
3. Lower yourself by bending your elbows until you feel a stretch in your chest.
4. Push back up without locking your elbows.
5. Keep your core tight and avoid swinging.
6. Add weight with a dip belt once bodyweight becomes easy.''',
      difficulty: 'Intermediate',
      equipment: 'Bodyweight',
      category: 'Compound',
      primaryMuscles: ['Chest'],
      secondaryMuscles: ['Front Delts', 'Triceps'],
      muscleActivation: {'Chest': 55.0, 'Front Delts': 20.0, 'Triceps': 25.0},
    ),
    Exercise(
      id: 'pec_deck_machine',
      name: 'Pec Deck Machine',
      description:
          'A machine isolation exercise that safely targets the chest with a controlled arc of motion.',
      instructions: '''1. Adjust the seat so the handles are at chest height.
2. Sit with your back flat against the pad.
3. Grasp the handles with your elbows at 90 degrees.
4. Bring the handles together in front of your chest in a hugging motion.
5. Squeeze your pecs at the centre, then slowly return.
6. Avoid using momentum; keep the movement controlled.''',
      difficulty: 'Beginner',
      equipment: 'Machine',
      category: 'Isolation',
      primaryMuscles: ['Chest'],
      secondaryMuscles: ['Front Delts'],
      muscleActivation: {'Chest': 90.0, 'Front Delts': 10.0},
    ),

    // ─── BACK ───────────────────────────────────────────────────────────
    Exercise(
      id: 'deadlift',
      name: 'Deadlift',
      description:
          'The deadlift is a full-body compound movement that primarily builds the posterior chain, grip strength, and overall power.',
      instructions: '''1. Stand with feet hip-width apart, bar over mid-foot.
2. Hinge at the hips and grip the bar just outside your knees.
3. Flatten your back, brace your core, and pull your chest up.
4. Drive through your feet and extend your hips and knees simultaneously.
5. Lock out at the top with your shoulders back and hips through.
6. Lower the bar by reversing the movement with control.''',
      difficulty: 'Advanced',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Back', 'Hamstrings'],
      secondaryMuscles: ['Glutes', 'Quads', 'Core', 'Forearms'],
      muscleActivation: {'Back': 40.0, 'Hamstrings': 25.0, 'Glutes': 15.0, 'Quads': 10.0, 'Core': 10.0},
    ),
    Exercise(
      id: 'barbell_row',
      name: 'Barbell Row',
      description:
          'A bent-over barbell row that thickens the entire back, targeting the lats, rhomboids, and rear delts.',
      instructions: '''1. Stand with feet shoulder-width apart, holding the bar with an overhand grip.
2. Hinge forward at the hips until your torso is roughly 45 degrees.
3. Keep your back flat and core braced.
4. Pull the bar toward your lower chest, driving your elbows behind your body.
5. Squeeze your shoulder blades together at the top.
6. Lower the bar under control and repeat.''',
      difficulty: 'Intermediate',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Back'],
      secondaryMuscles: ['Biceps', 'Rear Delts', 'Core'],
      muscleActivation: {'Back': 60.0, 'Biceps': 15.0, 'Rear Delts': 15.0, 'Core': 10.0},
    ),
    Exercise(
      id: 'pull_ups',
      name: 'Pull-ups',
      description:
          'An advanced bodyweight exercise that builds a wide back by heavily targeting the lats with an overhand grip.',
      instructions: '''1. Grip a pull-up bar with an overhand grip, hands wider than shoulder-width.
2. Hang with arms fully extended and engage your lats.
3. Pull yourself up until your chin clears the bar.
4. Lower yourself back down with control.
5. Avoid swinging or kipping; focus on a strict movement.
6. Use a resistance band or assisted machine if needed.''',
      difficulty: 'Advanced',
      equipment: 'Bodyweight',
      category: 'Compound',
      primaryMuscles: ['Back'],
      secondaryMuscles: ['Biceps', 'Rear Delts', 'Core'],
      muscleActivation: {'Back': 65.0, 'Biceps': 20.0, 'Rear Delts': 10.0, 'Core': 5.0},
    ),
    Exercise(
      id: 'chin_ups',
      name: 'Chin-ups',
      description:
          'An underhand grip variation of the pull-up that places more emphasis on the biceps alongside the lats.',
      instructions: '''1. Grip a pull-up bar with an underhand (supinated) grip, hands shoulder-width apart.
2. Hang with arms fully extended.
3. Pull yourself up until your chin passes the bar.
4. Lower yourself back down with control.
5. Keep your core engaged to prevent swinging.
6. This variation is generally easier than pull-ups for beginners.''',
      difficulty: 'Intermediate',
      equipment: 'Bodyweight',
      category: 'Compound',
      primaryMuscles: ['Back'],
      secondaryMuscles: ['Biceps', 'Core'],
      muscleActivation: {'Back': 60.0, 'Biceps': 25.0, 'Core': 15.0},
    ),
    Exercise(
      id: 'lat_pulldown',
      name: 'Lat Pulldown',
      description:
          'A cable machine exercise that mimics the pull-up movement, ideal for building lat width when pull-ups are too difficult.',
      instructions: '''1. Adjust the knee pad so your thighs are secured under it.
2. Grip the wide bar with an overhand grip, hands wider than shoulder-width.
3. Sit tall and lean back slightly.
4. Pull the bar down to your upper chest, driving your elbows down and back.
5. Squeeze your lats at the bottom of the movement.
6. Slowly return the bar to the starting position.''',
      difficulty: 'Beginner',
      equipment: 'Cable',
      category: 'Compound',
      primaryMuscles: ['Back'],
      secondaryMuscles: ['Biceps', 'Rear Delts'],
      muscleActivation: {'Back': 65.0, 'Biceps': 20.0, 'Rear Delts': 15.0},
    ),
    Exercise(
      id: 'seated_cable_row',
      name: 'Seated Cable Row',
      description:
          'A horizontal cable row that builds mid-back thickness and improves posture by strengthening the rhomboids and traps.',
      instructions: '''1. Sit on the cable row station with feet on the footplate.
2. Grasp the V-bar or straight bar with a neutral or overhand grip.
3. Sit upright with a slight bend in your knees and chest up.
4. Pull the handle toward your lower abdomen, squeezing your shoulder blades together.
5. Hold the contraction briefly before returning slowly.
6. Avoid rounding your lower back throughout the movement.''',
      difficulty: 'Beginner',
      equipment: 'Cable',
      category: 'Compound',
      primaryMuscles: ['Back'],
      secondaryMuscles: ['Biceps', 'Rear Delts'],
      muscleActivation: {'Back': 65.0, 'Biceps': 20.0, 'Rear Delts': 15.0},
    ),
    Exercise(
      id: 'face_pull',
      name: 'Face Pull',
      description:
          'A cable exercise that strengthens the rear delts and external rotators, essential for shoulder health and posture.',
      instructions: '''1. Set a cable pulley to face height with a rope attachment.
2. Grip the rope with both hands and step back to create tension.
3. Pull the rope toward your face, separating the ends as you pull.
4. Externally rotate your shoulders so your hands end beside your ears.
5. Squeeze your rear delts and hold briefly.
6. Return slowly to the starting position.''',
      difficulty: 'Beginner',
      equipment: 'Cable',
      category: 'Isolation',
      primaryMuscles: ['Back'],
      secondaryMuscles: ['Rear Delts'],
      muscleActivation: {'Back': 40.0, 'Rear Delts': 60.0},
    ),
    Exercise(
      id: 't_bar_row',
      name: 'T-Bar Row',
      description:
          'A heavy rowing variation that allows you to move serious weight and build a thick, powerful back.',
      instructions: '''1. Straddle the T-bar and grip the handles or bar with both hands.
2. Hinge at the hips with a flat back, chest pointing toward the floor.
3. Pull the weight toward your chest, driving your elbows behind you.
4. Squeeze your back muscles at the top of the movement.
5. Lower the weight under control without rounding your spine.
6. Keep your core braced and head neutral throughout.''',
      difficulty: 'Intermediate',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Back'],
      secondaryMuscles: ['Biceps', 'Rear Delts', 'Core'],
      muscleActivation: {'Back': 65.0, 'Biceps': 15.0, 'Rear Delts': 10.0, 'Core': 10.0},
    ),
    Exercise(
      id: 'single_arm_dumbbell_row',
      name: 'Single Arm Dumbbell Row',
      description:
          'A unilateral row that corrects muscle imbalances and allows a deep contraction in each lat independently.',
      instructions: '''1. Place one knee and the same-side hand on a flat bench.
2. Hold a dumbbell in the opposite hand with arm extended.
3. Row the dumbbell up toward your hip, keeping your elbow close to your body.
4. Squeeze your lat at the top of the movement.
5. Lower the dumbbell with control, allowing a slight stretch at the bottom.
6. Complete all reps on one side before switching.''',
      difficulty: 'Beginner',
      equipment: 'Dumbbell',
      category: 'Compound',
      primaryMuscles: ['Back'],
      secondaryMuscles: ['Biceps', 'Rear Delts'],
      muscleActivation: {'Back': 65.0, 'Biceps': 20.0, 'Rear Delts': 15.0},
    ),

    // ─── SHOULDERS ──────────────────────────────────────────────────────
    Exercise(
      id: 'overhead_press',
      name: 'Overhead Press',
      description:
          'The standing barbell overhead press is the gold standard for building strong, powerful shoulders and a solid core.',
      instructions: '''1. Stand with feet shoulder-width apart, gripping the barbell at shoulder width.
2. Clean the bar to your front delts or unrack from a press rack.
3. Brace your core and press the bar straight overhead.
4. Push your head through once the bar passes your forehead.
5. Lock out with the bar directly over your mid-foot.
6. Lower the bar back to your shoulders with control.''',
      difficulty: 'Intermediate',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Shoulders'],
      secondaryMuscles: ['Triceps', 'Core', 'Upper Chest'],
      muscleActivation: {'Shoulders': 60.0, 'Triceps': 20.0, 'Core': 10.0, 'Upper Chest': 10.0},
    ),
    Exercise(
      id: 'dumbbell_shoulder_press',
      name: 'Dumbbell Shoulder Press',
      description:
          'A seated or standing dumbbell press that allows a natural range of motion and helps correct strength imbalances.',
      instructions: '''1. Sit on a bench with back support, holding a dumbbell at each shoulder.
2. Press the dumbbells overhead until your arms are fully extended.
3. Bring the dumbbells slightly inward at the top without clanging them.
4. Lower the dumbbells back to shoulder level with control.
5. Keep your core braced and back pressed into the pad.
6. Avoid arching your lower back excessively.''',
      difficulty: 'Intermediate',
      equipment: 'Dumbbell',
      category: 'Compound',
      primaryMuscles: ['Shoulders'],
      secondaryMuscles: ['Triceps', 'Upper Chest'],
      muscleActivation: {'Shoulders': 65.0, 'Triceps': 20.0, 'Upper Chest': 15.0},
    ),
    Exercise(
      id: 'lateral_raise',
      name: 'Lateral Raise',
      description:
          'An isolation exercise that targets the medial deltoid head, creating the wide-shoulder look that defines the V-taper.',
      instructions: '''1. Stand with a dumbbell in each hand at your sides.
2. With a slight bend in your elbows, raise the dumbbells out to the sides.
3. Lift until your arms are parallel to the floor.
4. Lead with your elbows, not your hands, to maximise delt activation.
5. Lower the dumbbells slowly, resisting gravity.
6. Use lighter weight and strict form to avoid momentum.''',
      difficulty: 'Beginner',
      equipment: 'Dumbbell',
      category: 'Isolation',
      primaryMuscles: ['Shoulders'],
      secondaryMuscles: ['Traps'],
      muscleActivation: {'Shoulders': 85.0, 'Traps': 15.0},
    ),
    Exercise(
      id: 'front_raise',
      name: 'Front Raise',
      description:
          'An isolation movement targeting the anterior deltoid, often used as an accessory to pressing movements.',
      instructions: '''1. Stand with a dumbbell in each hand in front of your thighs.
2. Keeping your arms straight, raise one or both dumbbells to shoulder height.
3. Lift until your arms are parallel to the floor.
4. Lower the dumbbells back down with control.
5. Avoid swinging or using your back to generate momentum.
6. Alternate arms or raise both simultaneously.''',
      difficulty: 'Beginner',
      equipment: 'Dumbbell',
      category: 'Isolation',
      primaryMuscles: ['Shoulders'],
      secondaryMuscles: ['Upper Chest'],
      muscleActivation: {'Shoulders': 80.0, 'Upper Chest': 20.0},
    ),
    Exercise(
      id: 'rear_delt_fly',
      name: 'Rear Delt Fly',
      description:
          'An isolation exercise for the often-neglected posterior deltoid, crucial for balanced shoulder development and posture.',
      instructions: '''1. Sit on the edge of a bench or bend over while standing.
2. Hold a dumbbell in each hand with palms facing each other.
3. With a slight bend in your elbows, raise the dumbbells out to the sides.
4. Squeeze your rear delts at the top, forming a T-shape.
5. Lower the dumbbells slowly back to the starting position.
6. Keep your torso stable and avoid using momentum.''',
      difficulty: 'Beginner',
      equipment: 'Dumbbell',
      category: 'Isolation',
      primaryMuscles: ['Shoulders'],
      secondaryMuscles: ['Back', 'Traps'],
      muscleActivation: {'Shoulders': 80.0, 'Back': 10.0, 'Traps': 10.0},
    ),
    Exercise(
      id: 'arnold_press',
      name: 'Arnold Press',
      description:
          'A rotational dumbbell press named after Arnold Schwarzenegger that hits all three deltoid heads through a longer range of motion.',
      instructions: '''1. Sit on a bench with back support, holding dumbbells at chin height with palms facing you.
2. Press the dumbbells overhead while simultaneously rotating your palms outward.
3. Fully extend your arms at the top with palms facing forward.
4. Reverse the rotation as you lower the dumbbells back to the start.
5. Keep the movement smooth and controlled throughout.
6. This variation increases time under tension for the delts.''',
      difficulty: 'Intermediate',
      equipment: 'Dumbbell',
      category: 'Compound',
      primaryMuscles: ['Shoulders'],
      secondaryMuscles: ['Triceps', 'Upper Chest'],
      muscleActivation: {'Shoulders': 70.0, 'Triceps': 15.0, 'Upper Chest': 15.0},
    ),
    Exercise(
      id: 'upright_row',
      name: 'Upright Row',
      description:
          'A pulling movement that targets the lateral delts and traps, though it requires careful form to protect the shoulder joint.',
      instructions: '''1. Stand with feet shoulder-width apart, holding a barbell with a narrow grip.
2. Let the bar hang in front of your thighs.
3. Pull the bar straight up along your body to chest height.
4. Lead with your elbows, keeping them higher than your hands.
5. Pause briefly at the top, then lower the bar with control.
6. Use a wider grip or limit range of motion if you feel shoulder pain.''',
      difficulty: 'Intermediate',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Shoulders'],
      secondaryMuscles: ['Traps', 'Biceps'],
      muscleActivation: {'Shoulders': 55.0, 'Traps': 30.0, 'Biceps': 15.0},
    ),
    Exercise(
      id: 'cable_lateral_raise',
      name: 'Cable Lateral Raise',
      description:
          'A single-arm cable variation of the lateral raise that provides constant tension through the entire range of motion.',
      instructions: '''1. Stand beside a low cable pulley and grab the handle with the far hand.
2. Step away to create tension, standing upright with feet shoulder-width apart.
3. With a slight bend in your elbow, raise the cable out to the side.
4. Lift until your arm is parallel to the floor.
5. Hold the top position briefly, then lower slowly.
6. Complete all reps on one side before switching.''',
      difficulty: 'Beginner',
      equipment: 'Cable',
      category: 'Isolation',
      primaryMuscles: ['Shoulders'],
      secondaryMuscles: ['Traps'],
      muscleActivation: {'Shoulders': 90.0, 'Traps': 10.0},
    ),

    // ─── BICEPS ─────────────────────────────────────────────────────────
    Exercise(
      id: 'barbell_curl',
      name: 'Barbell Curl',
      description:
          'The classic barbell curl is the most effective exercise for adding raw mass and strength to the biceps.',
      instructions: '''1. Stand with feet shoulder-width apart, gripping a barbell with an underhand grip.
2. Let the bar hang at arm's length against your thighs.
3. Curl the bar up by flexing your elbows, keeping your upper arms stationary.
4. Squeeze your biceps at the top of the movement.
5. Lower the bar back down slowly and under control.
6. Avoid swinging your body to generate momentum.''',
      difficulty: 'Beginner',
      equipment: 'Barbell',
      category: 'Isolation',
      primaryMuscles: ['Biceps'],
      secondaryMuscles: ['Forearms'],
      muscleActivation: {'Biceps': 85.0, 'Forearms': 15.0},
    ),
    Exercise(
      id: 'dumbbell_curl',
      name: 'Dumbbell Curl',
      description:
          'A versatile bicep exercise that allows supination of the wrist for a peak contraction and helps correct imbalances.',
      instructions: '''1. Stand with a dumbbell in each hand at your sides, palms facing forward.
2. Curl one or both dumbbells up by flexing your elbows.
3. Rotate your wrist slightly outward (supinate) at the top for a peak squeeze.
4. Lower the dumbbells back down with control.
5. Keep your elbows pinned to your sides throughout.
6. Alternate arms or curl both together.''',
      difficulty: 'Beginner',
      equipment: 'Dumbbell',
      category: 'Isolation',
      primaryMuscles: ['Biceps'],
      secondaryMuscles: ['Forearms'],
      muscleActivation: {'Biceps': 85.0, 'Forearms': 15.0},
    ),
    Exercise(
      id: 'hammer_curl',
      name: 'Hammer Curl',
      description:
          'A neutral-grip curl that targets the brachialis and brachioradialis, building arm thickness and improving grip strength.',
      instructions: '''1. Stand with a dumbbell in each hand, palms facing your torso (neutral grip).
2. Curl the dumbbells up by flexing your elbows without rotating your wrists.
3. Keep your palms facing each other throughout the movement.
4. Squeeze at the top, then lower slowly.
5. Your upper arms should remain stationary beside your body.
6. This variation also strengthens the forearms and improves grip.''',
      difficulty: 'Beginner',
      equipment: 'Dumbbell',
      category: 'Isolation',
      primaryMuscles: ['Biceps'],
      secondaryMuscles: ['Forearms'],
      muscleActivation: {'Biceps': 70.0, 'Forearms': 30.0},
    ),
    Exercise(
      id: 'incline_dumbbell_curl',
      name: 'Incline Dumbbell Curl',
      description:
          'Performed on an incline bench, this curl places the biceps in a stretched position, promoting greater long-head activation.',
      instructions: '''1. Set a bench to a 45-60 degree incline.
2. Sit back and let your arms hang straight down with a dumbbell in each hand.
3. Curl the dumbbells up while keeping your upper arms stationary.
4. Squeeze your biceps at the top, then lower slowly.
5. The incline angle stretches the long head, increasing activation.
6. Use lighter weight than a standing curl due to the increased difficulty.''',
      difficulty: 'Intermediate',
      equipment: 'Dumbbell',
      category: 'Isolation',
      primaryMuscles: ['Biceps'],
      secondaryMuscles: ['Forearms'],
      muscleActivation: {'Biceps': 90.0, 'Forearms': 10.0},
    ),
    Exercise(
      id: 'preacher_curl',
      name: 'Preacher Curl',
      description:
          'A supported curl that eliminates momentum and isolates the biceps by fixing the upper arms against a pad.',
      instructions: '''1. Adjust the preacher bench so your armpits rest on top of the pad.
2. Grip the EZ-bar or dumbbell with an underhand grip.
3. Let your arms hang fully extended against the pad.
4. Curl the weight up by flexing your elbows.
5. Squeeze at the top, then lower slowly back to full extension.
6. Do not let your upper arms lift off the pad during the curl.''',
      difficulty: 'Beginner',
      equipment: 'Barbell',
      category: 'Isolation',
      primaryMuscles: ['Biceps'],
      secondaryMuscles: ['Forearms'],
      muscleActivation: {'Biceps': 90.0, 'Forearms': 10.0},
    ),
    Exercise(
      id: 'cable_curl',
      name: 'Cable Curl',
      description:
          'A cable bicep curl that provides constant tension through the full range, ideal for mind-muscle connection and peak contraction.',
      instructions: '''1. Attach a straight bar or EZ-bar to a low cable pulley.
2. Stand upright, gripping the bar with an underhand grip.
3. Curl the bar up by flexing your elbows, keeping them at your sides.
4. Squeeze your biceps hard at the top.
5. Lower the bar slowly, feeling constant tension from the cable.
6. This exercise works well for higher rep sets and drop sets.''',
      difficulty: 'Beginner',
      equipment: 'Cable',
      category: 'Isolation',
      primaryMuscles: ['Biceps'],
      secondaryMuscles: ['Forearms'],
      muscleActivation: {'Biceps': 90.0, 'Forearms': 10.0},
    ),
    Exercise(
      id: 'concentration_curl',
      name: 'Concentration Curl',
      description:
          'A seated single-arm curl that allows intense focus on the bicep peak by bracing the elbow against the inner thigh.',
      instructions: '''1. Sit on a bench with legs spread apart, holding a dumbbell in one hand.
2. Brace the back of your working arm against your inner thigh.
3. Curl the dumbbell up toward your shoulder.
4. Squeeze the bicep hard at the top, focusing on the peak.
5. Lower the dumbbell slowly to full extension.
6. Complete all reps on one side before switching arms.''',
      difficulty: 'Beginner',
      equipment: 'Dumbbell',
      category: 'Isolation',
      primaryMuscles: ['Biceps'],
      secondaryMuscles: ['Forearms'],
      muscleActivation: {'Biceps': 95.0, 'Forearms': 5.0},
    ),

    // ─── TRICEPS ────────────────────────────────────────────────────────
    Exercise(
      id: 'tricep_pushdown',
      name: 'Tricep Pushdown',
      description:
          'A cable isolation exercise that hammers the triceps with constant tension, excellent for building size and definition.',
      instructions: '''1. Attach a straight bar or rope to a high cable pulley.
2. Stand facing the cable machine and grip the attachment with an overhand grip.
3. Pin your elbows to your sides.
4. Push the attachment down until your arms are fully extended.
5. Squeeze your triceps at the bottom, then return slowly.
6. With a rope, spread the ends apart at the bottom for extra contraction.''',
      difficulty: 'Beginner',
      equipment: 'Cable',
      category: 'Isolation',
      primaryMuscles: ['Triceps'],
      secondaryMuscles: [],
      muscleActivation: {'Triceps': 95.0},
    ),
    Exercise(
      id: 'skull_crusher',
      name: 'Skull Crusher',
      description:
          'A lying tricep extension that heavily targets the long head of the triceps for impressive arm size.',
      instructions: '''1. Lie on a flat bench holding an EZ-bar or dumbbells with arms extended above your chest.
2. Keeping your upper arms fixed, lower the weight toward your forehead by bending your elbows.
3. Stop just above your forehead or slightly behind your head.
4. Extend your elbows to press the weight back up.
5. Keep your elbows pointing toward the ceiling throughout.
6. Use a spotter when learning this exercise for safety.''',
      difficulty: 'Intermediate',
      equipment: 'Barbell',
      category: 'Isolation',
      primaryMuscles: ['Triceps'],
      secondaryMuscles: [],
      muscleActivation: {'Triceps': 95.0},
    ),
    Exercise(
      id: 'overhead_tricep_extension',
      name: 'Overhead Tricep Extension',
      description:
          'An overhead extension that maximally stretches the long head of the triceps, critical for full arm development.',
      instructions: '''1. Stand or sit holding a dumbbell with both hands behind your head.
2. With your elbows pointing upward, extend your arms to press the dumbbell overhead.
3. Squeeze your triceps at the top of the movement.
4. Lower the dumbbell back behind your head with control.
5. Keep your elbows close to your head and pointed forward.
6. This can also be performed with a cable rope for constant tension.''',
      difficulty: 'Intermediate',
      equipment: 'Dumbbell',
      category: 'Isolation',
      primaryMuscles: ['Triceps'],
      secondaryMuscles: [],
      muscleActivation: {'Triceps': 95.0},
    ),
    Exercise(
      id: 'dips_triceps',
      name: 'Dips',
      description:
          'A bodyweight compound movement that heavily loads the triceps, chest, and front delts when performed with an upright torso.',
      instructions: '''1. Grip parallel bars and push yourself up to the starting position.
2. Keep your torso upright and elbows close to your body.
3. Lower yourself by bending your elbows until your upper arms are parallel to the floor.
4. Press back up to full arm extension.
5. Lean forward more to shift emphasis to the chest.
6. Add weight with a dip belt as you get stronger.''',
      difficulty: 'Intermediate',
      equipment: 'Bodyweight',
      category: 'Compound',
      primaryMuscles: ['Triceps'],
      secondaryMuscles: ['Chest', 'Front Delts'],
      muscleActivation: {'Triceps': 50.0, 'Chest': 30.0, 'Front Delts': 20.0},
    ),
    Exercise(
      id: 'close_grip_bench_press',
      name: 'Close Grip Bench Press',
      description:
          'A compound pressing movement with a narrow grip that shifts the load from the chest to the triceps.',
      instructions: '''1. Lie on a flat bench and grip the barbell with hands shoulder-width apart or narrower.
2. Unrack the bar and hold it over your chest.
3. Lower the bar to your lower chest, keeping your elbows close to your body.
4. Press the bar back up to full extension.
5. Your elbows should track close to your torso throughout.
6. This is one of the best compound movements for tricep mass.''',
      difficulty: 'Intermediate',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Triceps'],
      secondaryMuscles: ['Chest', 'Front Delts'],
      muscleActivation: {'Triceps': 55.0, 'Chest': 25.0, 'Front Delts': 20.0},
    ),
    Exercise(
      id: 'tricep_kickbacks',
      name: 'Tricep Kickbacks',
      description:
          'An isolation exercise that provides a strong contraction of the triceps at the top of the movement.',
      instructions: '''1. Stand or place one knee on a bench, holding a dumbbell in one hand.
2. Hinge forward at the hips until your torso is nearly parallel to the floor.
3. Keep your upper arm pinned to your side, elbow bent at 90 degrees.
4. Extend your forearm back until your arm is fully straight.
5. Squeeze your tricep hard at the top of the kickback.
6. Return to the starting position with control.''',
      difficulty: 'Beginner',
      equipment: 'Dumbbell',
      category: 'Isolation',
      primaryMuscles: ['Triceps'],
      secondaryMuscles: [],
      muscleActivation: {'Triceps': 95.0},
    ),

    // ─── QUADS ──────────────────────────────────────────────────────────
    Exercise(
      id: 'barbell_squat',
      name: 'Barbell Squat',
      description:
          'The barbell back squat is the most effective exercise for building leg mass, strength, and overall athletic power.',
      instructions: '''1. Position the bar on your upper traps and step back from the rack.
2. Stand with feet shoulder-width apart, toes pointed slightly outward.
3. Brace your core, push your hips back, and bend your knees.
4. Descend until your hip crease is at or below your knees.
5. Drive through your whole foot to stand back up.
6. Keep your chest up and knees tracking over your toes throughout.''',
      difficulty: 'Intermediate',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Quads'],
      secondaryMuscles: ['Glutes', 'Hamstrings', 'Core'],
      muscleActivation: {'Quads': 50.0, 'Glutes': 25.0, 'Hamstrings': 15.0, 'Core': 10.0},
    ),
    Exercise(
      id: 'leg_press',
      name: 'Leg Press',
      description:
          'A machine exercise that allows you to safely load the quads with heavy weight without the balance demands of squats.',
      instructions: '''1. Sit in the leg press machine with your back flat against the pad.
2. Place your feet shoulder-width apart on the platform.
3. Release the safety locks and lower the platform by bending your knees.
4. Lower until your knees reach about 90 degrees.
5. Press the platform back up without locking your knees.
6. Adjust foot position to target different muscles (higher = glutes, lower = quads).''',
      difficulty: 'Beginner',
      equipment: 'Machine',
      category: 'Compound',
      primaryMuscles: ['Quads'],
      secondaryMuscles: ['Glutes', 'Hamstrings'],
      muscleActivation: {'Quads': 60.0, 'Glutes': 25.0, 'Hamstrings': 15.0},
    ),
    Exercise(
      id: 'walking_lunges',
      name: 'Walking Lunges',
      description:
          'A unilateral leg exercise that builds quad strength, balance, and coordination while torching calories.',
      instructions: '''1. Stand tall with a dumbbell in each hand or a barbell on your back.
2. Step forward with one leg into a long stride.
3. Lower your back knee toward the floor until both knees are at 90 degrees.
4. Push off your front foot and step your back foot forward.
5. Alternate legs with each step, walking forward.
6. Keep your torso upright and core braced throughout.''',
      difficulty: 'Intermediate',
      equipment: 'Dumbbell',
      category: 'Compound',
      primaryMuscles: ['Quads'],
      secondaryMuscles: ['Glutes', 'Hamstrings'],
      muscleActivation: {'Quads': 50.0, 'Glutes': 30.0, 'Hamstrings': 20.0},
    ),
    Exercise(
      id: 'leg_extension',
      name: 'Leg Extension',
      description:
          'A machine isolation exercise that directly targets the quadriceps, ideal for pre-exhaust or finishing the legs.',
      instructions: '''1. Sit in the leg extension machine with the pad resting on your lower shins.
2. Grip the handles on the sides for stability.
3. Extend your legs upward by contracting your quads.
4. Fully straighten your knees and squeeze at the top.
5. Lower the weight slowly, resisting the eccentric.
6. Avoid using momentum; control every rep.''',
      difficulty: 'Beginner',
      equipment: 'Machine',
      category: 'Isolation',
      primaryMuscles: ['Quads'],
      secondaryMuscles: [],
      muscleActivation: {'Quads': 95.0},
    ),
    Exercise(
      id: 'bulgarian_split_squat',
      name: 'Bulgarian Split Squat',
      description:
          'A challenging unilateral exercise that builds single-leg strength, balance, and quad-glute development.',
      instructions: '''1. Stand a few feet in front of a bench with your back to it.
2. Place the top of one foot on the bench behind you.
3. Hold a dumbbell in each hand and lower into a lunge.
4. Descend until your front thigh is parallel to the floor.
5. Drive through your front foot to return to the start.
6. Keep your front knee tracking over your toes and torso upright.''',
      difficulty: 'Advanced',
      equipment: 'Dumbbell',
      category: 'Compound',
      primaryMuscles: ['Quads'],
      secondaryMuscles: ['Glutes', 'Hamstrings'],
      muscleActivation: {'Quads': 55.0, 'Glutes': 30.0, 'Hamstrings': 15.0},
    ),
    Exercise(
      id: 'front_squat',
      name: 'Front Squat',
      description:
          'A barbell squat variation with the bar in front of the body, placing more emphasis on the quads and upper back.',
      instructions: '''1. Clean the bar to your front delts or use a cross-arm grip.
2. Stand with feet shoulder-width apart, elbows high.
3. Squat down while keeping your torso as upright as possible.
4. Descend until your hip crease is below your knees.
5. Drive up through your heels, keeping your elbows elevated.
6. This variation demands more quad engagement and core stability.''',
      difficulty: 'Advanced',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Quads'],
      secondaryMuscles: ['Glutes', 'Core', 'Upper Back'],
      muscleActivation: {'Quads': 60.0, 'Glutes': 20.0, 'Core': 10.0, 'Upper Back': 10.0},
    ),
    Exercise(
      id: 'goblet_squat',
      name: 'Goblet Squat',
      description:
          'A beginner-friendly squat variation holding a dumbbell or kettlebell at chest height, promoting excellent squat form.',
      instructions: '''1. Hold a dumbbell or kettlebell vertically at chest height with both hands.
2. Stand with feet shoulder-width apart, toes turned out slightly.
3. Squat down by pushing your hips back and bending your knees.
4. Descend until your elbows touch the inside of your knees.
5. Drive back up to standing, keeping your chest lifted.
6. The front-loaded weight acts as a counterbalance, making it easier to stay upright.''',
      difficulty: 'Beginner',
      equipment: 'Dumbbell',
      category: 'Compound',
      primaryMuscles: ['Quads'],
      secondaryMuscles: ['Glutes', 'Core'],
      muscleActivation: {'Quads': 55.0, 'Glutes': 25.0, 'Core': 20.0},
    ),

    // ─── HAMSTRINGS ─────────────────────────────────────────────────────
    Exercise(
      id: 'romanian_deadlift',
      name: 'Romanian Deadlift',
      description:
          'A hip-hinge exercise that heavily targets the hamstrings and glutes, building posterior chain strength and flexibility.',
      instructions: '''1. Stand with feet hip-width apart, holding a barbell at arm's length.
2. Push your hips back while keeping a slight bend in your knees.
3. Lower the bar along your legs until you feel a deep hamstring stretch.
4. Drive your hips forward to return to the starting position.
5. Keep your back flat and the bar close to your body throughout.
6. Focus on the hip hinge, not knee bending, to maximise hamstring activation.''',
      difficulty: 'Intermediate',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Hamstrings'],
      secondaryMuscles: ['Glutes', 'Lower Back'],
      muscleActivation: {'Hamstrings': 55.0, 'Glutes': 30.0, 'Lower Back': 15.0},
    ),
    Exercise(
      id: 'lying_leg_curl',
      name: 'Lying Leg Curl',
      description:
          'A machine exercise that isolates the hamstrings through knee flexion, great for building detail and separation.',
      instructions: '''1. Lie face-down on the leg curl machine with the pad behind your ankles.
2. Grip the handles or pad for stability.
3. Curl your legs up toward your glutes by flexing your knees.
4. Squeeze your hamstrings at the top of the movement.
5. Lower the weight slowly back to the starting position.
6. Avoid lifting your hips off the pad during the curl.''',
      difficulty: 'Beginner',
      equipment: 'Machine',
      category: 'Isolation',
      primaryMuscles: ['Hamstrings'],
      secondaryMuscles: ['Calves'],
      muscleActivation: {'Hamstrings': 90.0, 'Calves': 10.0},
    ),
    Exercise(
      id: 'seated_leg_curl',
      name: 'Seated Leg Curl',
      description:
          'A seated machine variation that targets the hamstrings with a different hip angle than the lying version.',
      instructions: '''1. Sit in the leg curl machine with your back against the pad.
2. Adjust the thigh pad so it sits firmly on top of your legs.
3. Position the ankle pad behind your lower legs.
4. Curl the weight down by flexing your knees.
5. Squeeze your hamstrings at the bottom, then return slowly.
6. The seated position pre-stretches the hamstrings for greater activation.''',
      difficulty: 'Beginner',
      equipment: 'Machine',
      category: 'Isolation',
      primaryMuscles: ['Hamstrings'],
      secondaryMuscles: ['Calves'],
      muscleActivation: {'Hamstrings': 90.0, 'Calves': 10.0},
    ),
    Exercise(
      id: 'good_mornings',
      name: 'Good Mornings',
      description:
          'A barbell hip-hinge exercise that strengthens the hamstrings, glutes, and spinal erectors when performed with proper form.',
      instructions: '''1. Stand with feet shoulder-width apart, bar on your upper back like a squat.
2. Push your hips back and hinge forward at the waist.
3. Lower your torso until it is roughly parallel to the floor.
4. Feel the stretch in your hamstrings, then drive your hips forward.
5. Return to the upright position by squeezing your glutes.
6. Start light and master the hip hinge before adding weight.''',
      difficulty: 'Intermediate',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Hamstrings'],
      secondaryMuscles: ['Lower Back', 'Glutes'],
      muscleActivation: {'Hamstrings': 50.0, 'Lower Back': 30.0, 'Glutes': 20.0},
    ),
    Exercise(
      id: 'nordic_curl',
      name: 'Nordic Curl',
      description:
          'An extremely challenging bodyweight exercise that builds eccentric hamstring strength and helps prevent hamstring injuries.',
      instructions: '''1. Kneel on a padded surface with your ankles secured under a heavy object or by a partner.
2. Keep your body in a straight line from knees to head.
3. Slowly lower your torso toward the floor using only your hamstrings.
4. Resist the descent as long as possible before catching yourself with your hands.
5. Push back up or have a partner help you return to the start.
6. This is an advanced exercise; regress by reducing the range of motion.''',
      difficulty: 'Advanced',
      equipment: 'Bodyweight',
      category: 'Isolation',
      primaryMuscles: ['Hamstrings'],
      secondaryMuscles: ['Glutes', 'Core'],
      muscleActivation: {'Hamstrings': 90.0, 'Glutes': 5.0, 'Core': 5.0},
    ),

    // ─── GLUTES ─────────────────────────────────────────────────────────
    Exercise(
      id: 'hip_thrust',
      name: 'Hip Thrust',
      description:
          'The gold standard glute-building exercise, using a barbell across the hips to maximally load the glutes at peak contraction.',
      instructions: '''1. Sit on the floor with your upper back against a bench.
2. Roll a barbell over your hips, using a pad for comfort.
3. Plant your feet flat on the floor, shoulder-width apart.
4. Drive your hips upward until your body forms a straight line from knees to shoulders.
5. Squeeze your glutes hard at the top for 1-2 seconds.
6. Lower your hips back down with control and repeat.''',
      difficulty: 'Intermediate',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Glutes'],
      secondaryMuscles: ['Hamstrings', 'Core'],
      muscleActivation: {'Glutes': 75.0, 'Hamstrings': 15.0, 'Core': 10.0},
    ),
    Exercise(
      id: 'cable_pull_through',
      name: 'Cable Pull-through',
      description:
          'A cable hip-hinge exercise that teaches proper glute activation through a full range of motion with constant tension.',
      instructions: '''1. Face away from a low cable pulley with a rope attachment between your legs.
2. Stand with feet shoulder-width apart, holding the rope behind you.
3. Push your hips back and hinge forward, letting the cable pull you into a stretch.
4. Drive your hips forward forcefully, squeezing your glutes at the top.
5. Stand tall with a full glute contraction.
6. Control the return by hinging back slowly.''',
      difficulty: 'Beginner',
      equipment: 'Cable',
      category: 'Compound',
      primaryMuscles: ['Glutes'],
      secondaryMuscles: ['Hamstrings'],
      muscleActivation: {'Glutes': 65.0, 'Hamstrings': 35.0},
    ),
    Exercise(
      id: 'glute_bridge',
      name: 'Glute Bridge',
      description:
          'A bodyweight exercise that activates and strengthens the glutes, excellent for beginners and warm-ups.',
      instructions: '''1. Lie on your back with knees bent and feet flat on the floor, hip-width apart.
2. Place your arms at your sides with palms down.
3. Drive through your heels to lift your hips toward the ceiling.
4. Squeeze your glutes at the top, forming a straight line from knees to shoulders.
5. Hold the top position for 1-2 seconds.
6. Lower your hips back to the floor with control.''',
      difficulty: 'Beginner',
      equipment: 'Bodyweight',
      category: 'Isolation',
      primaryMuscles: ['Glutes'],
      secondaryMuscles: ['Hamstrings', 'Core'],
      muscleActivation: {'Glutes': 80.0, 'Hamstrings': 15.0, 'Core': 5.0},
    ),
    Exercise(
      id: 'sumo_deadlift',
      name: 'Sumo Deadlift',
      description:
          'A wide-stance deadlift variation that shifts emphasis from the lower back to the glutes, adductors, and quads.',
      instructions: '''1. Stand with feet wider than shoulder-width, toes pointed outward at 30-45 degrees.
2. Grip the bar with a narrow, overhand or mixed grip inside your knees.
3. Push your hips back and bend your knees to reach the bar.
4. Flatten your back, brace your core, and pull the bar off the floor.
5. Lock out by driving your hips forward and standing tall.
6. The wider stance reduces lower back strain while targeting the glutes.''',
      difficulty: 'Advanced',
      equipment: 'Barbell',
      category: 'Compound',
      primaryMuscles: ['Glutes'],
      secondaryMuscles: ['Hamstrings', 'Quads', 'Lower Back'],
      muscleActivation: {'Glutes': 35.0, 'Hamstrings': 25.0, 'Quads': 25.0, 'Lower Back': 15.0},
    ),

    // ─── CALVES ─────────────────────────────────────────────────────────
    Exercise(
      id: 'standing_calf_raise',
      name: 'Standing Calf Raise',
      description:
          'A standing exercise that targets the gastrocnemius, building calf size and explosive power for running and jumping.',
      instructions: '''1. Stand on a calf raise machine or on the edge of a step.
2. Place the balls of your feet on the edge, heels hanging off.
3. Let your heels drop below the step for a full stretch.
4. Press up onto your toes as high as possible.
5. Squeeze your calves at the top for a 1-2 second hold.
6. Lower back down slowly, maximising the stretch at the bottom.''',
      difficulty: 'Beginner',
      equipment: 'Machine',
      category: 'Isolation',
      primaryMuscles: ['Calves'],
      secondaryMuscles: [],
      muscleActivation: {'Calves': 95.0},
    ),
    Exercise(
      id: 'seated_calf_raise',
      name: 'Seated Calf Raise',
      description:
          'A seated machine exercise that isolates the soleus, a deeper calf muscle important for endurance and ankle stability.',
      instructions: '''1. Sit in the seated calf raise machine with the pad on your lower thighs.
2. Place the balls of your feet on the foot platform.
3. Release the safety bar and let your heels drop for a deep stretch.
4. Press up onto your toes, contracting your calves.
5. Hold the top position briefly, then lower slowly.
6. The seated position targets the soleus more than the standing version.''',
      difficulty: 'Beginner',
      equipment: 'Machine',
      category: 'Isolation',
      primaryMuscles: ['Calves'],
      secondaryMuscles: [],
      muscleActivation: {'Calves': 95.0},
    ),
    Exercise(
      id: 'donkey_calf_raise',
      name: 'Donkey Calf Raise',
      description:
          'A bent-over calf raise that provides a deep pre-stretch of the gastrocnemius, stimulating more calf growth.',
      instructions: '''1. Stand on a raised platform with the balls of your feet on the edge.
2. Bend forward at the hips so your torso is roughly parallel to the floor.
3. Have a partner sit on your lower back or use a donkey calf raise machine.
4. Let your heels drop below the platform for a deep stretch.
5. Press up onto your toes as high as possible.
6. Squeeze at the top, then lower slowly.''',
      difficulty: 'Intermediate',
      equipment: 'Bodyweight',
      category: 'Isolation',
      primaryMuscles: ['Calves'],
      secondaryMuscles: [],
      muscleActivation: {'Calves': 95.0},
    ),

    // ─── CORE ───────────────────────────────────────────────────────────
    Exercise(
      id: 'plank',
      name: 'Plank',
      description:
          'An isometric core exercise that builds endurance and stability across the entire midsection without any equipment.',
      instructions: '''1. Start face-down on the floor, then prop yourself up on your forearms and toes.
2. Keep your elbows directly under your shoulders.
3. Form a straight line from your head to your heels.
4. Engage your core by drawing your navel toward your spine.
5. Hold the position without letting your hips sag or pike up.
6. Aim for time-based sets, gradually increasing duration.''',
      difficulty: 'Beginner',
      equipment: 'Bodyweight',
      category: 'Isolation',
      primaryMuscles: ['Core'],
      secondaryMuscles: ['Shoulders'],
      muscleActivation: {'Core': 90.0, 'Shoulders': 10.0},
    ),
    Exercise(
      id: 'crunches',
      name: 'Crunches',
      description:
          'A classic abdominal exercise that isolates the rectus abdominis through a partial range of motion.',
      instructions: '''1. Lie on your back with knees bent and feet flat on the floor.
2. Place your hands behind your head or across your chest.
3. Lift your shoulder blades off the floor by contracting your abs.
4. Focus on curling your ribcage toward your pelvis, not just lifting your head.
5. Hold the top position briefly, then lower slowly.
6. Keep your lower back pressed into the floor throughout.''',
      difficulty: 'Beginner',
      equipment: 'Bodyweight',
      category: 'Isolation',
      primaryMuscles: ['Core'],
      secondaryMuscles: [],
      muscleActivation: {'Core': 95.0},
    ),
    Exercise(
      id: 'cable_woodchop',
      name: 'Cable Woodchop',
      description:
          'A rotational cable exercise that builds core power and strengthens the obliques through a functional movement pattern.',
      instructions: '''1. Set a cable pulley to the highest or lowest position.
2. Stand sideways to the machine and grip the handle with both hands.
3. With arms extended, pull the cable across your body in a chopping motion.
4. Rotate your torso and pivot your back foot as you pull.
5. Control the cable back to the starting position.
6. Perform all reps on one side before switching.''',
      difficulty: 'Intermediate',
      equipment: 'Cable',
      category: 'Compound',
      primaryMuscles: ['Core'],
      secondaryMuscles: ['Shoulders'],
      muscleActivation: {'Core': 80.0, 'Shoulders': 20.0},
    ),
    Exercise(
      id: 'hanging_leg_raise',
      name: 'Hanging Leg Raise',
      description:
          'An advanced core exercise that targets the lower abs and hip flexors while building serious grip strength.',
      instructions: '''1. Hang from a pull-up bar with an overhand grip, arms fully extended.
2. Keep your legs straight or slightly bent.
3. Raise your legs until they are parallel to the floor (or higher).
4. Focus on curling your pelvis upward, not just lifting your legs.
5. Lower your legs slowly without swinging.
6. Bend your knees to make the exercise easier if needed.''',
      difficulty: 'Advanced',
      equipment: 'Bodyweight',
      category: 'Isolation',
      primaryMuscles: ['Core'],
      secondaryMuscles: ['Forearms'],
      muscleActivation: {'Core': 85.0, 'Forearms': 15.0},
    ),
    Exercise(
      id: 'ab_wheel_rollout',
      name: 'Ab Wheel Rollout',
      description:
          'A challenging anti-extension exercise that trains the entire core through a long lever arm under tension.',
      instructions: '''1. Kneel on the floor and grip the ab wheel handles.
2. Start with the wheel directly under your shoulders.
3. Roll the wheel forward, extending your body toward the floor.
4. Go as far as you can while maintaining a flat back.
5. Pull the wheel back toward your knees using your core.
6. Keep your hips locked and avoid arching your lower back.''',
      difficulty: 'Advanced',
      equipment: 'Bodyweight',
      category: 'Compound',
      primaryMuscles: ['Core'],
      secondaryMuscles: ['Shoulders', 'Lats'],
      muscleActivation: {'Core': 80.0, 'Shoulders': 10.0, 'Lats': 10.0},
    ),
    Exercise(
      id: 'russian_twist',
      name: 'Russian Twist',
      description:
          'A seated rotational exercise that targets the obliques and transverse abdominis through rapid side-to-side movement.',
      instructions: '''1. Sit on the floor with knees bent and feet hovering slightly off the ground.
2. Lean your torso back to about 45 degrees, keeping your back straight.
3. Hold a weight or medicine ball with both hands at chest height.
4. Rotate your torso to the right, bringing the weight beside your hip.
5. Rotate to the left side in a controlled manner.
6. Keep your core tight and feet elevated throughout.''',
      difficulty: 'Intermediate',
      equipment: 'Bodyweight',
      category: 'Isolation',
      primaryMuscles: ['Core'],
      secondaryMuscles: [],
      muscleActivation: {'Core': 95.0},
    ),
    Exercise(
      id: 'side_plank',
      name: 'Side Plank',
      description:
          'An isometric lateral core exercise that strengthens the obliques and quadratus lumborum for anti-lateral flexion stability.',
      instructions: '''1. Lie on your side with your elbow directly under your shoulder.
2. Stack your feet on top of each other or stagger them for balance.
3. Lift your hips off the floor, forming a straight line from head to feet.
4. Hold the position without letting your hips drop.
5. Keep your core engaged and breathe steadily.
6. Hold for time, then switch sides.''',
      difficulty: 'Beginner',
      equipment: 'Bodyweight',
      category: 'Isolation',
      primaryMuscles: ['Core'],
      secondaryMuscles: ['Shoulders'],
      muscleActivation: {'Core': 85.0, 'Shoulders': 15.0},
    ),
  ];

  static List<Exercise> searchExercises(String query) {
    final lower = query.toLowerCase();
    return allExercises.where((e) {
      if (e.name.toLowerCase().contains(lower)) return true;
      if (e.primaryMuscles.any((m) => m.toLowerCase().contains(lower))) return true;
      if (e.secondaryMuscles.any((m) => m.toLowerCase().contains(lower))) return true;
      if (e.equipment.toLowerCase().contains(lower)) return true;
      return false;
    }).toList();
  }

  static List<Exercise> getExercisesByMuscle(String muscle) {
    final lower = muscle.toLowerCase();
    return allExercises.where((e) {
      return e.primaryMuscles.any((m) => m.toLowerCase() == lower) ||
          e.secondaryMuscles.any((m) => m.toLowerCase() == lower);
    }).toList();
  }
}
