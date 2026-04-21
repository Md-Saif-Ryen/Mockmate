class EducationField{
  static List<String> getAllIndianDegrees() {
    return [
      // Undergraduate Degrees
      'B.Tech (Bachelor of Technology)',
      'B.E. (Bachelor of Engineering)',
      'B.Sc (Bachelor of Science)',
      'B.Com (Bachelor of Commerce)',
      'B.A. (Bachelor of Arts)',
      'BBA (Bachelor of Business Administration)',
      'BCA (Bachelor of Computer Applications)',
      'B.Pharm (Bachelor of Pharmacy)',
      'B.Arch (Bachelor of Architecture)',
      'B.Design (Bachelor of Design)',
      'B.Ed (Bachelor of Education)',
      'B.Lib (Bachelor of Library Science)',
      'B.P.Ed (Bachelor of Physical Education)',
      'B.S.W (Bachelor of Social Work)',
      'B.H.M (Bachelor of Hotel Management)',
      'B.M.M (Bachelor of Mass Media)',
      'B.F.A (Bachelor of Fine Arts)',
      'LL.B (Bachelor of Laws)',

      // Postgraduate Degrees
      'M.Tech (Master of Technology)',
      'M.E. (Master of Engineering)',
      'M.Sc (Master of Science)',
      'M.Com (Master of Commerce)',
      'M.A. (Master of Arts)',
      'MBA (Master of Business Administration)',
      'MCA (Master of Computer Applications)',
      'M.Pharm (Master of Pharmacy)',
      'M.Arch (Master of Architecture)',
      'M.Design (Master of Design)',
      'M.Ed (Master of Education)',
      'LL.M (Master of Laws)',
      'MSW (Master of Social Work)',
      'M.H.M (Master of Hotel Management)',

      // Doctoral Degrees
      'Ph.D (Doctor of Philosophy)',
      'D.Sc (Doctor of Science)',
      'D.Litt (Doctor of Literature)',

      // Diploma Degrees
      'Polytechnic Diploma',
      'Advanced Diploma',
      'Post Graduate Diploma',

      // Professional Degrees
      'MBBS (Bachelor of Medicine, Bachelor of Surgery)',
      'BDS (Bachelor of Dental Surgery)',
      'BAMS (Bachelor of Ayurvedic Medicine and Surgery)',
      'BHMS (Bachelor of Homeopathic Medicine and Surgery)',
      'BUMS (Bachelor of Unani Medicine and Surgery)',
      'BNYS (Bachelor of Naturopathy and Yogic Sciences)',
      'BVSc (Bachelor of Veterinary Science)',
      'B.P.T (Bachelor of Physiotherapy)',
      'B.O.T (Bachelor of Occupational Therapy)',
      'B.Sc Nursing',
      'Pharm.D (Doctor of Pharmacy)',

      // Integrated Degrees
      'Integrated M.Tech',
      'Integrated MBA',
      'Integrated M.Sc',
      'B.Tech + MBA',

      // Other Degrees
      'Chartered Accountant (CA)',
      'Company Secretary (CS)',
      'Certified Management Accountant (CMA)',
      'Certified Financial Planner (CFP)',
    ];
  }

  static List<String> getTopIndianUniversities() {
    return [
      // Central Universities
      'University of Delhi',
      'Jawaharlal Nehru University (JNU)',
      'Banaras Hindu University (BHU)',
      'Aligarh Muslim University (AMU)',
      'University of Calcutta',
      'University of Mumbai',
      'University of Madras',
      'University of Hyderabad',

      // IITs
      'IIT Bombay',
      'IIT Delhi',
      'IIT Madras',
      'IIT Kanpur',
      'IIT Kharagpur',
      'IIT Roorkee',
      'IIT Guwahati',
      'IIT Hyderabad',
      'IIT Indore',
      'IIT BHU Varanasi',

      // NITs
      'NIT Trichy',
      'NIT Surathkal',
      'NIT Warangal',
      'NIT Calicut',
      'NIT Rourkela',
      'NIT Durgapur',
      'NIT Patna',

      // IIITs
      'IIIT Hyderabad',
      'IIIT Bangalore',
      'IIIT Delhi',
      'IIIT Allahabad',

      // State Universities
      'Anna University',
      'Jadavpur University',
      'University of Pune',
      'Osmania University',
      'Andhra University',
      'University of Lucknow',
      'University of Rajasthan',
      'Gujarat University',
      'Panjab University',
      'University of Kerala',

      // Private Universities
      'VIT University',
      'SRM Institute of Science and Technology',
      'Amity University',
      'Manipal Academy of Higher Education (MAHE)',
      'BITS Pilani',
      'Shiv Nadar University',
      'Ashoka University',
      'Christ University',
      'Jain University',
      'LPU (Lovely Professional University)',

      // Other Premier Institutes
      'IISc Bangalore',
      'IIM Ahmedabad',
      'IIM Bangalore',
      'IIM Calcutta',
      'IIM Lucknow',
      'IIM Indore',
      'IIM Kozhikode',
      'NIFT Delhi',
      'NID Ahmedabad',
      'SPA Delhi',

      // Medical Colleges
      'AIIMS Delhi',
      'CMC Vellore',
      'Armed Forces Medical College (AFMC)',
      'Maulana Azad Medical College',
      'Grant Medical College',

      // International Universities
      'Stanford University',
      'Massachusetts Institute of Technology (MIT)',
      'Harvard University',
      'University of Cambridge',
      'University of Oxford',
      'National University of Singapore (NUS)',
      'University of Toronto',
      'University of Melbourne',
      'Technical University of Munich',
    ];
  }

 static List<String> getYearRange() {
    final currentYear = DateTime.now().year;
    final years = <String>[];
    for (int year = 1950; year <= currentYear + 5; year++) {
      years.add(year.toString());
    }
    return years.reversed.toList();
  }
}