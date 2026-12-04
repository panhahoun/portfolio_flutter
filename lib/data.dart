class Seg {
  const Seg(this.text, {this.bold = false});
  final String text;
  final bool bold;
}

class ChipItem {
  const ChipItem(this.segs, {this.off = false});
  final List<Seg> segs;
  final bool off;
}

class SkillGroup {
  const SkillGroup(this.titleKey, this.items);
  final String titleKey;
  final List<ChipItem> items;
}

const List<SkillGroup> kTechnicalSkillGroups = [
  SkillGroup('skills.gProgramming', [
    ChipItem([Seg('Dart', bold: true)]),
    ChipItem([Seg('Flutter', bold: true)]),
    ChipItem([Seg('Python')]),
    ChipItem([Seg('FastAPI')]),
    ChipItem([Seg('Java')]),
    ChipItem([Seg('JavaScript')]),
    ChipItem([Seg('HTML')]),
    ChipItem([Seg('CSS')]),
  ]),
  SkillGroup('skills.gDatabase', [
    ChipItem([Seg('PostgreSQL')]),
    ChipItem([Seg('MySQL')]),
    ChipItem([Seg('SQL')]),
    ChipItem([Seg('REST API')]),
    ChipItem([Seg('JWT Authentication')]),
    ChipItem([Seg('SQLAlchemy')]),
    ChipItem([Seg('Database Design')]),
  ]),
  SkillGroup('skills.gTools', [
    ChipItem([Seg('Git'), Seg(' & '), Seg('GitHub', bold: true)]),
    ChipItem([Seg('Postman')]),
    ChipItem([Seg('VS Code')]),
    ChipItem([Seg('Android Studio')]),
    ChipItem([Seg('Figma')]),
  ]),
  SkillGroup('skills.gTesting', [
    ChipItem([Seg('Manual Testing')]),
    ChipItem([Seg('Test Case Design')]),
    ChipItem([Seg('API Testing (Postman)')]),
    ChipItem([Seg('Flutter Unit / Widget Tests')]),
    ChipItem([Seg('pytest')]),
    ChipItem([Seg('Bug Reporting')]),
  ]),
];

class BusinessArea {
  const BusinessArea(this.titleKey, this.descKey);
  final String titleKey;
  final String descKey;
}

const List<BusinessArea> kBusinessAreas = [
  BusinessArea('biz.econ.title', 'biz.econ.desc'),
  BusinessArea('biz.acc.title', 'biz.acc.desc'),
  BusinessArea('biz.fin.title', 'biz.fin.desc'),
  BusinessArea('biz.stats.title', 'biz.stats.desc'),
  BusinessArea('biz.mgmt.title', 'biz.mgmt.desc'),
  BusinessArea('biz.mkt.title', 'biz.mkt.desc'),
  BusinessArea('biz.ecom.title', 'biz.ecom.desc'),
  BusinessArea('biz.research.title', 'biz.research.desc'),
];

class Project {
  const Project({
    required this.titleKey,
    required this.taglineKey,
    required this.roleKey,
    required this.bodyKeys,
    required this.tags,
    this.link,
    this.statusKey,
  });
  final String titleKey;
  final String taglineKey;
  final String roleKey;
  final List<String> bodyKeys;
  final List<String> tags;
  final String? link;
  final String? statusKey;
}

const _gh = 'https://github.com/panhahoun';

