// lib/constants/roles.dart

class AppRoles {
  static const List<String> allRoles = [
    'Frontend Developer',
    'Backend Developer',
    'Full Stack Developer',
    'Mobile Developer (Flutter)',
    'Mobile Developer (React Native)',
    'iOS Developer',
    'Android Developer',
    'DevOps Engineer',
    'Cloud Architect',
    'Data Scientist',
    'Machine Learning Engineer',
    'UI/UX Designer',
    'Product Designer',
    'Product Manager',
    'Project Manager',
    'Scrum Master',
    'Software Architect',
    'Technical Lead',
    'Engineering Manager',
    'System Administrator',
    'Security Engineer',
    'Database Administrator',
    'Business Analyst',
    'Technical Writer',
  ];

  // Category wise roles
  static const Map<String, List<String>> rolesByCategory = {
    'Development': [
      'Frontend Developer',
      'Backend Developer',
      'Full Stack Developer',
      'Mobile Developer (Flutter)',
      'Mobile Developer (React Native)',
      'iOS Developer',
      'Android Developer',
    ],
    'DevOps & Cloud': [
      'DevOps Engineer',
      'Cloud Architect',
      'System Administrator',
      'Security Engineer',
      'Database Administrator',
    ],
    'Data & AI': [
      'Data Scientist',
      'Machine Learning Engineer',
    ],
    'Design': [
      'UI/UX Designer',
      'Product Designer',
    ],
    'Management': [
      'Product Manager',
      'Project Manager',
      'Scrum Master',
      'Engineering Manager',
      'Technical Lead',
    ],
    'Architecture': [
      'Software Architect',
    ],
    'Business': [
      'Business Analyst',
    ],
    'Documentation': [
      'Technical Writer',
    ],
  };
}