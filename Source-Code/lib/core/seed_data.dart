import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';
import '../models/safety_poster.dart';

class SeedData {
  static const List<SafetyPoster> posters = [
    // Fire Safety
    SafetyPoster(
      id: 'fire_extinguisher',
      title: 'Fire Extinguisher Location',
      category: PosterCategory.fireSafety,
      signType: SafetySignType.fireEquipment,
      summary: 'Marks the nearest portable fire extinguisher and its class.',
      description:
          'Red square fire equipment signs quickly guide employees to the closest extinguisher during a small, contained fire.',
      actionSteps: [
        'Pull the safety pin firmly.',
        'Aim the nozzle at the base of the fire.',
        'Squeeze the handle slowly and evenly.',
        'Sweep from side to side until extinguished, or evacuate immediately if it spreads.',
      ],
      officeLocationExample: 'Near pantry entrances, printer hubs, and stairwell doors.',
      icon: Icons.fire_extinguisher_rounded,
    ),
    SafetyPoster(
      id: 'fire_alarm_pull',
      title: 'Fire Alarm Call Point',
      category: PosterCategory.fireSafety,
      signType: SafetySignType.fireEquipment,
      summary: 'Shows where to trigger the building-wide fire alarm.',
      description:
          'Manual call points alert all floors and automatically notify building security or emergency services when activated.',
      actionSteps: [
        'Break the glass or lift the protective cover and press firmly.',
        'Only attempt to fight a fire if it is small and your exit is clear.',
        'Alert nearby colleagues and evacuate using the stairs.',
      ],
      officeLocationExample: 'Beside every floor corridor exit and lobby door.',
      icon: Icons.notifications_active_rounded,
    ),
    // Electrical
    SafetyPoster(
      id: 'high_voltage',
      title: 'High Voltage Hazard',
      category: PosterCategory.electrical,
      signType: SafetySignType.warning,
      summary: 'Warns of live electrical panels and shock hazards.',
      description:
          'Yellow triangle warning signs indicate areas where exposed or high-voltage equipment can cause severe shock or arc flash.',
      actionSteps: [
        'Keep the area at least 1 meter clear of boxes and furniture.',
        'Never open panel doors unless you are an authorized technician.',
        'Report frayed cables, sparks, or burning smells immediately.',
      ],
      officeLocationExample: 'Server rooms, IT closets, and main breaker panels.',
      icon: Icons.bolt_rounded,
    ),
    SafetyPoster(
      id: 'no_overloaded_sockets',
      title: 'Do Not Overload Sockets',
      category: PosterCategory.electrical,
      signType: SafetySignType.prohibition,
      summary: 'Prohibits daisy-chaining power strips or overloading outlets.',
      description:
          'Overloaded extension cords overheat quietly under desks and are one of the most common causes of office electrical fires.',
      actionSteps: [
        'Plug high-draw devices (heaters, kettles, microwaves) directly into wall outlets.',
        'Never plug one power strip into another power strip.',
        'Unplug damaged adapters and notify Facilities.',
      ],
      officeLocationExample: 'Hot-desking pods, conference tables, and breakrooms.',
      icon: Icons.power_off_rounded,
    ),
    // Ergonomics
    SafetyPoster(
      id: 'desk_posture',
      title: 'Ergonomic Workstation Setup',
      category: PosterCategory.ergonomics,
      signType: SafetySignType.mandatory,
      summary: 'Guides healthy monitor, chair, and keyboard alignment.',
      description:
          'Proper desk posture reduces neck strain, lower back pain, and repetitive strain injuries during long office days.',
      actionSteps: [
        'Position the top of your monitor at or slightly below eye level.',
        'Keep feet flat on the floor with knees around a 90° angle.',
        'Keep wrists neutral and elbows close to your body while typing.',
      ],
      officeLocationExample: 'Open-plan desk areas and onboarding welcome boards.',
      icon: Icons.chair_rounded,
    ),
    SafetyPoster(
      id: 'screen_break_20',
      title: '20-20-20 Eye Break Rule',
      category: PosterCategory.ergonomics,
      signType: SafetySignType.mandatory,
      summary: 'Reminds employees to rest their eyes and stretch regularly.',
      description:
          'Continuous screen focus causes digital eye strain and fatigue. Micro-breaks restore comfort and focus.',
      actionSteps: [
        'Every 20 minutes, look at an object 20 feet away.',
        'Hold your gaze for at least 20 seconds and blink slowly.',
        'Stand up and stretch briefly once every hour.',
      ],
      officeLocationExample: 'Monitor frames, shared team walls, and focus rooms.',
      icon: Icons.visibility_rounded,
    ),
    // Emergency Exit
    SafetyPoster(
      id: 'emergency_exit',
      title: 'Emergency Exit Route',
      category: PosterCategory.emergencyExit,
      signType: SafetySignType.safeCondition,
      summary: 'Points along the safest path to the nearest exterior exit.',
      description:
          'Green running-person exit signs stay illuminated during power outages to guide everyone out quickly and calmly.',
      actionSteps: [
        'Follow the green arrow along the shortest unobstructed path.',
        'Walk briskly—do not run or push.',
        'Proceed straight to the designated outdoor assembly point.',
      ],
      officeLocationExample: 'Hallway ceilings, corner intersections, and exit doors.',
      icon: Icons.exit_to_app_rounded,
    ),
    SafetyPoster(
      id: 'no_elevator_fire',
      title: 'Do Not Use Elevators in Fire',
      category: PosterCategory.emergencyExit,
      signType: SafetySignType.prohibition,
      summary: 'Forbids elevator use during fire or power emergencies.',
      description:
          'Elevators can stall between floors or open directly onto a smoke-filled level during a fire emergency.',
      actionSteps: [
        'Always use the nearest marked emergency stairwell.',
        'Assist visitors or colleagues who may need extra time.',
        'Report any mobility assistance needs at the assembly point.',
      ],
      officeLocationExample: 'Elevator lobbies on every floor.',
      icon: Icons.elevator_rounded,
    ),
    // First Aid
    SafetyPoster(
      id: 'first_aid_kit',
      title: 'First Aid Station',
      category: PosterCategory.firstAid,
      signType: SafetySignType.safeCondition,
      summary: 'Identifies where bandages, antiseptics, and first aid supplies live.',
      description:
          'A green cross sign marks stocked medical supplies for treating minor cuts, burns, sprains, and sudden illness.',
      actionSteps: [
        'Use clean gloves before treating any wound.',
        'Call emergency services immediately for severe injuries or fainting.',
        'Notify the office first-aider so used supplies can be restocked.',
      ],
      officeLocationExample: 'Reception desk, main pantry, and floor utility zones.',
      icon: Icons.medical_services_rounded,
    ),
    SafetyPoster(
      id: 'aed_location',
      title: 'AED Defibrillator',
      category: PosterCategory.firstAid,
      signType: SafetySignType.safeCondition,
      summary: 'Marks the automated external defibrillator for cardiac emergencies.',
      description:
          'AED units provide step-by-step voice prompts so any employee can deliver life-saving support before paramedics arrive.',
      actionSteps: [
        'Ask a colleague to call emergency services immediately.',
        'Power on the AED and follow its voice instructions.',
        'Attach the pads firmly to the bare chest and stand clear during analysis.',
      ],
      officeLocationExample: 'Main lobby, ground-floor security desk, and gym.',
      icon: Icons.monitor_heart_rounded,
    ),
    // Mandatory
    SafetyPoster(
      id: 'wear_id_badge',
      title: 'Display ID Badge at All Times',
      category: PosterCategory.mandatory,
      signType: SafetySignType.mandatory,
      summary: 'Requires visible employee or visitor identification on-site.',
      description:
          'Visible badges help security and employees verify authorized access and support accurate headcounts during drills.',
      actionSteps: [
        'Wear your badge clearly above the waist inside the office.',
        'Never lend your access card or let strangers tailgate through doors.',
        'Report a lost badge to Security right away.',
      ],
      officeLocationExample: 'Lobby turnstiles and restricted floor entrances.',
      icon: Icons.badge_rounded,
    ),
    SafetyPoster(
      id: 'keep_aisles_clear',
      title: 'Keep Walkways Clear',
      category: PosterCategory.mandatory,
      signType: SafetySignType.mandatory,
      summary: 'Requires corridors and exit paths to stay free of obstacles.',
      description:
          'Cluttered hallways create tripping hazards and slow down emergency evacuations for everyone.',
      actionSteps: [
        'Store delivery boxes, bags, and cables in designated areas.',
        'Report spilled liquids or loose floor mats immediately.',
        'Keep fire doors closed and never prop them open with wedges.',
      ],
      officeLocationExample: 'Shared corridors, mailrooms, and stairwell landings.',
      icon: Icons.directions_walk_rounded,
    ),
  ];

