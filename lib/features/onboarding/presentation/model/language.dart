class Language {
  final String code;   
  final String label;  
  final String native; 

  const Language({
    required this.code,
    required this.label,
    required this.native,
  });
}

const languages = [
  Language(code: 'EN', label: 'English',  native: 'English'),
  Language(code: 'ने', label: 'Nepali',   native: 'नेपाली'),
  Language(code: 'हि', label: 'Hindi',    native: 'हिन्दी'),
];