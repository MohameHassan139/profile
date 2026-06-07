class CertificateModel {
  final String name;
  final String organization;
  final String date;
  final String skills;
  final String credential;

  CertificateModel({
    required this.name,
    required this.organization,
    required this.date,
    required this.skills,
    required this.credential,
  });
}

class EducationModel {
  final String degree;
  final String institution;
  final String duration;
  final String field;

  EducationModel({
    required this.degree,
    required this.institution,
    required this.duration,
    required this.field,
  });
}

class BookModel {
  final String title;
  final String author;
  final String takeaway;

  BookModel({
    required this.title,
    required this.author,
    required this.takeaway,
  });
}

final List<CertificateModel> certificateList = [
  CertificateModel(
    name: 'Software Development – Mobile App Development',
    organization: 'Digital Egypt Pioneers Initiative (MCIT / DEPI)',
    date: 'OCT 2024',
    skills: 'Flutter . Dart . Kotlin . Android . iOS Development',
    credential: 'https://drive.google.com/file/d/12Fz1xo29cInFTlYD1NrkOYnKxVdEA-Qc/view?usp=sharing',
  ),
  CertificateModel(
    name: 'Internship Program – Mobile Developer',
    organization: 'Intern2Grow',
    date: 'AUG 2024',
    skills: 'Flutter . Dart',
    credential: 'https://intern2grow.pages.dev/certificate?id=42794a73-59f0-469d-af95-642e79696b79',
  ),
  CertificateModel(
    name: 'Flutter Advanced Course – Bloc and MVVM Pattern',
    organization: 'Udemy',
    date: 'MAR 2024',
    skills: 'Flutter . iOS Development . Android Development',
    credential: 'https://www.udemy.com/certificate/UC-3fee29d6-945f-4c0b-a0ef-e77f797273a7/',
  ),
  CertificateModel(
    name: 'Modularizing and Organizing Flutter Code',
    organization: 'DEPI Business English Track',
    date: 'JUL 2023',
    skills: 'Business communication . Email & report writing . Presentation & negotiation skills',
    credential: 'https://drive.google.com/file/d/1wGDsgxdPSWEaLdr2_f1AR2gVuC0uwpWo/view?usp=sharing',
  ),
  CertificateModel(
    name: 'Complete Kotlin Learning',
    organization: 'Udemy',
    date: 'JUN 2023',
    skills: 'Kotlin . Android Development . Programming',
    credential: 'https://www.udemy.com/certificate/UC-f89e2685-bf70-4d10-9cef-d56fd47dc2d3/',
  ),
];

final List<EducationModel> educationList = [
  EducationModel(
    degree: 'Professional Training – Mobile App Development',
    institution: 'Digital Egypt Pioneers Initiative (DEPI)',
    duration: 'Apr 2024 – Oct 2024',
    field: 'Software Engineering / Mobile App Development',
  ),
  EducationModel(
    degree: 'B.Sc., Computer and Information Systems',
    institution: 'Faculty of Computers and Information, Minya University',
    duration: 'Oct 2020 – Oct 2024',
    field: 'Computer Science, Information Systems, Software Engineering',
  ),
];

final List<BookModel> bookList = [
  BookModel(
    title: 'Clean Code',
    author: 'Robert C. Martin (Uncle Bob)',
    takeaway: 'Applied principles of meaningful naming, short functions, clean comments, error handling, and robust unit testing directly to daily Flutter architectural flows.',
  ),
  BookModel(
    title: 'Design Patterns: Elements of Reusable Object-Oriented Software',
    author: 'Gang of Four (GoF)',
    takeaway: 'Successfully implemented architectural patterns such as Singleton, Factory, and Dependency Injection to decoupled services inside production Flutter repositories.',
  ),
  BookModel(
    title: 'The Pragmatic Programmer',
    author: 'Andrew Hunt & David Thomas',
    takeaway: 'Adopted key practices: DRY (Don\'t Repeat Yourself), automated testing/CI-CD, iterative development, refactoring, and treating coding as a craft.',
  ),
];