  static const List<QuizQuestion> questions = [
    QuizQuestion(
      id: 'q1',
      posterId: 'fire_extinguisher',
      category: PosterCategory.fireSafety,
      prompt: 'What does the "A" in the PASS fire extinguisher method stand for?',
      options: [
        'Alert the manager first',
        'Aim the nozzle at the base of the fire',
        'Activate the water sprinkler',
        'Air out the room immediately',
      ],
      correctOptionIndex: 1,
      explanation: 'PASS stands for Pull, Aim (at the base), Squeeze, and Sweep side to side.',
    ),
    QuizQuestion(
      id: 'q2',
      posterId: 'fire_alarm_pull',
      category: PosterCategory.fireSafety,
      prompt: 'What color is a standard fire equipment location sign?',
      options: ['Yellow triangle', 'Blue circle', 'Red square', 'Green rectangle'],
      correctOptionIndex: 2,
      explanation: 'Fire equipment signs use a red square/rectangle so they stand out in emergencies.',
    ),
    QuizQuestion(
      id: 'q3',
      posterId: 'high_voltage',
      category: PosterCategory.electrical,
      prompt: 'How much clearance should you keep in front of electrical panels?',
      options: ['No clearance needed', 'At least 1 meter', '10 centimeters', 'Only on weekends'],
      correctOptionIndex: 1,
      explanation: 'Keeping at least 1 meter clear allows safe, immediate access for technicians.',
    ),
    QuizQuestion(
      id: 'q4',
      posterId: 'no_overloaded_sockets',
      category: PosterCategory.electrical,
      prompt: 'Which practice is strictly prohibited for office power strips?',
      options: [
        'Plugging in a laptop charger',
        'Daisy-chaining one power strip into another',
        'Using surge protection',
        'Labeling cords neatly',
      ],
      correctOptionIndex: 1,
      explanation: 'Daisy-chaining power strips overloads the circuit and can cause electrical fires.',
    ),
    QuizQuestion(
      id: 'q5',
      posterId: 'desk_posture',
      category: PosterCategory.ergonomics,
      prompt: 'Where should the top of your computer monitor be positioned?',
      options: [
        'Well above your head',
        'At or slightly below eye level',
        'Below keyboard level',
        'Tilted sideways',
      ],
      correctOptionIndex: 1,
      explanation: 'Keeping the top at or slightly below eye level prevents neck strain.',
    ),
    QuizQuestion(
      id: 'q6',
      posterId: 'screen_break_20',
      category: PosterCategory.ergonomics,
      prompt: 'What does the 20-20-20 rule recommend?',
      options: [
        'Work 20 hours, sleep 20 minutes',
        'Every 20 minutes, look 20 feet away for 20 seconds',
        'Take 20 sips of water every 20 seconds',
        'Lower brightness by 20% every 20 days',
      ],
      correctOptionIndex: 1,
      explanation: 'Looking 20 feet away for 20 seconds every 20 minutes relieves digital eye strain.',
    ),
    QuizQuestion(
      id: 'q7',
      posterId: 'emergency_exit',
      category: PosterCategory.emergencyExit,
      prompt: 'What does a green square/rectangle safety sign usually indicate?',
      options: [
        'Prohibited action',
        'High voltage warning',
        'Safe condition or emergency exit',
        'Mandatory PPE',
      ],
      correctOptionIndex: 2,
      explanation: 'Green signs mark emergency exits, escape routes, and first aid stations.',
    ),
    QuizQuestion(
      id: 'q8',
      posterId: 'no_elevator_fire',
      category: PosterCategory.emergencyExit,
      prompt: 'During a fire alarm, how should you leave an upper floor?',
      options: [
        'Take the fastest elevator',
        'Use the marked emergency stairwell',
        'Wait inside a meeting room',
        'Prop the fire door open',
      ],
      correctOptionIndex: 1,
      explanation: 'Never use elevators during a fire; always take the stairs to the assembly point.',
    ),
    QuizQuestion(
      id: 'q9',
      posterId: 'first_aid_kit',
      category: PosterCategory.firstAid,
      prompt: 'What should you do after using items from the office first aid kit?',
      options: [
        'Nothing, just close the box',
        'Throw away the kit',
        'Notify the first-aider so supplies can be restocked',
        'Hide the empty wrappers',
      ],
      correctOptionIndex: 2,
      explanation: 'Restocking ensures the kit is ready for the next emergency.',
    ),
    QuizQuestion(
      id: 'q10',
      posterId: 'aed_location',
      category: PosterCategory.firstAid,
      prompt: 'Who is allowed to operate an office AED defibrillator?',
      options: [
        'Only licensed surgeons',
        'Any employee following its voice prompts in an emergency',
        'Only the IT team',
        'Nobody without a building permit',
      ],
      correctOptionIndex: 1,
      explanation: 'Modern AEDs give clear voice prompts designed for any bystander to use safely.',
    ),
    QuizQuestion(
      id: 'q11',
      posterId: 'wear_id_badge',
      category: PosterCategory.mandatory,
      prompt: 'What does a blue circle safety sign communicate?',
      options: [
        'A warning hazard',
        'A mandatory required action',
        'A prohibition',
        'Fire equipment location',
      ],
      correctOptionIndex: 1,
      explanation: 'Blue circle signs indicate actions you must follow, like wearing ID badges.',
    ),
    QuizQuestion(
      id: 'q12',
      posterId: 'keep_aisles_clear',
      category: PosterCategory.mandatory,
      prompt: 'Why must corridors and stairwell landings stay clear of boxes?',
      options: [
        'To prevent tripping and ensure fast evacuation',
        'To make the hallway echo more',
        'So deliveries stay warmer',
        'For decorative purposes only',
      ],
      correctOptionIndex: 0,
      explanation: 'Blocked walkways slow evacuations and create serious slip/trip hazards.',
    ),
  ];

  static SafetyPoster? findPosterById(String id) {
    for (final poster in posters) {
      if (poster.id == id) return poster;
    }
    return null;
  }

  static List<SafetyPoster> postersByCategory(PosterCategory category) {
    return posters.where((p) => p.category == category).toList();
  }

  static List<QuizQuestion> questionsByCategory(PosterCategory? category) {
    if (category == null) return List<QuizQuestion>.from(questions);
    return questions.where((q) => q.category == category).toList();
  }
}
