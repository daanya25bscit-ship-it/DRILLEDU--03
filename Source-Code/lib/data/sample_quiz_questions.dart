import '../models/quiz_question.dart';

const List<QuizQuestion> sampleQuizQuestions = [
  // Fire Drill (4 questions)
  QuizQuestion(
    id: 'fire_q1',
    topicId: 'fire_drill',
    question: 'What should you do immediately when the fire alarm sounds during class?',
    options: [
      'Pack all your books and laptop first',
      'Stop work immediately and leave personal belongings behind',
      'Wait for a second alarm before moving',
      'Use the elevator to exit faster',
    ],
    correctOptionIndex: 1,
    explanation:
        'Evacuating immediately without stopping for belongings saves critical time and keeps exits moving smoothly.',
  ),
  QuizQuestion(
    id: 'fire_q2',
    topicId: 'fire_drill',
    question: 'If smoke is present in a hallway during a fire drill or real fire, how should you move?',
    options: [
      'Stand tall and run quickly',
      'Stay low near the floor where the air is clearer',
      'Open all windows along the hallway',
      'Return to the classroom and lock the door',
    ],
    correctOptionIndex: 1,
    explanation:
        'Smoke and toxic gases rise, so staying low reduces inhalation and improves visibility.',
  ),
  QuizQuestion(
    id: 'fire_q3',
    topicId: 'fire_drill',
    question: 'Why should you never use elevators during a fire alarm?',
    options: [
      'Elevators are reserved for teachers',
      'Elevators may lose power or open onto a smoke-filled floor',
      'Elevators only go to the basement',
      'Stairwells are wider than elevators',
    ],
    correctOptionIndex: 1,
    explanation:
        'Fire can disrupt electrical systems and turn elevator shafts into smoke chimneys, trapping occupants.',
  ),
  QuizQuestion(
    id: 'fire_q4',
    topicId: 'fire_drill',
    question: 'When is it safe to re-enter the school building after a fire evacuation?',
    options: [
      'As soon as the alarm stops ringing',
      'Five minutes after reaching the assembly point',
      'Only after the official all-clear signal is given',
      'Whenever you do not see smoke from outside',
    ],
    correctOptionIndex: 2,
    explanation:
        'Only emergency responders or authorized school administrators can confirm the building is safe to re-enter.',
  ),

  // Earthquake Drill (4 questions)
  QuizQuestion(
    id: 'quake_q1',
    topicId: 'earthquake_drill',
    question: 'What is the correct three-step action to take when earthquake shaking begins?',
    options: [
      'Run, Hide, Call',
      'Drop, Cover, and Hold On',
      'Stop, Look, and Listen',
      'Stand, Brace, and Exit',
    ],
    correctOptionIndex: 1,
    explanation:
        'Drop, Cover, and Hold On protects you from being knocked down and shields your head and neck from falling debris.',
  ),
  QuizQuestion(
    id: 'quake_q2',
    topicId: 'earthquake_drill',
    question: 'Which location in a classroom is safest during an earthquake?',
    options: [
      'Under a sturdy desk away from windows',
      'Directly beside tall bookshelves',
      'Standing next to a glass window',
      'Inside an open doorway next to a glass transom',
    ],
    correctOptionIndex: 0,
    explanation:
        'A sturdy desk away from windows and tall furniture shields you from shattering glass and falling objects.',
  ),
  QuizQuestion(
    id: 'quake_q3',
    topicId: 'earthquake_drill',
    question: 'Should you run outside while the ground is still shaking?',
    options: [
      'Yes, exit through the nearest window immediately',
      'Yes, run down the stairs as fast as possible',
      'No, stay inside under cover until shaking completely stops',
      'Only if you are on the first floor',
    ],
    correctOptionIndex: 2,
    explanation:
        'Most injuries happen when people try to move during shaking or are hit by falling exterior debris near exits.',
  ),
  QuizQuestion(
    id: 'quake_q4',
    topicId: 'earthquake_drill',
    question: 'What should you expect and prepare for after the main earthquake shaking stops?',
    options: [
      'Normal elevator operation',
      'Potential aftershocks during evacuation',
      'Immediate return to classrooms without inspection',
      'No further safety precautions are needed',
    ],
    correctOptionIndex: 1,
    explanation:
        'Aftershocks can occur minutes or hours later, so remain alert and follow your teacher to an open area.',
  ),

  // Lockdown (4 questions)
  QuizQuestion(
    id: 'lock_q1',
    topicId: 'lockdown',
    question: 'What are the first physical actions to take inside a classroom when a lockdown is announced?',
    options: [
      'Open doors to check the hallway',
      'Lock doors, close blinds, and turn off lights',
      'Line up in the hallway for attendance',
      'Walk to the outdoor assembly point',
    ],
    correctOptionIndex: 1,
    explanation:
        'Securing the door, blocking visibility, and turning off lights help keep occupants safe and out of sight.',
  ),
  QuizQuestion(
    id: 'lock_q2',
    topicId: 'lockdown',
    question: 'Where should students position themselves during a lockdown?',
    options: [
      'Directly in front of the classroom door',
      'Looking out the windows to watch for responders',
      'In an out-of-sight corner away from doors and windows',
      'Clustered in the center of the room under the lights',
    ],
    correctOptionIndex: 2,
    explanation:
        'Staying out of sight from door glass and windows reduces exposure and keeps the room appearing empty.',
  ),
  QuizQuestion(
    id: 'lock_q3',
    topicId: 'lockdown',
    question: 'What should you do if someone knocks on the classroom door during a lockdown?',
    options: [
      'Open the door slightly to check who it is',
      'Ask loudly for their name',
      'Do not open the door and remain silent',
      'Unlock the door and step back',
    ],
    correctOptionIndex: 2,
    explanation:
        'During a lockdown, never open the door until officially released by verified law enforcement or administrators.',
  ),
  QuizQuestion(
    id: 'lock_q4',
    topicId: 'lockdown',
    question: 'Why must phones be silenced and voices kept quiet during a lockdown?',
    options: [
      'To save phone battery for later',
      'To avoid drawing attention and to hear official instructions',
      'Because cell towers are always turned off during drills',
      'So students can finish classwork quietly',
    ],
    correctOptionIndex: 1,
    explanation:
        'Silence prevents alerting a threat to your location and ensures everyone can hear emergency updates.',
  ),
];
