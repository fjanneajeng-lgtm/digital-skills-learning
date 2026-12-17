import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'ms'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? enText = '',
    String? msText = '',
  }) =>
      [enText, msText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // WelcomePage
  {
    '5g1cl9vn': {
      'en': 'Welcome to Digital Skills Learning',
      'ms': 'Selamat datang ke Digital Skills Learning',
    },
    'b3zmdzd0': {
      'en': 'Learn smartphone skills easily, one step at a time.',
      'ms':
          'Belajar menggunakan telefon pintar dengan mudah, langkah demi langkah.',
    },
    'vi33t6xx': {
      'en': 'Continue as Guest',
      'ms': 'Teruskan sebagai tetamu',
    },
    'gknsvm0z': {
      'en': 'Log In',
      'ms': 'Log masuk',
    },
    'p42hclal': {
      'en': 'Home',
      'ms': 'Laman Utama',
    },
  },
  // LoginPage
  {
    'rxs8id42': {
      'en': 'Back',
      'ms': 'Kembali',
    },
    'yehrqjcf': {
      'en': 'Log In',
      'ms': 'Log masuk',
    },
    '78sdet0f': {
      'en': 'Welcome back! Enter your details to continue learning.',
      'ms': 'Selamat kembali! Masukkan maklumat anda untuk terus belajar.',
    },
    '6pp0by85': {
      'en': 'Reset Password',
      'ms': 'Tetapkan Semula Kata Laluan',
    },
    '1kic8k0u': {
      'en': 'Enter your email address to receive a password reset link.',
      'ms':
          'Masukkan alamat e-mel anda untuk menerima pautan bagi menetapkan semula kata laluan.',
    },
    'rigampsx': {
      'en': 'Email Address',
      'ms': 'Alamat e-mel',
    },
    'evshj3kv': {
      'en': 'Enter your email address',
      'ms': 'Masukkan alamat e-mel anda',
    },
    '7dpb8tp1': {
      'en': 'Enter a valid email address.',
      'ms': 'Masukkan alamat e-mel yang sah.',
    },
    'bzjvvqaz': {
      'en': 'Password',
      'ms': 'Kata laluan',
    },
    'k51fhvqb': {
      'en':
          'We could not log you in. Check your email, password and internet connection, then try again.',
      'ms':
          'Log masuk tidak berjaya. Semak e-mel, kata laluan dan sambungan internet anda. Kemudian cuba lagi.',
    },
    'yke8hehh': {
      'en': 'Log In',
      'ms': 'Log masuk',
    },
    'ffkst8uu': {
      'en': 'Enter your password',
      'ms': 'Masukkan kata laluan anda',
    },
    'atj3vekd': {
      'en':
          'If an account uses this email, a reset link will arrive in your inbox. Check your spam folder too.',
      'ms':
          'Jika e-mel ini berdaftar, anda akan menerima pautan untuk menetapkan semula kata laluan. Semak juga folder spam.',
    },
    'ig2v2rn5': {
      'en':
          'We could not send the link. Check your connection and try again later.',
      'ms':
          'Pautan tidak dapat dihantar. Semak sambungan internet dan cuba lagi nanti.',
    },
    'zqhmlxs8': {
      'en': 'Send Reset Link',
      'ms': 'Hantar Pautan',
    },
    'szxklpg1': {
      'en': 'Back to Log In',
      'ms': 'Ke Log Masuk',
    },
    'qs83yayv': {
      'en': 'Forgot Password?',
      'ms': 'Lupa Kata Laluan?',
    },
    'x5az5kc6': {
      'en': 'Create Account',
      'ms': 'Daftar Akaun',
    },
    '6kls8pwu': {
      'en': 'Home',
      'ms': 'Laman Utama',
    },
  },
  // HomePage
  {
    'itck2ch6': {
      'en': 'Hello, Learner!',
      'ms': 'Helo, Pelajar!',
    },
    'rrrwvu6c': {
      'en': 'What would you like to learn today?',
      'ms': 'Apa yang anda ingin pelajari hari ini?',
    },
    'nanvmxsw': {
      'en': 'Available Tutorials',
      'ms': 'Tutorial yang tersedia',
    },
    'yxmyf1m2': {
      'en': 'How to Use Google Maps',
      'ms': 'Cara menggunakan Google Maps',
    },
    'eicc7ovu': {
      'en': 'Learn to search for a place and get directions.',
      'ms': 'Belajar mencari tempat dan mendapatkan panduan arah.',
    },
    'prejmewb': {
      'en': 'Start Lesson',
      'ms': 'Mula Pelajaran',
    },
    'lemyqm41': {
      'en': 'Phone Settings',
      'ms': 'Tetapan telefon',
    },
    'wjq1a3va': {
      'en': 'Coming soon',
      'ms': 'Akan datang',
    },
    'eldawqqo': {
      'en': 'Online Safety',
      'ms': 'Keselamatan dalam talian',
    },
    'aa4z3wc7': {
      'en': 'Coming soon',
      'ms': 'Akan datang',
    },
    '5s6zv6pj': {
      'en': 'Learn',
      'ms': 'Belajar',
    },
    'mosz60u2': {
      'en': 'Settings',
      'ms': 'Tetapan',
    },
    'pf5nuxq6': {
      'en': 'Profile',
      'ms': 'Profil',
    },
  },
  // TutorialOverviewPage
  {
    'ns9te0gc': {
      'en': 'Back',
      'ms': 'Kembali',
    },
    'iqdgvd7k': {
      'en': 'Google Maps Tutorial',
      'ms': 'Tutorial Google Maps',
    },
    'jokodvq3': {
      'en': 'What you will learn',
      'ms': 'Apa yang akan anda pelajari',
    },
    'gq178rgi': {
      'en': 'Open Google Maps',
      'ms': 'Buka Google Maps',
    },
    '52sxn0jx': {
      'en': 'Search for a place',
      'ms': 'Cari tempat',
    },
    'nl5tjuul': {
      'en': 'Select the correct location',
      'ms': 'Pilih lokasi yang betul',
    },
    'xwyloi02': {
      'en': 'Start navigation',
      'ms': 'Mula Navigasi',
    },
    'kpbhwx8i': {
      'en': 'Practise safely',
      'ms': 'Berlatih dengan selamat',
    },
    'nvnyqu4b': {
      'en':
          'Try the steps in a practice screen without changing anything on your phone.',
      'ms':
          'Cuba langkah-langkah ini pada skrin latihan tanpa mengubah apa-apa pada telefon anda.',
    },
    'dw7ootbl': {
      'en': 'Start Tutorial',
      'ms': 'Mula Tutorial',
    },
  },
  // TutorialStep1Page
  {
    'z9hy4b6u': {
      'en': 'Back',
      'ms': 'Kembali',
    },
    'eq8g5i86': {
      'en': 'Step 1 of 5',
      'ms': 'Langkah 1 daripada 5',
    },
    'et9f5p2v': {
      'en': 'Open Google Maps',
      'ms': 'Buka Google Maps',
    },
    'dgss5h7a': {
      'en': 'Find the Google Maps icon on your phone and tap it once.',
      'ms': 'Cari ikon Google Maps pada telefon anda dan ketik sekali.',
    },
    'slqar2zj': {
      'en': 'Tap this icon',
      'ms': 'Ketik ikon ini',
    },
    '5tzhf5ww': {
      'en': 'Well done! You have opened Google Maps.',
      'ms': 'Syabas! Anda telah membuka Google Maps.',
    },
    'os1ariby': {
      'en': 'Google Maps',
      'ms': 'Google Maps',
    },
    'nkzslana': {
      'en': 'Repeat Step',
      'ms': 'Ulang Langkah',
    },
  },
  // TutorialStep5Page
  {
    'osa8y7pu': {
      'en': 'Back',
      'ms': 'Kembali',
    },
    '1zigk15j': {
      'en': 'Step 5 of 5',
      'ms': 'Langkah 5 daripada 5',
    },
    '6ebmfx0r': {
      'en': 'Start Navigation',
      'ms': 'Mula Navigasi',
    },
    'wfg2nblt': {
      'en': 'Tap the Start button to begin navigation to UNIMAS.',
      'ms': 'Ketik butang “Start” untuk memulakan navigasi ke UNIMAS.',
    },
    'hgjarqgf': {
      'en': 'Simulated navigation',
      'ms': 'Simulasi navigasi',
    },
    'ugubtxc1': {
      'en': 'Well done! You have successfully started navigation.',
      'ms': 'Syabas! Anda berjaya memulakan navigasi.',
    },
    'hy6h88w8': {
      'en': 'Google Maps',
      'ms': 'Google Maps',
    },
    'b385hng3': {
      'en': 'Repeat Step',
      'ms': 'Ulang Langkah',
    },
  },
  // TutorialStep4Page
  {
    'jjo732k1': {
      'en': 'Back',
      'ms': 'Kembali',
    },
    'onob4t09': {
      'en': 'Step 4 of 5',
      'ms': 'Langkah 4 daripada 5',
    },
    'hdoungom': {
      'en': 'Select the Correct Location',
      'ms': 'Pilih lokasi yang betul',
    },
    'br7e54ce': {
      'en': 'Tap Universiti Malaysia Sarawak (UNIMAS) from the search results.',
      'ms': 'Ketik Universiti Malaysia Sarawak (UNIMAS) dalam hasil carian.',
    },
    '76e5ri2h': {
      'en': 'Tap Main Campus',
      'ms': 'Ketik Kampus Utama',
    },
    'a8uraxdl': {
      'en': 'Not quite. Look for the Main Campus and try again.',
      'ms': 'Belum tepat. Cari Kampus Utama dan cuba lagi.',
    },
    '8xsnhur2': {
      'en': 'Repeat Step',
      'ms': 'Ulang Langkah',
    },
  },
  // TutorialStep3Page
  {
    'di84tcxo': {
      'en': 'Back',
      'ms': 'Kembali',
    },
    'kk935j29': {
      'en': 'Step 3 of 5',
      'ms': 'Langkah 3 daripada 5',
    },
    'meaccipv': {
      'en': 'Type a Place Name',
      'ms': 'Taip nama tempat',
    },
    'zbxpycg8': {
      'en': 'Type Universiti Malaysia Sarawak or UNIMAS into the search bar.',
      'ms': 'Taip Universiti Malaysia Sarawak atau UNIMAS dalam bar carian.',
    },
    'pdpwalpv': {
      'en': 'Type the place name here',
      'ms': 'Taip nama tempat di sini',
    },
    'dzvhprxv': {
      'en': 'Search here',
      'ms': 'Cari di sini',
    },
    'kky0gju5': {
      'en': 'Well done! You entered the correct place name.',
      'ms': 'Syabas! Anda telah memasukkan nama tempat yang betul.',
    },
    'f1r65wz7': {
      'en': 'Try typing UNIMAS or Universiti Malaysia Sarawak.',
      'ms': 'Cuba taip UNIMAS atau Universiti Malaysia Sarawak.',
    },
    'kcun1m1w': {
      'en': 'Repeat Step',
      'ms': 'Ulang Langkah',
    },
  },
  // TutorialStep2Page
  {
    'u4lfhudg': {
      'en': 'Back',
      'ms': 'Kembali',
    },
    'th1bavq6': {
      'en': 'Step 2 of 5',
      'ms': 'Langkah 2 daripada 5',
    },
    'd44r68a1': {
      'en': 'Tap the Search Bar',
      'ms': 'Ketik bar carian',
    },
    'rd2fpiu8': {
      'en':
          'Tap the search bar at the top of Google Maps to search for a place.',
      'ms':
          'Ketik bar carian di bahagian atas Google Maps untuk mencari tempat.',
    },
    '7cengojz': {
      'en': 'Tap this search bar',
      'ms': 'Ketik bar carian ini',
    },
    'bu9mrch1': {
      'en': 'Search here',
      'ms': 'Cari di sini',
    },
    '3mnezjtb': {
      'en': 'Repeat Step',
      'ms': 'Ulang Langkah',
    },
  },
  // PracticeIntroPage
  {
    'w2ab4x6q': {
      'en': 'Back',
      'ms': 'Kembali',
    },
    'y4w6zliw': {
      'en': 'Practise',
      'ms': 'Latihan',
    },
    'cz4nhy4d': {
      'en': 'Ready to Practise?',
      'ms': 'Sedia untuk Berlatih?',
    },
    'mild441g': {
      'en': 'Now it\'s your turn to try what you\'ve learned!',
      'ms': 'Sekarang giliran anda untuk mencuba apa yang telah anda pelajari!',
    },
    '8d6dkk6q': {
      'en': 'Your Practice Task',
      'ms': 'Tugasan Latihan Anda',
    },
    'otya43wp': {
      'en': 'Find Universiti Malaysia Sarawak (UNIMAS) and start navigation.',
      'ms': 'Cari Universiti Malaysia Sarawak (UNIMAS) dan mulakan navigasi.',
    },
    'oc5xmkht': {
      'en': 'Practise safely',
      'ms': 'Berlatih dengan selamat',
    },
    'hocneczm': {
      'en':
          'This is only a practice activity. Nothing will change on your phone.',
      'ms':
          'Ini hanyalah latihan. Tiada apa-apa yang akan berubah pada telefon anda.',
    },
    'z4tptih9': {
      'en': 'Start Practise',
      'ms': 'Mula Latihan',
    },
    't2yg07jo': {
      'en': 'Review Tutorial',
      'ms': 'Ulang Kaji Tutorial',
    },
  },
  // PracticeResultsPage
  {
    '2eo2gydr': {
      'en': 'Search Results',
      'ms': 'Hasil Carian',
    },
    'e037nxqm': {
      'en': 'Not quite. Please try selecting another location.',
      'ms': 'Belum tepat. Cuba pilih lokasi lain.',
    },
  },
  // PracticeSearchPage
  {
    'v8h09z5h': {
      'en': 'Search for a place',
      'ms': 'Cari tempat',
    },
    'jiwpkjn9': {
      'en': 'Search',
      'ms': 'Cari',
    },
  },
  // CompletionPage
  {
    '7ng6cqvp': {
      'en': 'Completed',
      'ms': 'Selesai',
    },
    '25n56b8k': {
      'en': 'Well Done!',
      'ms': 'Syabas!',
    },
    '6gk0lh0e': {
      'en':
          'You have successfully completed the Google Maps practice activity.',
      'ms': 'Anda telah berjaya menyelesaikan aktiviti latihan Google Maps.',
    },
    'zths0b0a': {
      'en': 'What You\'ve Learned',
      'ms': 'Apa yang telah anda pelajari',
    },
    'lo9fus2n': {
      'en': 'Open Google Maps',
      'ms': 'Buka Google Maps',
    },
    'lozaf7a1': {
      'en': 'Tap the search bar',
      'ms': 'Ketik bar carian',
    },
    'h13f8gag': {
      'en': 'Search for a place',
      'ms': 'Cari tempat',
    },
    'bhkbhyfc': {
      'en': 'Select the correct location',
      'ms': 'Pilih lokasi yang betul',
    },
    'kkfwd7xt': {
      'en': 'Start navigation',
      'ms': 'Mula Navigasi',
    },
    'g84ovcip': {
      'en': 'Return Home',
      'ms': 'Kembali ke Laman Utama',
    },
    'icvdz41n': {
      'en': 'Practise Again',
      'ms': 'Ulang Latihan',
    },
  },
  // LocationFoundPage
  {
    'aw68xh1a': {
      'en': 'Back',
      'ms': 'Kembali',
    },
    'yscqtpu1': {
      'en': 'Practise',
      'ms': 'Latihan',
    },
    '92cq24ej': {
      'en': 'Location Found!',
      'ms': 'Lokasi Ditemui!',
    },
    'coklaqx5': {
      'en': 'You selected the correct location.',
      'ms': 'Anda telah memilih lokasi yang betul.',
    },
    'evky2c3k': {
      'en': 'Google Maps',
      'ms': 'Google Maps',
    },
    'r6j8dste': {
      'en': 'You have successfully started navigation.',
      'ms': 'Anda telah berjaya memulakan navigasi.',
    },
    'o0bikutz': {
      'en': 'Complete Practise',
      'ms': 'Tamatkan Latihan',
    },
  },
  // SettingsPage
  {
    'eucq3bym': {
      'en': 'Settings',
      'ms': 'Tetapan',
    },
    'ejg3s43o': {
      'en': 'Personalise your learning experience.',
      'ms': 'Sesuaikan pengalaman pembelajaran anda.',
    },
    'z9yysz9l': {
      'en': 'Language',
      'ms': 'Bahasa',
    },
    '24bzsjr8': {
      'en': 'Choose your preferred language.',
      'ms': 'Pilih bahasa yang anda suka.',
    },
    'qukblj2p': {
      'en': 'English',
      'ms': 'English',
    },
    'wjdovb8z': {
      'en': 'Bahasa Melayu',
      'ms': 'Bahasa Melayu',
    },
    'ahk4ohbc': {
      'en': 'Text Size',
      'ms': 'Saiz Teks',
    },
    'tosu8zn6': {
      'en': 'Choose a comfortable reading size.',
      'ms': 'Pilih saiz teks yang selesa untuk dibaca.',
    },
    'pjya5aql': {
      'en': 'Standard',
      'ms': 'Standard',
    },
    '2qb0djr6': {
      'en': 'Large',
      'ms': 'Besar',
    },
    'txqlqev3': {
      'en': 'Extra Large',
      'ms': 'Sangat Besar',
    },
    'eirlkzbi': {
      'en': 'Learn one step at a time.',
      'ms': 'Belajar langkah demi langkah.',
    },
    '78zfgsrj': {
      'en': 'Settings are saved automatically.',
      'ms': 'Tetapan disimpan secara automatik.',
    },
    '3ug3wtfn': {
      'en': 'Learn',
      'ms': 'Belajar',
    },
    '0ic7vwza': {
      'en': 'Settings',
      'ms': 'Tetapan',
    },
    '19kndfkx': {
      'en': 'Profile',
      'ms': 'Profil',
    },
  },
  // ProfilePage
  {
    'zp8p9bqf': {
      'en': 'Profile',
      'ms': 'Profil',
    },
    'sairy682': {
      'en': 'View your learning journey.',
      'ms': 'Lihat perjalanan pembelajaran anda.',
    },
    '2vkmzijn': {
      'en': 'Guest Learner',
      'ms': 'Pelajar Tetamu',
    },
    'eb0p5fl2': {
      'en': 'You are learning as a guest.',
      'ms': 'Anda sedang belajar sebagai tetamu.',
    },
    'hnxsydu2': {
      'en': 'Logged In',
      'ms': 'Sudah Log Masuk',
    },
    'x1w22thd': {
      'en': 'Learning Progress',
      'ms': 'Kemajuan Pembelajaran',
    },
    '2kvphnwh': {
      'en': 'Tutorials Completed',
      'ms': 'Tutorial Selesai',
    },
    '56vysm94': {
      'en': 'Practices Completed',
      'ms': 'Latihan Selesai',
    },
    '7uogwpv0': {
      'en': 'My Learning',
      'ms': 'Pembelajaran Saya',
    },
    'cb7ey45e': {
      'en': 'Google Maps',
      'ms': 'Google Maps',
    },
    'bqdtttb4': {
      'en': 'Not Started',
      'ms': 'Belum Bermula',
    },
    'uu8noekt': {
      'en': 'In Progress',
      'ms': 'Sedang Berlangsung',
    },
    'mwwaqrqt': {
      'en': 'Tutorial Completed',
      'ms': 'Tutorial Selesai',
    },
    '4g7ipp4l': {
      'en': 'Tutorial and Practice Completed',
      'ms': 'Tutorial dan Latihan Selesai',
    },
    'art7rbmb': {
      'en': 'Continue Learning',
      'ms': 'Teruskan Pembelajaran',
    },
    'krgwr976': {
      'en': 'Log In',
      'ms': 'Log Masuk',
    },
    'x4wvhhf8': {
      'en': 'Log Out',
      'ms': 'Log Keluar',
    },
    'z0i0ef61': {
      'en': 'Learn',
      'ms': 'Belajar',
    },
    'i0sx1j67': {
      'en': 'Settings',
      'ms': 'Tetapan',
    },
    'fuz5nd1b': {
      'en': 'Profile',
      'ms': 'Profil',
    },
  },
  // RegistrationPage
  {
    'tzfwjgu8': {
      'en': 'Back',
      'ms': 'Kembali',
    },
    '4e89zxk7': {
      'en': 'Create Account',
      'ms': 'Daftar Akaun',
    },
    'v4ku0x6q': {
      'en': 'Enter your email and choose a password.',
      'ms': 'Masukkan alamat e-mel dan pilih kata laluan.',
    },
    'tvfu7d48': {
      'en': 'Save Profile',
      'ms': 'Simpan Profil',
    },
    '3mxzxbid': {
      'en': 'Name (optional)',
      'ms': 'Nama (pilihan)',
    },
    '577f58sv': {
      'en': 'Email Address',
      'ms': 'Alamat e-mel',
    },
    'rj9ecvvi': {
      'en': 'Use at least 6 characters for your password.',
      'ms': 'Gunakan sekurang-kurangnya 6 aksara untuk kata laluan anda.',
    },
    '0k09288v': {
      'en': 'Password',
      'ms': 'Kata laluan',
    },
    'zqc6lg4z': {
      'en': 'Confirm Password',
      'ms': 'Sahkan kata laluan',
    },
    '6tn8tz6l': {
      'en': 'The passwords do not match. Please enter them again.',
      'ms': 'Kata laluan tidak sepadan. Sila masukkan semula.',
    },
    '7fpq73gu': {
      'en':
          'We could not create your account. Check your internet connection or try a stronger password. If you already have an account, log in.',
      'ms':
          'Akaun tidak dapat didaftarkan. Semak sambungan internet atau cuba kata laluan yang lebih kuat. Jika anda sudah ada akaun, sila log masuk.',
    },
    'vmo2f3sr': {
      'en': 'Create Account',
      'ms': 'Daftar Akaun',
    },
    'bygtihym': {
      'en': 'Enter your email address',
      'ms': 'Masukkan alamat e-mel anda',
    },
    'tkr5fbu9': {
      'en': 'Enter a valid email address.',
      'ms': 'Masukkan alamat e-mel yang sah.',
    },
    '9mn7gviy': {
      'en': 'Enter your password',
      'ms': 'Masukkan kata laluan anda',
    },
    'wch3i07r': {
      'en': 'Use at least 6 characters.',
      'ms': 'Gunakan sekurang-kurangnya 6 aksara.',
    },
    'tyzkohzs': {
      'en': 'Confirm your password.',
      'ms': 'Sahkan kata laluan anda.',
    },
    'y4onkd32': {
      'en':
          'Your account was created, but your profile could not be saved. Check your connection and try again.',
      'ms':
          'Akaun anda sudah didaftarkan tetapi profil tidak dapat disimpan. Semak sambungan internet dan cuba lagi.',
    },
    'qzndmfun': {
      'en': 'Retry',
      'ms': 'Cuba Lagi',
    },
  },
  // NextStepButton
  {
    'wp9uky01': {
      'en': 'Next',
      'ms': 'Seterusnya',
    },
  },
  // RepeatStepButton
  {
    'um20hf9d': {
      'en': 'Repeat Step',
      'ms': 'Ulang Langkah',
    },
  },
  // FinishTutorialButton
  {
    'w3zetui8': {
      'en': 'Finish Tutorial',
      'ms': 'Tamatkan Tutorial',
    },
  },
  // TutorialPlaceResult
  {
    'd75j2jmg': {
      'en': 'Main Campus',
      'ms': 'Kampus Utama',
    },
    '6gc977xx': {
      'en': 'Kota Samarahan, Sarawak',
      'ms': 'Kota Samarahan, Sarawak',
    },
  },
  // TutorialSuccess
  {
    '0hvghkpi': {
      'en': 'Well done!',
      'ms': 'Syabas!',
    },
  },
  // TutorialSearchInput
  {
    'dejx4fyp': {
      'en': 'Search here',
      'ms': 'Cari di sini',
    },
  },
  // StadiumResult
  {
    'e9nrt8sb': {
      'en': 'UNIMAS Stadium',
      'ms': 'Stadium UNIMAS',
    },
    '1hc32iw6': {
      'en': 'Sports Facility',
      'ms': 'Kemudahan Sukan',
    },
    'nrecfohl': {
      'en': 'Kota Samarahan, Sarawak',
      'ms': 'Kota Samarahan, Sarawak',
    },
  },
  // PracticeLocationCard
  {
    'qd8vnmp4': {
      'en': 'Kota Samarahan, Sarawak',
      'ms': 'Kota Samarahan, Sarawak',
    },
  },
  // PracticeSearchButton
  {
    'ewmhei53': {
      'en': 'Search',
      'ms': 'Cari',
    },
  },
  // PracticeTaskHeader
  {
    'oafdbtll': {
      'en': 'Back',
      'ms': 'Kembali',
    },
    '0kh430lx': {
      'en': 'Practise',
      'ms': 'Latihan',
    },
    '5j9fsswy': {
      'en': 'Your Task',
      'ms': 'Tugasan Anda',
    },
    '1ikss3im': {
      'en': 'Find Universiti Malaysia Sarawak (UNIMAS) and start navigation.',
      'ms': 'Cari Universiti Malaysia Sarawak (UNIMAS) dan mulakan navigasi.',
    },
  },
  // Miscellaneous
  {
    'vkvy1vkh': {
      'en': '',
      'ms': '',
    },
    'r93b9ndg': {
      'en': '',
      'ms': '',
    },
    'xlk2eg4m': {
      'en': '',
      'ms': '',
    },
    '2rj61ia9': {
      'en': '',
      'ms': '',
    },
    'fl9qh2zj': {
      'en': '',
      'ms': '',
    },
    'c3q8zm6u': {
      'en': '',
      'ms': '',
    },
    '0jdmx2s5': {
      'en': '',
      'ms': '',
    },
    'xr3tx2g1': {
      'en': '',
      'ms': '',
    },
    'vy5fwcex': {
      'en': '',
      'ms': '',
    },
    'l4lv4fja': {
      'en': '',
      'ms': '',
    },
    'bqanrc8n': {
      'en': '',
      'ms': '',
    },
    'bekj7ozp': {
      'en': '',
      'ms': '',
    },
    '9g6mt044': {
      'en': '',
      'ms': '',
    },
    'o2n40kft': {
      'en': '',
      'ms': '',
    },
    'hh3ixft6': {
      'en': '',
      'ms': '',
    },
    '3cdsjxbx': {
      'en': '',
      'ms': '',
    },
    'ufenwjtm': {
      'en': '',
      'ms': '',
    },
    'lx3fi67q': {
      'en': '',
      'ms': '',
    },
    'alwya6v3': {
      'en': '',
      'ms': '',
    },
    '578n36nf': {
      'en': '',
      'ms': '',
    },
    '79kifnn5': {
      'en': '',
      'ms': '',
    },
    'h7xhnnlf': {
      'en': '',
      'ms': '',
    },
    'xg18m8we': {
      'en': '',
      'ms': '',
    },
    'lwggphgp': {
      'en': '',
      'ms': '',
    },
    'cjd8mse5': {
      'en': '',
      'ms': '',
    },
    'igf0ok3b': {
      'en': '',
      'ms': '',
    },
  },
].reduce((a, b) => a..addAll(b));
