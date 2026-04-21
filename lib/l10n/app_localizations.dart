import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      "app_name": "MockMate",
      "welcome": "Welcome Aboard!",
      "welcome_sub": "Start your journey with us",
      "lets_start": "Let's Get Started",
      "lets_start_sub": "Tell us about yourself",
      "almost_there": "Almost There!",
      "almost_there_sub": "Share your expertise",
      "you_are_amazing": "You're Amazing!",
      "you_are_amazing_sub": "Complete your profile",

      "step": "Step",
      "of": "of",
      "back": "Back",
      "next": "Next",
      "finish": "Finish",

      "personal_info": "Personal Information",
      "personal_info_sub": "Please enter your details to get started",
      "name": "Full Name",
      "email": "Email Address",
      "phone": "Phone Number",
      "name_hint": "John Doe",
      "email_hint": "john@example.com",
      "phone_hint": "+91 9876543210",

      "select_role": "Select Your Role",
      "select_role_sub": "Choose the role that best describes you",
      "search_role": "Search role...",

      "experience_level": "Experience Level",
      "experience_sub": "How many years of experience do you have?",
      "years": "years",
      "fresher": "Fresher",
      "expert": "Expert",

      "your_skills": "Your Skills",
      "skills_sub": "Select the skills you're proficient in",
      "skills_available": "skills available for your role",
      "no_skills": "No predefined skills for this role",
      "add_skills_manually": "You can still add your skills manually",
      "select_skill": "Select at least one skill",

      "fill_all_fields": "Please fill all fields",
      "valid_email": "Enter a valid email address",
      "valid_phone": "Enter a valid phone number",
      "select_skills": "Please select at least one skill",
      "error_saving": "Error saving data",

      "dark_mode": "Dark Mode",
      "light_mode": "Light Mode",
      "system_mode": "System Mode",
      "language": "Language"
    },
    'es': {
      "app_name": "MockMate",
      "welcome": "¡Bienvenido a bordo!",
      "welcome_sub": "Comienza tu viaje con nosotros",
      "lets_start": "Comencemos",
      "lets_start_sub": "Cuéntanos sobre ti",
      "almost_there": "¡Casi allí!",
      "almost_there_sub": "Comparte tu experiencia",
      "you_are_amazing": "¡Eres increíble!",
      "you_are_amazing_sub": "Completa tu perfil",

      "step": "Paso",
      "of": "de",
      "back": "Atrás",
      "next": "Siguiente",
      "finish": "Finalizar",

      "personal_info": "Información Personal",
      "personal_info_sub": "Por favor, ingresa tus detalles para comenzar",
      "name": "Nombre Completo",
      "email": "Correo Electrónico",
      "phone": "Número de Teléfono",
      "name_hint": "Juan Pérez",
      "email_hint": "juan@example.com",
      "phone_hint": "+51 987654321",

      "select_role": "Selecciona tu Rol",
      "select_role_sub": "Elige el rol que mejor te describa",
      "search_role": "Buscar rol...",

      "experience_level": "Nivel de Experiencia",
      "experience_sub": "¿Cuántos años de experiencia tienes?",
      "years": "años",
      "fresher": "Principiante",
      "expert": "Experto",

      "your_skills": "Tus Habilidades",
      "skills_sub": "Selecciona las habilidades en las que eres competente",
      "skills_available": "habilidades disponibles para tu rol",
      "no_skills": "No hay habilidades predefinidas para este rol",
      "add_skills_manually": "Aún puedes agregar tus habilidades manualmente",
      "select_skill": "Por favor selecciona al menos una habilidad",

      "fill_all_fields": "Por favor completa todos los campos",
      "valid_email": "Ingresa un correo electrónico válido",
      "valid_phone": "Ingresa un número de teléfono válido",
      "select_skills": "Por favor selecciona al menos una habilidad",
      "error_saving": "Error al guardar los datos",

      "dark_mode": "Modo Oscuro",
      "light_mode": "Modo Claro",
      "system_mode": "Modo Sistema",
      "language": "Idioma"
    }
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  // Getters for commonly used strings
  String get appName => translate('app_name');
  String get welcome => translate('welcome');
  String get welcomeSub => translate('welcome_sub');
  String get letsStart => translate('lets_start');
  String get letsStartSub => translate('lets_start_sub');
  String get almostThere => translate('almost_there');
  String get almostThereSub => translate('almost_there_sub');
  String get youAreAmazing => translate('you_are_amazing');
  String get youAreAmazingSub => translate('you_are_amazing_sub');

  String get step => translate('step');
  String get stepOf => translate('of');  // Changed from 'of' to 'stepOf' to avoid keyword conflict
  String get back => translate('back');
  String get next => translate('next');
  String get finish => translate('finish');

  String get personalInfo => translate('personal_info');
  String get personalInfoSub => translate('personal_info_sub');
  String get name => translate('name');
  String get email => translate('email');
  String get phone => translate('phone');
  String get nameHint => translate('name_hint');
  String get emailHint => translate('email_hint');
  String get phoneHint => translate('phone_hint');

  String get selectRole => translate('select_role');
  String get selectRoleSub => translate('select_role_sub');
  String get searchRole => translate('search_role');

  String get experienceLevel => translate('experience_level');
  String get experienceSub => translate('experience_sub');
  String get years => translate('years');
  String get fresher => translate('fresher');
  String get expert => translate('expert');

  String get yourSkills => translate('your_skills');
  String get skillsSub => translate('skills_sub');
  String get skillsAvailable => translate('skills_available');
  String get noSkills => translate('no_skills');
  String get addSkillsManually => translate('add_skills_manually');
  String get selectSkill => translate('select_skill');

  String get fillAllFields => translate('fill_all_fields');
  String get validEmail => translate('valid_email');
  String get validPhone => translate('valid_phone');
  String get selectSkills => translate('select_skills');
  String get errorSaving => translate('error_saving');

  String get darkMode => translate('dark_mode');
  String get lightMode => translate('light_mode');
  String get systemMode => translate('system_mode');
  String get language => translate('language');
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'es'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}