const List<Project> kProjects = [
  Project(
    titleKey: 'proj.komnit.name',
    taglineKey: 'proj.komnit.tagline',
    roleKey: 'proj.komnit.role',
    bodyKeys: ['proj.komnit.b1', 'proj.komnit.b2', 'proj.komnit.b3'],
    tags: ['Flutter', 'Next.js', 'Tailwind CSS', 'MySQL', 'REST API', 'JWT'],
    link: _gh,
  ),
  Project(
    titleKey: 'proj.fashion.name',
    taglineKey: 'proj.fashion.tagline',
    roleKey: 'proj.fashion.role',
    bodyKeys: ['proj.fashion.b1', 'proj.fashion.b2', 'proj.fashion.b3'],
    tags: ['Flutter', 'FastAPI', 'PostgreSQL', 'SQLAlchemy', 'JWT'],
    link: _gh,
  ),
  Project(
    titleKey: 'proj.sombot.name',
    taglineKey: 'proj.sombot.tagline',
    roleKey: 'proj.sombot.role',
    bodyKeys: ['proj.sombot.b1', 'proj.sombot.b2', 'proj.sombot.b3'],
    tags: ['Flutter', 'Flutter Web', 'FastAPI', 'PostgreSQL'],
    statusKey: 'status.inDevelopment',
  ),
  Project(
    titleKey: 'proj.nextgen.name',
    taglineKey: 'proj.nextgen.tagline',
    roleKey: 'proj.nextgen.role',
    bodyKeys: ['proj.nextgen.b1', 'proj.nextgen.b2', 'proj.nextgen.b3'],
    tags: ['FastAPI', 'MongoDB', 'JWT', 'WebSocket', 'Flutter Web'],
    link: _gh,
  ),
  Project(
    titleKey: 'proj.lms.name',
    taglineKey: 'proj.lms.tagline',
    roleKey: 'proj.lms.role',
    bodyKeys: ['proj.lms.b1', 'proj.lms.b2', 'proj.lms.b3'],
    tags: ['Flutter', 'FastAPI', 'SQLite', 'JWT', 'Chart.js'],
    link: _gh,
  ),
  Project(
    titleKey: 'proj.bank.name',
    taglineKey: 'proj.bank.tagline',
    roleKey: 'proj.bank.role',
    bodyKeys: ['proj.bank.b1', 'proj.bank.b2', 'proj.bank.b3'],
    tags: ['C#', 'WinForms', 'OOP', 'LINQ', '.NET 4.8'],
    link: _gh,
  ),
  Project(
    titleKey: 'proj.portfolio.name',
    taglineKey: 'proj.portfolio.tagline',
    roleKey: 'proj.portfolio.role',
    bodyKeys: ['proj.portfolio.b1', 'proj.portfolio.b2'],
    tags: ['Flutter', 'Flutter Web', 'GetX', 'i18n'],
    link: _gh,
  ),
  Project(
    titleKey: 'proj.jewelry.name',
    taglineKey: 'proj.jewelry.tagline',
    roleKey: 'proj.jewelry.role',
    bodyKeys: ['proj.jewelry.b1', 'proj.jewelry.b2'],
    tags: ['C++', 'OOP', 'Binary Storage'],
    link: _gh,
  ),
  Project(
    titleKey: 'proj.basics.name',
    taglineKey: 'proj.basics.tagline',
    roleKey: 'proj.basics.role',
    bodyKeys: ['proj.basics.b1', 'proj.basics.b2'],
    tags: ['Java', 'Python', 'C#', 'JavaScript'],
    link: _gh,
  ),
];

class StatItem {
  const StatItem(this.value, this.labelKey);
  final String value;
  final String labelKey;
}

const List<StatItem> kStats = [
  StatItem('9+', 'stat.projects'),
  StatItem('4', 'stat.fullstack'),
  StatItem('100%', 'stat.scholarship'),
];

class EduItem {
  const EduItem({
    required this.degreeKey,
    required this.schoolKey,
    required this.dateKey,
  });
  final String degreeKey;
  final String schoolKey;
  final String dateKey;
}

const List<EduItem> kEduItems = [
  EduItem(degreeKey: 'edu.deg', schoolKey: 'edu.univ', dateKey: 'edu.date1'),
  EduItem(degreeKey: 'edu.prog', schoolKey: 'edu.cent', dateKey: 'edu.date2'),
];

const List<String> kEduTags = ['edu.t1', 'edu.t2', 'edu.t3'];

class CourseYear {
  const CourseYear(this.labelKey, this.courses);
  final String labelKey;
  final List<String> courses;
}

const List<CourseYear> kCourseYears = [
  CourseYear('academic.year1', [
    'General Culture',
    'Mathematics',
    'Multimedia and Design',
    'Microsoft Office',
    'English',
    'Political Economics',
    'Statistics',
    'C/C++ Programming',
  ]),
  CourseYear('academic.year2', [
    'Principles of Management',
    'Financial Accounting 1 & 2',
    'Fundamentals of Computer Systems',
    'Mathematics for Computer',
    'Database Design and Microsoft Access',
    'Data Communications and Network',
    'Java Programming 1',
    'Advanced Database Project in Access',
    'Microeconomics',
  ]),
  CourseYear('academic.year3', [
    'Macroeconomics',
    'Computerized Accounting',
    'Java Programming 2',
    'Microsoft SQL Server',
    'Web Programming 1 & 2',
    'Windows System Administration',
    'Principles of Marketing',
    'Human Resource Management',
    'Corporate Finance',
  ]),
  CourseYear('academic.year4', [
    'Principles of Taxation',
    'Fundamentals of Investment',
    '.NET Programming 1 & 2',
    'Mobile Programming 1 & 2',
    'E-Commerce',
    // 'Data Analysis with Applications',
    // 'Cambodia Securities Market',
    'Research Methodology',
    // 'Internship',
  ]),
];

class CaseStudy {
  const CaseStudy(this.titleKey, this.descKey, this.statusKey);
  final String titleKey;
  final String descKey;
  final String statusKey;
}

const List<CaseStudy> kCaseStudies = [
  CaseStudy('case.fin.title', 'case.fin.desc', 'case.status'),
  CaseStudy('case.biz.title', 'case.biz.desc', 'case.status'),
  CaseStudy('case.ecom.title', 'case.ecom.desc', 'case.status'),
];

class Certification {
  const Certification(this.titleKey, this.issuerKey, this.noteKey);
  final String titleKey;
  final String issuerKey;
  final String noteKey;
}

const List<Certification> kCertifications = [
  Certification(
    'cert.flutter.title',
    'cert.flutter.issuer',
    'cert.flutter.note',
  ),
  Certification(
    'cert.scholarship.title',
    'cert.scholarship.issuer',
    'cert.scholarship.note',
  ),
];
