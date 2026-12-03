class Strings {
  static const Map<String, String> en = {
    'nav.home': 'Home',
    'nav.about': 'About',
    'nav.skills': 'Skills',
    'nav.projects': 'Projects',
    'nav.education': 'Education',
    'nav.contact': 'Contact',
    'hero.eyebrow': 'Flutter Developer · QA & Test Automation',
    'hero.hello': "Hello, I'm",
    'hero.name': 'Panha',
    'hero.typePrefix': "I'm a",
    'hero.intro':
        'Passionate Flutter developer and recent graduate building bilingual, user-friendly mobile apps — with FastAPI backend experience and hands-on QA: test plans, test cases, and API test automation.',
    'hero.btnWork': 'View My Work',
    'hero.btnContact': 'Contact Me',
    'stat.projects': 'Projects Built',
    'stat.fullstack': 'Full-Stack Builds',
    'stat.scholarship': 'Scholarships',
    'about.title': 'Who I Am',
    'about.p1':
        "I'm a Flutter developer based in Phnom Penh, Cambodia. I recently graduated with a Bachelor's degree in Informatics Economics from the Royal University of Law and Economics (2026) and completed the Mobile Application Development with Flutter program at ANT Training Center / MPTC / CBRD.",
    'about.p2':
        'For my university thesis, I built KOMNIT, a complete bilingual (English/Khmer) library mobile app. At ANT Training Center, I worked on NextGen-Scholars — a full-stack scholarship platform where I led the development of the FastAPI/MongoDB backend and the Flutter Web admin panel. I am a self-driven developer who designs, builds, and integrates features independently.',
    'about.p3':
        'I focus on clean UI design, robust app localization, secure authentication, and reliable end-to-end functionality. I also practise QA — writing test plans, test cases, and automated API tests.',
    'info.location': 'Location',
    'info.locationVal': 'Phnom Penh, Cambodia',
    'info.focus': 'Focus',
    'info.focusVal': 'Flutter · FastAPI · QA Testing',
    'info.education': 'Education',
    'info.educationVal': 'RULE (2026) · ANT Flutter Program',
    'info.email': 'Email',
    'info.emailVal': 'hournpanha168@gmail.com',
    'skills.title': 'My Toolkit',
    'skills.g1': 'Frameworks & Libraries',
    'skills.g2': 'Programming Languages',
    'skills.g3': 'Data & APIs',
    'skills.g4': 'Tools & Platforms',
    'skills.g5': 'Testing & QA',
    'projects.title': "Things I've Built",
    'p1.name': 'KOMNIT — Library Management App',
    'p1.tagline': 'Thesis project · Flutter mobile app',
    'p1.role': 'My role: Sole Flutter developer',
    'p1.b1':
        'Full bilingual support (English & Khmer), account lockout handling, forced password changes, avatar uploads, and email verification via OTP.',
    'p1.b2':
        'Book catalog with advanced search & filters, room reservation system with conflict detection, GPS-based library check-in, and Firebase/Telegram notifications.',
    'p1.b3':
        'Built with GetX architecture (Binding → Controller → View), Dio JWT interceptors, and centralized session management — linter-clean code with 13 passing unit tests.',
    'p2.name': 'NextGen-Scholars — Scholarship Platform',
    'p2.tagline': 'ANT team project · Full-stack',
    'p2.role': 'My role: Backend Lead & Admin Dashboard Developer',
    'p2.b1':
        'Backend (FastAPI + MongoDB): JWT/OTP and social authentication, 80+ API endpoints, application status workflows, Gemini AI assistant, scholarship matching, and real-time push via WebSockets & FCM.',
    'p2.b2':
        'Admin Web Panel (Flutter Web): Interactive KPI dashboard, analytics charts, application lifecycle management, CSV data exports, and AI integration.',
    'p2.b3':
        'Seamlessly integrated the Flutter mobile frontend and offline SQLite caching with the FastAPI backend.',
    'p3.name': 'LMS Full-Stack Prototype',
    'p3.tagline': 'Personal project · Full-Stack App',
    'p3.role': 'Solo Developer',
    'p3.b1':
        'Flutter Mobile App: Dashboard, filtered catalog, room booking, push notifications, EN/KM localization, and dark mode support.',
    'p3.b2':
        'FastAPI Backend: JWT & bcrypt authentication, automated fine calculations for overdue books, reservation workflows, and analytics reporting.',
    'p3.b3': 'Single-file web admin dashboard featuring Chart.js analytics and a guest portal.',
    'p8.name': 'Fashion App — E-Commerce Mobile App',
    'p8.tagline': 'Self-built · Flutter + FastAPI',
    'p8.role': 'Solo Developer',
    'p8.b1':
        'Bilingual (English & Khmer) fashion store: product grid with debounced search, category filters & sort, and product detail with size & color selection.',
    'p8.b2':
        'Server-persisted per-user cart & favorites; checkout with shipping details and payment method; order history with expandable detail and status badges.',
    'p8.b3':
        'FastAPI backend over Dio with JWT auth and account, product & order REST APIs.',
    'p9.name': 'Cosmetic Store — E-Commerce Mobile App',
    'p9.tagline': 'Self-built · Flutter + FastAPI · deployed live',
    'p9.role': 'Solo Developer',
    'p9.b1':
        'Bilingual (English & Khmer) cosmetics store: catalog of 16 products across 9 categories, search & sort, and product detail with variants.',
    'p9.b2':
        'Server-backed cart, wishlist, orders with a full status lifecycle, saved addresses, and payment methods (cash on delivery; KHQR-ready).',
    'p9.b3':
        'FastAPI + SQLAlchemy backend with Alembic migrations and JWT auth, deployed live on free cloud hosting (Render + Neon).',
    'p10.name': 'QA Testing & Test Automation Portfolio',
    'p10.tagline': 'Self-built · Manual + API + Automation',
    'p10.role': 'QA Author',
    'p10.b1':
        'Wrote a test plan, 30 test cases (functional, negative, regression, localization), and 5 reproducible bug reports for a Flutter + FastAPI product.',
    'p10.b2':
        'Built an automated API smoke suite in Python (pytest + requests) covering health, auth, unauthorized access, pagination, and 404 handling — safe to run in CI.',
    'p10.b3':
        'Created a Postman collection with assertion scripts and a reusable release/regression checklist.',
    'p4.name': 'Bank Account Management',
    'p4.tagline': 'Individual exam · C# WinForms desktop app',
    'p4.role': 'Solo Developer',
    'p4.b1': 'Two-tab desktop app to create and search customer bank accounts.',
    'p4.b2':
        'OOP design: abstract Account base, inheritance & polymorphism (2.5% / 5.5% interest).',
    'p4.b3': 'LINQ searches, DataGridView, and serialized persistence.',
    'p5.name': 'Personal Portfolio Website',
    'p5.tagline': 'Web · HTML / CSS / JS',
    'p5.role': 'Solo Developer',
    'p5.b1': 'Responsive portfolio in vanilla HTML, CSS & JS — no frameworks.',
    'p5.b2': 'Bilingual (EN/Khmer) toggle and dark/light theme.',
    'p6.name': 'Programming Basics (self-learn)',
    'p6.tagline': 'Self-learned · Multiple languages',
    'p6.role': 'Self-learn',
    'p6.b1':
        'Java OOP exercises & calculator; Python CLI games (Bagels, Blackjack, Birthday Paradox).',
    'p6.b2': 'C# ASP.NET Core Razor intro; JavaScript storefront & task-list demos.',
    'p7.name': 'Jewelry Shop Management System',
    'p7.tagline': 'Group project · C++ console app',
    'p7.role': 'My role: 1 of 4 members',
    'p7.b1':
        'Role-based CRUD for products, staff & customers; user cart with checkout & receipts.',
    'p7.b2': 'Binary file storage, OOP classes, custom arrow-key/mouse menu UI.',
    'edu.title': 'Where I Studied',
    'edu.deg': 'Bachelor of Informatics Economics',
    'edu.univ': 'Royal University of Law and Economics (RULE)',
    'edu.date1': '2022 – 2026',
    'edu.prog': 'Mobile Application Development with Flutter',
    'edu.cent': 'ANT Training Center / MPTC / CBRD',
    'edu.date2': 'Jun 2025 – Jul 2026',
    'edu.t1': 'MoEYS 100% Scholarship Recipient',
    'edu.t2': '100% MAD Flutter Scholarship Recipient',
    'edu.t3': 'Flutter Certification — ANT, 2026',
    'contact.title': "Let's Build Something Together",
    'contact.desc':
        'I am open to Flutter Developer and QA / Test Automation roles in Cambodia. If you have an opportunity or a project to discuss, feel free to reach out!',
    'footer.text':
        '© 2026 Houn Panha · Designed & Developed with Flutter · Flutter Developer & QA',
  };

  static const Map<String, String> kh = {
    'nav.home': 'ទំព័រដើម',
    'nav.about': 'អំពីខ្ញុំ',
    'nav.skills': 'ជំនាញ',
    'nav.projects': 'គម្រោង',
    'nav.education': 'ការអប់រំ',
    'nav.contact': 'ទំនាក់ទំនង',
    'hero.eyebrow': 'អ្នកអភិវឌ្ឍន៍ Flutter · QA និង Test Automation',
    'hero.hello': 'សួស្តី! ខ្ញុំឈ្មោះ',
    'hero.name': 'ហួន បញ្ញា',
    'hero.typePrefix': 'ខ្ញុំជា',
    'hero.intro':
        'អ្នកអភិវឌ្ឍន៍ Flutter ដែលមានបំណងប្រាថ្នាខ្ពស់ និងទើបបញ្ចប់ការសិក្សា។ ខ្ញុំមានជំនាញក្នុងការបង្កើតកម្មវិធីទូរស័ព្ទពីរភាសា ដែលងាយស្រួលប្រើប្រាស់ អមដោយបទពិសោធន៍ក្នុងការអភិវឌ្ឍ Backend ជាមួយ FastAPI ដើម្បីបង្កើតប្រព័ន្ធដំណើរការពេញលេញ។ ខ្ញុំក៏មានជំនាញ QA ជាក់ស្តែង៖ ផែនការតេស្ត ករណីតេស្ត និងស្វ័យប្រវត្តិកម្មតេស្ត API។',
    'hero.btnWork': 'មើលសមិទ្ធផល',
    'hero.btnContact': 'ទាក់ទងខ្ញុំ',
    'stat.projects': 'គម្រោងបានបញ្ចប់',
    'stat.fullstack': 'គម្រោង Full-Stack',
    'stat.scholarship': 'អាហារូបករណ៍ទទួលបាន',
    'about.title': 'ប្រវត្តិរូបសង្ខេប',
    'about.p1':
        'ខ្ញុំជាអ្នកអភិវឌ្ឍន៍ Flutter រស់នៅរាជធានីភ្នំពេញ ប្រទេសកម្ពុជា។ ខ្ញុំទើបបញ្ចប់ការសិក្សាបរិញ្ញាបត្រផ្នែកសេដ្ឋកិច្ចព័ត៌មានវិទ្យា នៅសាកលវិទ្យាល័យភូមិន្ទនីតិសាស្ត្រ និងវិទ្យាសាស្ត្រសេដ្ឋកិច្ច (២០២៦) និងបានបញ្ចប់វគ្គសិក្សាការអភិវឌ្ឍកម្មវិធីទូរស័ព្ទជាមួយ Flutter នៅមជ្ឈមណ្ឌលបណ្តុះបណ្តាល ANT / MPTC / CBRD។',
    'about.p2':
        'សម្រាប់សារណាបញ្ចប់ការសិក្សា ខ្ញុំបានអភិវឌ្ឍកម្មវិធីទូរស័ព្ទ KOMNIT ដែលជាប្រព័ន្ធគ្រប់គ្រងបណ្ណាល័យពីរភាសា (អង់គ្លេស/ខ្មែរ) ពេញលេញ។ នៅមជ្ឈមណ្ឌល ANT ខ្ញុំបានចូលរួមក្នុងគម្រោង NextGen-Scholars (វេទិកាអាហារូបករណ៍ Full-Stack) ដោយទទួលបន្ទុកអភិវឌ្ឍ Backend (FastAPI/MongoDB) និងប្រព័ន្ធគ្រប់គ្រង Flutter Web Admin។ ខ្ញុំក៏បានសិក្សាស្រាវជ្រាវបន្ថែមដោយខ្លួនឯងលើការងារ Full-Stack — គ្រប់មុខងារដែលបានបង្ហាញនៅទីនេះ គឺរចនា សរសេរកូដ និងភ្ជាប់ប្រព័ន្ធដោយខ្លួនឯង។',
    'about.p3':
        'ខ្ញុំផ្តោតសំខាន់លើ UI ស្អាតផ្ចិតផ្ចង់ ការគាំទ្រច្រើនភាសា (Localization) ប្រព័ន្ធសុវត្ថិភាព ការផ្ទៀងផ្ទាត់ និងការបង្កើតមុខងារកម្មវិធីដែលដំណើរការបានយ៉ាងរលូន និងមានប្រសិទ្ធភាព។ ខ្ញុំក៏អនុវត្ត QA ផងដែរ — ការសរសេរផែនការតេស្ត ករណីតេស្ត និងស្វ័យប្រវត្តិកម្មតេស្ត API។',
    'info.location': 'ទីតាំង',
    'info.locationVal': 'រាជធានីភ្នំពេញ, កម្ពុជា',
    'info.focus': 'ជំនាញចម្បង',
    'info.focusVal': 'Flutter · FastAPI · QA Testing',
    'info.education': 'ការអប់រំ',
    'info.educationVal': 'RULE (២០២៦) · កម្មវិធី Flutter នៅ ANT',
    'info.email': 'អ៊ីមែល',
    'info.emailVal': 'hournpanha168@gmail.com',
    'skills.title': 'បច្ចេកវិទ្យា និងឧបករណ៍',
    'skills.g1': 'Frameworks & Libraries',
    'skills.g2': 'ភាសាសរសេរកម្មវិធី (Programming Languages)',
    'skills.g3': 'ទិន្នន័យ និង APIs (Data & APIs)',
    'skills.g4': 'ឧបករណ៍ និងប្រព័ន្ធ (Tools & Platforms)',
    'skills.g5': 'ការធ្វើតេស្ត និងគុណភាព (Testing & QA)',
    'projects.title': 'ស្នាដៃ និងគម្រោង',
    'p1.name': 'KOMNIT — កម្មវិធីគ្រប់គ្រងបណ្ណាល័យ',
    'p1.tagline': 'គម្រោងសារណាបញ្ចប់ការសិក្សា · កម្មវិធីទូរស័ព្ទ Flutter',
    'p1.role': 'តួនាទី៖ អ្នកអភិវឌ្ឍន៍ Flutter តែម្នាក់ឯង',
    'p1.b1':
        'គាំទ្រពីរភាសា (អង់គ្លេស និងខ្មែរ), ប្រព័ន្ធចាក់សោគណនី, ការបង្ខំប្តូរពាក្យសម្ងាត់, ការផ្លាស់ប្តូររូបភាពប្រវត្តិរូប (Avatar) និងការប្តូរអ៊ីមែលដោយប្រើកូដផ្ទៀងផ្ទាត់ OTP។',
    'p1.b2':
        'បញ្ជីសៀវភៅអមដោយការស្វែងរក និង Filter លម្អិត, ប្រព័ន្ធកក់បន្ទប់អានជាមួយ Logic ផ្ទៀងផ្ទាត់ពេលវេលា, ការស្កេនចូល/ចេញបណ្ណាល័យតាម GPS និងប្រព័ន្ធជូនដំណឹង Firebase/Telegram។',
    'p1.b3':
        'រចនាតាមស្ថាបត្យកម្ម GetX (Binding → Controller → View), Dio JWT Interceptor, ការគ្រប់គ្រង Session កណ្តាល — កូដស្អាតតាមប្រព័ន្ធ Linter និងឆ្លងកាត់ការ Test ចំនួន ១៣។',
    'p2.name': 'NextGen-Scholars — វេទិកាអាហារូបករណ៍',
    'p2.tagline': 'គម្រោងក្រុមនៅ ANT · Full-Stack',
    'p2.role': 'តួនាទី៖ អ្នកអភិវឌ្ឍន៍ Backend និង Web Admin Dashboard',
    'p2.b1':
        'Backend (FastAPI + MongoDB)៖ ការចូលប្រើតាម JWT/OTP និង Social Auth, 80+ API endpoints, ប្រព័ន្ធគ្រប់គ្រងលំហូរស្ថានភាពពាក្យសុំ, Gemini AI Chat + ការផ្គូផ្គងអាហារូបករណ៍, ប្រព័ន្ធជូនដំណឹង Real-time (WebSocket + FCM Push) និងការដំណើរការលើ Free Hosting។',
    'p2.b2':
        'Admin Web Panel (Flutter Web)៖ Dashboard បង្ហាញ KPIs, គំនូសតាង Analytics, ការគ្រប់គ្រងដំណើរការពាក្យសុំ, ការ Export ទិន្នន័យជា CSV និងជំនួយការ AI។',
    'p2.b3':
        'ភ្ជាប់ប្រព័ន្ធរវាង Flutter Mobile App និងទិន្នន័យ SQLite ក្រៅបណ្តាញ (Offline) ជាមួយ FastAPI Backend។',
    'p3.name': 'LMS Full-Stack Prototype',
    'p3.tagline': 'គម្រោងផ្ទាល់ខ្លួន · កម្មវិធី Full-Stack',
    'p3.role': 'អ្នកអភិវឌ្ឍន៍ទោល (Solo Developer)',
    'p3.b1':
        'Flutter Mobile App: Dashboard, បញ្ជីសៀវភៅតាម Filter, ការកក់បន្ទប់, ប្រព័ន្ធ Push Notification, ការគាំទ្រភាសា (EN/KM) និង Dark Mode។',
    'p3.b2':
        'FastAPI Backend: ប្រព័ន្ធសុវត្ថិភាព JWT + bcrypt, ការគណនាប្រាក់ពិន័យការប្រគល់សៀវភៅយឺត, ការអនុម័តការកក់ និងរបាយការណ៍ស្ថិតិ។',
    'p3.b3': 'Web Admin Dashboard (Chart.js) និងវិបផតថលសម្រាប់ភ្ញៀវចូលមើល។',
    'p8.name': 'កម្មវិធីទូរស័ព្ទហាងសម្លៀកបំពាក់ (Fashion App)',
    'p8.tagline': 'គម្រោងផ្ទាល់ខ្លួន · Flutter + FastAPI',
    'p8.role': 'អ្នកអភិវឌ្ឍន៍ទោល (Solo)',
    'p8.b1':
        'ហាងសម្លៀកបំពាក់ពីរភាសា (អង់គ្លេស/ខ្មែរ)៖ បញ្ជីផលិតផលជាមួយការស្វែងរក (Debounce), តម្រងតាមប្រភេទ & ការតម្រៀប និងទំព័រលម្អិតផលិតផលអមដោយការជ្រើសទំហំ & ពណ៌។',
    'p8.b2':
        'រទេះទិញទំនិញ & ចំណូលចិត្តរក្សាទុកលើ Server តាមអ្នកប្រើ; ការបង់ប្រាក់ជាមួយព័ត៌មានដឹកជញ្ជូន & វិធីបង់ប្រាក់; ប្រវត្តិការបញ្ជាទិញអមដោយលម្អិត & ស្ថានភាព។',
    'p8.b3':
        'Backend FastAPI ភ្ជាប់តាម Dio ជាមួយ JWT Auth និង REST API សម្រាប់គណនី ផលិតផល & ការបញ្ជាទិញ។',
    'p9.name': 'កម្មវិធីទូរស័ព្ទហាងគ្រឿងសំអាង (Cosmetic Store)',
    'p9.tagline': 'គម្រោងផ្ទាល់ខ្លួន · Flutter + FastAPI · ដំណើរការផ្ទាល់',
    'p9.role': 'អ្នកអភិវឌ្ឍន៍ទោល (Solo)',
    'p9.b1':
        'ហាងគ្រឿងសំអាងពីរភាសា (អង់គ្លេស/ខ្មែរ)៖ បញ្ជីផលិតផល ១៦ មុខ ក្នុង ៩ ប្រភេទ, ការស្វែងរក & តម្រៀប និងទំព័រលម្អិតផលិតផល។',
    'p9.b2':
        'រទេះទិញទំនិញ, Wishlist, ការបញ្ជាទិញជាមួយលំហូរស្ថានភាពពេញលេញ, អាសយដ្ឋានដឹកជញ្ជូន & វិធីបង់ប្រាក់ (បង់ប្រាក់ពេលទទួលទំនិញ; ត្រៀម KHQR)។',
    'p9.b3':
        'Backend FastAPI + SQLAlchemy ជាមួយ Alembic Migrations និង JWT Auth ដំណើរការផ្ទាល់លើ Free Hosting (Render + Neon)។',
    'p10.name': 'ផលប័ត្រតេស្ត QA និងស្វ័យប្រវត្តិកម្មតេស្ត',
    'p10.tagline': 'បង្កើតដោយខ្លួនឯង · Manual + API + Automation',
    'p10.role': 'អ្នកនិពន្ធតេស្ត QA',
    'p10.b1':
        'បានសរសេរផែនការតេស្ត (test plan), ករណីតេស្តចំនួន ៣០ (functional, negative, regression, localization) និងរបាយការណ៍កំហុសចំនួន ៥ សម្រាប់ផលិតផល Flutter + FastAPI។',
    'p10.b2':
        'បានបង្កើតសំណុំតេស្ត API ស្វ័យប្រវត្តិដោយ Python (pytest + requests) គ្របដណ្តប់ health, auth, ការចូលប្រើដោយគ្មានសិទ្ធិ, pagination និង 404។',
    'p10.b3':
        'បានបង្កើត Postman collection ជាមួយ assertion scripts និង checklist សម្រាប់ regression/release។',
    'p4.name': 'កម្មវិធីគ្រប់គ្រងគណនីធនាគារ',
    'p4.tagline': 'ប្រឡងបុគ្គល · កម្មវិធី Desktop C# WinForms',
    'p4.role': 'អ្នកអភិវឌ្ឍន៍ទោល (Solo)',
    'p4.b1': 'កម្មវិធី Desktop មានពីរផ្ទាំង សម្រាប់បង្កើត និងស្វែងរកគណនីធនាគារអតិថិជន។',
    'p4.b2':
        'ការរចនា OOP៖ ថ្នាក់ Account អរូបី, Inheritance & Polymorphism (អត្រាការប្រាក់ 2.5% / 5.5%)។',
    'p4.b3': 'ការស្វែងរក LINQ, DataGridView និងការរក្សាទុកឯកសារ។',
    'p5.name': 'គេហទំព័រផលប័ត្រផ្ទាល់ខ្លួន',
    'p5.tagline': 'គេហទំព័រ · HTML / CSS / JS',
    'p5.role': 'អ្នកអភិវឌ្ឍន៍ទោល (Solo)',
    'p5.b1': 'ផលប័ត្រឆ្លើយតប (Responsive) ជាមួយ HTML, CSS & JS សុទ្ធ — គ្មាន Framework។',
    'p5.b2': 'ការប្តូរភាសា (អង់គ្លេស/ខ្មែរ) និង Dark/Light theme។',
    'p6.name': 'គ្រឹះកម្មវិធី (សិក្សាដោយខ្លួនឯង)',
    'p6.tagline': 'សិក្សាដោយខ្លួនឯង · ភាសាជាច្រើន',
    'p6.role': 'សិក្សាដោយខ្លួនឯង',
    'p6.b1':
        'លំហាត់ Java OOP និង Calculator; ល្បែង CLI ជាមួយ Python (Bagels, Blackjack, Birthday Paradox)។',
    'p6.b2': 'C# ASP.NET Core Razor ជាមូលដ្ឋាន; JavaScript (Storefront និង Task-list)។',
    'p7.name': 'ប្រព័ន្ធគ្រប់គ្រងហាងគ្រឿងអលង្ការ',
    'p7.tagline': 'គម្រោងក្រុម · កម្មវិធី Console C++',
    'p7.role': 'តួនាទី៖ ១ នាក់ក្នុងក្រុម ៤ នាក់',
    'p7.b1':
        'CRUD តាមតួនាទីសម្រាប់ផលិតផល បុគ្គលិក និងអតិថិជន; រទេះទិញទំនិញ និងវិក្កយបត្រ។',
    'p7.b2': 'ការផ្ទុកឯកសារគោលពីរ (Binary), ថ្នាក់ OOP និង UI ព្រួញ/កណ្ដុរ។',
    'edu.title': 'ប្រវត្តិការសិក្សា',
    'edu.deg': 'បរិញ្ញាបត្រ សេដ្ឋកិច្ចព័ត៌មានវិទ្យា',
    'edu.univ': 'សាកលវិទ្យាល័យភូមិន្ទនីតិសាស្ត្រ និងវិទ្យាសាស្ត្រសេដ្ឋកិច្ច (RULE)',
    'edu.date1': '២០២២ – ២០២៦',
    'edu.prog': 'ការអភិវឌ្ឍកម្មវិធីទូរស័ព្ទជាមួយ Flutter',
    'edu.cent': 'មជ្ឈមណ្ឌលបណ្តុះបណ្តាល ANT / MPTC / CBRD',
    'edu.date2': 'មិថុនា ២០២៥ – កក្កដា ២០២៦',
    'edu.t1': 'អាហារូបករណ៍ ១០០% ក្រសួងអប់រំ យុវជន និងកីឡា (MoEYS)',
    'edu.t2': 'អាហារូបករណ៍ ១០០% MAD Flutter',
    'edu.t3': 'វិញ្ញាបនបត្របញ្ចប់ការសិក្សា Flutter — ANT (២០២៦)',
    'contact.title': 'កិច្ចសហប្រតិបត្តិការ',
    'contact.desc':
        'ខ្ញុំកំពុងស្វែងរកឱកាសការងារជា Flutter Developer និង QA / Test Automation នៅក្នុងប្រទេសកម្ពុជា។ ប្រសិនបើអ្នកមានគម្រោង ឱកាសការងារ ឬចង់ពិភាក្សាផ្លាស់ប្តូរយោបល់ សូមទាក់ទងមកខ្ញុំ។',
    'footer.text':
        '© ២០២៦ ហួន បញ្ញា · រចនា និងអភិវឌ្ឍន៍ដោយ Flutter · Flutter Developer និង QA',
  };

  static const List<String> typingEn = [
    'Flutter Developer',
    'QA / Test Automation (Junior)',
    'Mobile App Developer',
    'Full-Stack Developer',
  ];

  static const List<String> typingKh = [
    'អ្នកអភិវឌ្ឍន៍ Flutter',
    'QA និង Test Automation (Junior)',
    'អ្នកអភិវឌ្ឍន៍ Mobile App',
    'អ្នកអភិវឌ្ឍន៍ Full-Stack',
  ];
}