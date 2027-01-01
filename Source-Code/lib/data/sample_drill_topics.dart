import '../models/drill_topic.dart';

const List<DrillTopic> sampleDrillTopics = [
  DrillTopic(
    id: 'fire_drill',
    title: 'Fire Drill',
    category: 'Fire Safety',
    summary:
        'Structured evacuation procedure to safely exit the school building during a fire alarm or smoke event.',
    iconName: 'local_fire_department',
    estimatedMinutes: 8,
    riskLevel: 'high',
    prevention: [
      'Keep hallways, exits, and stairwells clear of bags, furniture, and displays.',
      'Report damaged electrical cords, overloaded outlets, or smoke odors immediately.',
      'Ensure lab chemicals and flammable materials are stored in approved cabinets.',
    ],
    readinessSteps: [
      'Review the primary and secondary evacuation routes posted by the classroom door.',
      'Locate the nearest pull station and fire extinguisher.',
      'Confirm the assigned outdoor assembly point for your class.',
    ],
    actions: [
      'Stop work immediately and leave personal belongings behind.',
      'Line up quietly and follow your teacher along the designated exit route.',
      'Stay low if smoke is present and feel closed doors before opening.',
      'Assemble at the designated zone and wait for attendance roll call.',
    ],
    examples: [
      'Smoke detected in a science lab triggers the corridor alarm during third period.',
      'Primary stairwell is blocked during a drill, so the class uses the alternate exit.',
    ],
    keyPoints: [
      'Never use elevators during a fire alarm.',
      'Do not re-enter the building until the all-clear signal is given.',
      'Move calmly and quickly without running or pushing.',
    ],
    refs: [
      'NFPA School Fire Drill Guidelines',
      'FEMA Ready.gov — Fire Safety',
    ],
  ),
  DrillTopic(
    id: 'earthquake_drill',
    title: 'Earthquake Drill',
    category: 'Natural Hazard',
    summary:
        'Drop, Cover, and Hold On response to protect students and staff from falling objects and ground shaking.',
    iconName: 'waves',
    estimatedMinutes: 7,
    riskLevel: 'high',
    prevention: [
      'Secure tall bookshelves, cabinets, and lab equipment to walls.',
      'Keep heavy items on lower shelves rather than overhead.',
      'Identify safe spots under sturdy desks away from windows and glass.',
    ],
    readinessSteps: [
      'Practice Drop, Cover, and Hold On at the start of each term.',
      'Know the building evacuation route to use after shaking stops.',
      'Check emergency kit supplies in the classroom.',
    ],
    actions: [
      'DROP to your hands and knees before the shaking knocks you down.',
      'COVER your head and neck under a sturdy desk or table.',
      'HOLD ON to your shelter until the shaking completely stops.',
      'Wait for teacher instructions before evacuating to an open area away from buildings.',
    ],
    examples: [
      'Sudden floor tremor in a second-floor classroom during silent reading.',
      'Aftershock warning issued while classes are gathered in the courtyard.',
    ],
    keyPoints: [
      'Stay away from windows, overhead lights, and hanging fixtures.',
      'Do not run outside while the ground is still shaking.',
      'Expect aftershocks and remain alert during evacuation.',
    ],
    refs: [
      'ShakeOut Great Drill Protocol',
      'USGS Earthquake Preparedness Guide',
    ],
  ),
  DrillTopic(
    id: 'lockdown',
    title: 'Lockdown',
    category: 'Security',
    summary:
        'Protective procedure to secure classrooms and keep occupants out of sight during an internal security threat.',
    iconName: 'lock',
    estimatedMinutes: 10,
    riskLevel: 'high',
    prevention: [
      'Ensure exterior doors remain latched and visitors sign in at the main office.',
      'Report suspicious behavior or unauthorized individuals to staff immediately.',
      'Keep classroom doors closed and able to lock quickly from the inside.',
    ],
    readinessSteps: [
      'Identify the best out-of-sight corner inside each classroom.',
      'Know the school lockdown announcement phrase and all-clear procedure.',
      'Ensure classroom blinds or door window coverings are functional.',
    ],
    actions: [
      'Move immediately into the nearest classroom or lockable space.',
      'Lock doors, close blinds, and turn off classroom lights.',
      'Move away from doors and windows and remain completely silent.',
      'Silence phones and wait for verified law enforcement or administrator release.',
    ],
    examples: [
      'Unverified intruder reported near the main lobby during lunch transition.',
      'Hallway students guided into the nearest open classroom before doors are locked.',
    ],
    keyPoints: [
      'Do not open the door for anyone during a lockdown.',
      'Maintain silence so occupants stay hidden and can hear instructions.',
      'Wait for official all-clear verification before resuming normal activity.',
    ],
    refs: [
      'I Love U Guys Foundation — Standard Response Protocol',
      'Ready.gov — Active Threat Guidance',
    ],
  ),
  DrillTopic(
    id: 'evacuation',
    title: 'Evacuation',
    category: 'Emergency Movement',
    summary:
        'Orderly movement of all students and staff out of the campus to a safe primary or off-site rally point.',
    iconName: 'exit_to_app',
    estimatedMinutes: 8,
    riskLevel: 'medium',
    prevention: [
      'Maintain updated classroom rosters and emergency contact sheets.',
      'Keep exit signage illuminated and unobstructed throughout the school.',
      'Inspect emergency gate locks and outdoor rally paths regularly.',
    ],
    readinessSteps: [
      'Review both on-site and off-site evacuation locations.',
      'Assign buddy pairs for students who need mobility or sensory assistance.',
      'Keep the classroom go-bag accessible near the exit.',
    ],
    actions: [
      'Listen carefully to the evacuation announcement and follow staff direction.',
      'Exit calmly along the designated route in single file.',
      'Bring only the emergency roster/go-bag if assigned by the teacher.',
      'Report to the rally point and stay with your class until attendance is confirmed.',
    ],
    examples: [
      'Gas odor in the cafeteria requires clearing the building to the athletic field.',
      'Utility outage prompts an orderly early dismissal to the off-site rally point.',
    ],
    keyPoints: [
      'Account for every student using the class roster.',
      'Stay together as a group and do not leave campus without sign-out.',
      'Keep emergency access lanes clear for first responders.',
    ],
    refs: [
      'FEMA Guide for Developing High-Quality School Emergency Operations Plans',
      'Red Cross School Evacuation Checklist',
    ],
  ),
  DrillTopic(
    id: 'medical_emergency',
    title: 'Medical Emergency',
    category: 'Health & First Aid',
    summary:
        'Rapid recognition, alerting, and scene safety steps for sudden illness, injury, or cardiac events at school.',
    iconName: 'medical_services',
    estimatedMinutes: 6,
    riskLevel: 'medium',
    prevention: [
      'Keep student allergy, asthma, and medication action plans updated with the nurse.',
      'Maintain stocked first-aid kits and inspected AED units across campus.',
      'Supervise high-risk activities such as PE, sports, and lab work.',
    ],
    readinessSteps: [
      'Know the location of the nearest AED and nurse office.',
      'Assign clear roles: call for help, retrieve AED/kit, and guide responders.',
      'Review basic scene safety and universal precautions.',
    ],
    actions: [
      'Assess the scene for hazards before approaching the person.',
      'Notify the school nurse, main office, or call emergency services immediately.',
      'Keep other students back to give responders clear working space.',
      'Stay with the person and follow trained staff or dispatcher instructions.',
    ],
    examples: [
      'Student experiences a severe allergic reaction during lunch in the cafeteria.',
      'Teacher collapses in the hallway; nearby staff send a runner for the AED.',
    ],
    keyPoints: [
      'Do not move an injured person unless they are in immediate danger.',
      'Clear communication of exact room location saves critical response time.',
      'Protect student privacy and keep bystanders calm.',
    ],
    refs: [
      'American Red Cross — School First Aid & AED Guide',
      'AHA Heartsaver School Response Protocol',
    ],
  ),
  DrillTopic(
    id: 'severe_weather',
    title: 'Severe Weather',
    category: 'Weather Safety',
    summary:
        'Shelter-in-place procedure for tornadoes, severe thunderstorms, high winds, or extreme lightning threats.',
    iconName: 'thunderstorm',
    estimatedMinutes: 7,
    riskLevel: 'medium',
    prevention: [
      'Monitor local weather alerts during outdoor recess, sports, and dismissal.',
      'Inspect roof drains, exterior doors, and loose outdoor equipment.',
      'Keep battery-powered weather radios and flashlights charged.',
    ],
    readinessSteps: [
      'Identify interior shelter areas on the lowest floor away from windows.',
      'Practice moving classes from portable classrooms into main interior halls.',
      'Keep emergency supplies and attendance rosters ready in shelter zones.',
    ],
    actions: [
      'Move indoors immediately if a severe weather warning or lightning alert is issued.',
      'Proceed to the designated interior shelter room or lower-level hallway.',
      'Sit low, away from glass, and protect your head and neck if a tornado warning is active.',
      'Wait for the official all-clear before exiting or resuming outdoor activities.',
    ],
    examples: [
      'Lightning detected within 10 miles cancels outdoor PE and moves classes inside.',
      'Tornado warning triggers shelter-in-place in the ground-floor interior corridor.',
    ],
    keyPoints: [
      'Avoid large open rooms with wide-span roofs such as gyms and cafeterias during tornado warnings.',
      'Stay away from windows, glass doors, and skylights.',
      'Continue monitoring weather alerts until the threat has fully passed.',
    ],
    refs: [
      'NOAA National Weather Service — School Severe Weather Safety',
      'FEMA Ready.gov — Severe Weather & Tornadoes',
    ],
  ),
];
