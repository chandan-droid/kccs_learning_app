// import '../models/category_model.dart';
// import '../models/subject_model.dart';
// import '../models/video_model.dart';
//
// final List<Subject> demoSubjects = [
//   Subject(
//     subjectId: 'sub001',
//     title: 'Physics',
//     language: 'English',
//     thumbnailUrl: 'https://example.com/thumbnails/physics.jpg',
//     createdAt: DateTime.now(),
//   ),
//   Subject(
//     subjectId: 'sub002',
//     title: 'Mathematics',
//     language: 'English',
//     thumbnailUrl: 'https://example.com/thumbnails/math.jpg',
//     createdAt: DateTime.now(),
//   ),
//   Subject(
//     subjectId: 'sub003',
//     title: 'Chemistry',
//     language: 'English',
//     thumbnailUrl: 'https://example.com/thumbnails/chemistry.jpg',
//     createdAt: DateTime.now(),
//   ),
//   Subject(
//     subjectId: 'sub004',
//     title: 'Biology',
//     language: 'English',
//     thumbnailUrl: 'https://example.com/thumbnails/biology.jpg',
//     createdAt: DateTime.now(),
//   ),
//   Subject(
//     subjectId: 'sub005',
//     title: 'English Grammar',
//     language: 'English',
//     thumbnailUrl: 'https://example.com/thumbnails/english.jpg',
//     createdAt: DateTime.now(),
//   ),
//   Subject(
//     subjectId: 'sub006',
//     title: 'Japanese Basics',
//     language: 'Japanese',
//     thumbnailUrl: 'https://example.com/thumbnails/japanese.jpg',
//     createdAt: DateTime.now(),
//   ),
//   Subject(
//     subjectId: 'sub007',
//     title: 'Computer Science',
//     language: 'English',
//     thumbnailUrl: 'https://example.com/thumbnails/computer-science.jpg',
//     createdAt: DateTime.now(),
//   ),
//   Subject(
//     subjectId: 'sub008',
//     title: 'Environmental Science',
//     language: 'English',
//     thumbnailUrl: 'https://example.com/thumbnails/environment.jpg',
//     createdAt: DateTime.now(),
//   ),
//   Subject(
//     subjectId: 'sub009',
//     title: 'History of Japan',
//     language: 'Japanese',
//     thumbnailUrl: 'https://example.com/thumbnails/japan-history.jpg',
//     createdAt: DateTime.now(),
//   ),
//   Subject(
//     subjectId: 'sub010',
//     title: 'Soft Skills',
//     language: 'English',
//     thumbnailUrl: 'https://example.com/thumbnails/softskills.jpg',
//     createdAt: DateTime.now(),
//   ),
// ];
//
// final List<Chapter> demoChapters = [
//   // Physics (sub001)
//   Chapter(
//     chapterId: 'ch101',
//     subjectId: 'sub001',
//     title: 'Mechanics',
//     description: 'Study of motion, forces, and energy.',
//     createdAt: DateTime.now(),
//   ),
//   Chapter(
//     chapterId: 'ch102',
//     subjectId: 'sub001',
//     title: 'Optics',
//     description: 'Light, reflection, refraction, and lenses.',
//     createdAt: DateTime.now(),
//   ),
//
//   // Mathematics (sub002)
//   Chapter(
//     chapterId: 'ch201',
//     subjectId: 'sub002',
//     title: 'Algebra',
//     description: 'Equations, expressions, and variables.',
//     createdAt: DateTime.now(),
//   ),
//   Chapter(
//     chapterId: 'ch202',
//     subjectId: 'sub002',
//     title: 'Geometry',
//     description: 'Shapes, angles, and theorems.',
//     createdAt: DateTime.now(),
//   ),
//
//   // Chemistry (sub003)
//   Chapter(
//     chapterId: 'ch301',
//     subjectId: 'sub003',
//     title: 'Atomic Structure',
//     description: 'Protons, neutrons, electrons, and orbitals.',
//     createdAt: DateTime.now(),
//   ),
//   Chapter(
//     chapterId: 'ch302',
//     subjectId: 'sub003',
//     title: 'Chemical Reactions',
//     description: 'Types of reactions and balancing equations.',
//     createdAt: DateTime.now(),
//   ),
//
//   // Biology (sub004)
//   Chapter(
//     chapterId: 'ch401',
//     subjectId: 'sub004',
//     title: 'Cell Biology',
//     description: 'Cell structure, organelles, and functions.',
//     createdAt: DateTime.now(),
//   ),
//   Chapter(
//     chapterId: 'ch402',
//     subjectId: 'sub004',
//     title: 'Genetics',
//     description: 'DNA, genes, and inheritance.',
//     createdAt: DateTime.now(),
//   ),
//
//   // English Grammar (sub005)
//   Chapter(
//     chapterId: 'ch501',
//     subjectId: 'sub005',
//     title: 'Parts of Speech',
//     description: 'Nouns, verbs, adjectives, and more.',
//     createdAt: DateTime.now(),
//   ),
//   Chapter(
//     chapterId: 'ch502',
//     subjectId: 'sub005',
//     title: 'Tenses',
//     description: 'Past, present, future with rules and examples.',
//     createdAt: DateTime.now(),
//   ),
//
//   // Japanese Basics (sub006)
//   Chapter(
//     chapterId: 'ch601',
//     subjectId: 'sub006',
//     title: 'Hiragana & Katakana',
//     description: 'Learn Japanese writing systems.',
//     createdAt: DateTime.now(),
//   ),
//   Chapter(
//     chapterId: 'ch602',
//     subjectId: 'sub006',
//     title: 'Basic Greetings',
//     description: 'Learn to introduce and greet in Japanese.',
//     createdAt: DateTime.now(),
//   ),
//
//   // Computer Science (sub007)
//   Chapter(
//     chapterId: 'ch701',
//     subjectId: 'sub007',
//     title: 'Programming Basics',
//     description: 'Syntax, variables, and control flow.',
//     createdAt: DateTime.now(),
//   ),
//   Chapter(
//     chapterId: 'ch702',
//     subjectId: 'sub007',
//     title: 'Data Structures',
//     description: 'Arrays, linked lists, stacks, and queues.',
//     createdAt: DateTime.now(),
//   ),
//
//   // Environmental Science (sub008)
//   Chapter(
//     chapterId: 'ch801',
//     subjectId: 'sub008',
//     title: 'Ecosystems',
//     description: 'Biotic and abiotic interactions.',
//     createdAt: DateTime.now(),
//   ),
//   Chapter(
//     chapterId: 'ch802',
//     subjectId: 'sub008',
//     title: 'Pollution',
//     description: 'Air, water, and land pollution and solutions.',
//     createdAt: DateTime.now(),
//   ),
//
//   // History of Japan (sub009)
//   Chapter(
//     chapterId: 'ch901',
//     subjectId: 'sub009',
//     title: 'Samurai Era',
//     description: 'Feudal Japan and its warriors.',
//     createdAt: DateTime.now(),
//   ),
//   Chapter(
//     chapterId: 'ch902',
//     subjectId: 'sub009',
//     title: 'Post-War Reforms',
//     description: 'Japan’s transformation after WWII.',
//     createdAt: DateTime.now(),
//   ),
//
//   // Soft Skills (sub010)
//   Chapter(
//     chapterId: 'ch1001',
//     subjectId: 'sub010',
//     title: 'Communication',
//     description: 'Verbal, non-verbal, and effective speaking.',
//     createdAt: DateTime.now(),
//   ),
//   Chapter(
//     chapterId: 'ch1002',
//     subjectId: 'sub010',
//     title: 'Time Management',
//     description: 'Prioritization and scheduling for productivity.',
//     createdAt: DateTime.now(),
//   ),
// ];
//
// final List<Video> demoVideos = [
//   // Physics → Mechanics (ch101)
//   Video(
//     videoId: 'vid001',
//     chapterId: 'ch101',
//     subjectId: 'sub001',
//     title: 'Newton\'s Laws of Motion',
//     description: 'Explains the 3 laws of motion with examples.',
//     videoUrl: 'https://youtu.be/tNRLAEuKn1w?si=lPZAg2bT7bwD2BHz',
//     thumbnailUrl: 'https://example.com/thumbnails/newtons-laws.jpg',
//     isPaid: false,
//     uploadedAt: DateTime.now(),
//     tags: ['motion', 'force', 'physics'],
//   ),
//   Video(
//     videoId: 'vid001',
//     chapterId: 'ch101',
//     subjectId: 'sub001',
//     title: 'Newton\'s Laws of Motion',
//     description: 'Explains the 3 laws of motion with examples.',
//     videoUrl: 'https://youtu.be/tNRLAEuKn1w?si=lPZAg2bT7bwD2BHz',
//     thumbnailUrl: 'https://example.com/thumbnails/newtons-laws.jpg',
//     isPaid: false,
//     uploadedAt: DateTime.now(),
//     tags: ['motion', 'force', 'physics'],
//   ),
//   Video(
//     videoId: 'vid002',
//     chapterId: 'ch101',
//     subjectId: 'sub001',
//     title: 'Work, Power & Energy',
//     description: 'Definition, formula, and examples.',
//     videoUrl: 'https://example.com/videos/work-energy.mp4',
//     thumbnailUrl: 'https://example.com/thumbnails/work-energy.jpg',
//     isPaid: false,
//     uploadedAt: DateTime.now(),
//     tags: ['energy', 'power', 'work'],
//   ),
//
//   // Mathematics → Algebra (ch201)
//   Video(
//     videoId: 'vid003',
//     chapterId: 'ch201',
//     subjectId: 'sub002',
//     title: 'Solving Linear Equations',
//     description: 'Steps to solve single variable equations.',
//     videoUrl: 'https://example.com/videos/linear.mp4',
//     thumbnailUrl: 'https://example.com/thumbnails/linear.jpg',
//     isPaid: false,
//     uploadedAt: DateTime.now(),
//     tags: ['algebra', 'equations'],
//   ),
//   Video(
//     videoId: 'vid004',
//     chapterId: 'ch201',
//     subjectId: 'sub002',
//     title: 'Quadratic Equations',
//     description: 'Factorization and quadratic formula explained.',
//     videoUrl: 'https://example.com/videos/quadratic.mp4',
//     thumbnailUrl: 'https://example.com/thumbnails/quadratic.jpg',
//     isPaid: true,
//     uploadedAt: DateTime.now(),
//     tags: ['algebra', 'quadratic'],
//   ),
//
//   // Japanese Basics → Greetings (ch602)
//   Video(
//     videoId: 'vid005',
//     chapterId: 'ch602',
//     subjectId: 'sub006',
//     title: 'Basic Japanese Greetings',
//     description: 'How to greet people in Japanese.',
//     videoUrl: 'https://example.com/videos/japanese-greetings.mp4',
//     thumbnailUrl: 'https://example.com/thumbnails/japanese-greetings.jpg',
//     isPaid: false,
//     uploadedAt: DateTime.now(),
//     tags: ['japanese', 'language', 'greeting'],
//   ),
//
//   // English Grammar → Tenses (ch502)
//   Video(
//     videoId: 'vid006',
//     chapterId: 'ch502',
//     subjectId: 'sub005',
//     title: 'Understanding Tenses',
//     description: 'Past, Present & Future tenses with examples.',
//     videoUrl: 'https://example.com/videos/english-tenses.mp4',
//     thumbnailUrl: 'https://example.com/thumbnails/english-tenses.jpg',
//     isPaid: true,
//     uploadedAt: DateTime.now(),
//     tags: ['grammar', 'tense', 'english'],
//   ),
//
//   // Computer Science → Programming Basics (ch701)
//   Video(
//     videoId: 'vid007',
//     chapterId: 'ch701',
//     subjectId: 'sub007',
//     title: 'Variables & Data Types',
//     description: 'Intro to programming variables.',
//     videoUrl: 'https://example.com/videos/variables.mp4',
//     thumbnailUrl: 'https://example.com/thumbnails/variables.jpg',
//     isPaid: false,
//     uploadedAt: DateTime.now(),
//     tags: ['coding', 'programming'],
//   ),
//
//   // Soft Skills → Time Management (ch1002)
//   Video(
//     videoId: 'vid008',
//     chapterId: 'ch1002',
//     subjectId: 'sub010',
//     title: 'How to Prioritize Tasks',
//     description: 'Frameworks to manage daily goals efficiently.',
//     videoUrl: 'https://example.com/videos/time-priority.mp4',
//     thumbnailUrl: 'https://example.com/thumbnails/time-priority.jpg',
//     isPaid: true,
//     uploadedAt: DateTime.now(),
//     tags: ['productivity', 'time', 'softskills'],
//   ),
// ];
//
