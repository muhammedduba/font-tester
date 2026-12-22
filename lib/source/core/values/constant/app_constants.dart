import 'package:flutter/material.dart';

abstract class AppConstants {
  /// Max Lines
  static const int maxLines03 = 03;
  static const int maxLines08 = 08;
  static const int maxLines10 = 10;

  /// Constant Global widget
  static const String emptyText = '';

  /// Constant Border
  static const double border1_5 = 1.5;
  static const double border1_2 = 1.2;

  /// Constant opacity
  static const double opacity00 = 0.0;
  static const double opacity0_1 = 0.1;
  static const double opacity0_3 = 0.3;
  static const double opacity0_4 = 0.4;
  static const double opacity0_5 = 0.5;
  static const double opacity0_6 = 0.6;
  static const double opacity0_7 = 0.7;
  static const double opacity0_9 = 0.9;
  static const double opacity01 = 1.0;

  /// Constant duration
  static const int duration00 = 0;
  static const int duration01 = 1;
  static const int duration02 = 2;
  static const int duration05 = 5;
  static const int duration15 = 15;
  static const int duration60 = 60;
  static const int duration100 = 100;
  static const int duration150 = 150;
  static const int duration300 = 300;
  static const int duration400 = 400;
  static const int duration500 = 500;
  static const int duration600 = 600;
  static const int duration800 = 800;
  static const int duration1000 = 1000;
  static const int duration1200 = 1200;
  static const int duration2500 = 2500;
  static const int duration2000 = 2000;
  static const int duration40000 = 40000;

  /// Constant offsets
  static const Offset offset10 = Offset(10, 10);
  static const Offset offset00 = Offset(0, 0);
  static const Offset offset02 = Offset(0, 2);
  static const Offset offset0_1 = Offset(0, -1);

  /// Constant Tween
  static const double tween00 = 0;
  static const double tween0_9 = 0.9;
  static const double tween1_1 = 1.1;
  static const double tween12 = 12;

  /// Constant dash
  static const double dash20 = 20;
  static const double dash40 = 40;

  /// index
  static const int index00 = 00;
  static const int index01 = 01;
  static const int index03 = 03;
  static const int index05 = 05;
  static const int index08 = 08;

  /// elevations
  static const double elevation02 = 02;

  /// Thickness
  static const double thickness01 = 01;

  /// Width
  static const double minimumFontSize = 04;
  static const double maximumFontSize = 400;

  static const double deviceSize = 1100;

  static const double widthContainerText = 50;
  static const double highContainerTextMobile = 350;
  static const double highContainerTextDesktop = 400;

  static const double minimumSliderValue = 100;
  static const double maximumSliderValue = 900;

  static const String regularDefault = 'Regular (400)';

  static const List<double> fontSizesPopupMenuButton = [
    4,
    8,
    16,
    32,
    64,
    128,
    256,
    400,
  ];

  /// Preview presets
  static const String pangramArabic =
      'نص حكيم له سر قاطع وذو شأن عظيم مكتوب على ثوب أخضر ومغلف بجلد أزرق';
  static const String pangramLatin =
      'The quick brown fox jumps over the lazy dog. Sphinx of black quartz, judge my vow.';
  static const String digitsSample =
      '٠١٢٣٤٥٦٧٨٩ — 0123456789 — ١٤٤٧هـ · 2026م · ٪٧٥ · \$19.99';
  static const String poemArabic =
      'على قدر أهل العزم تأتي العزائم، وتأتي على قدر الكرام المكارم';

  /// Fake data
  // static const String fakeText =
  //     'No one shall be subjected to arbitrary arrest, detention or exile. Everyone is entitled in full equality to a fair and public hearing by an independent and impartial tribunal, in the determination of his rights and obligations and of any criminal charge against him. No one shall be subjected to arbitrary interference with his privacy, family, home or correspondence, nor to attacks upon his honour and reputation. Everyone has the right to the protection of the law against such interference or attacks. \n Everyone has the right to freedom of thought, conscience and religion; this right includes freedom to change his religion or belief, and freedom, either alone or in community with others and in public or private, to manifest his religion or belief in teaching, practice, worship and observance. Everyone has the right to freedom of opinion and expression; this right includes freedom to hold opinions without interference and to seek, receive and impart information and ideas through any media and regardless of frontiers. Everyone has the right to rest and leisure, including reasonable limitation of working hours and periodic holidays with pay. ';

  static const String fakeText =
      'أُحِلَّ لَكُمْ صَيْدُ الْبَحْرِ وَطَعَامُهُ مَتَاعًا لَّكُمْ وَلِلسَّيَّارَةِ ۖ وَحُرِّمَ عَلَيْكُمْ صَيْدُ الْبَرِّ مَا دُمْتُمْ حُرُمًا ۗ وَاتَّقُوا اللَّهَ الَّذِي إِلَيْهِ تُحْشَرُونَ (96) ۞ جَعَلَ اللَّهُ الْكَعْبَةَ الْبَيْتَ الْحَرَامَ قِيَامًا لِّلنَّاسِ وَالشَّهْرَ الْحَرَامَ وَالْهَدْيَ وَالْقَلَائِدَ ۚ ذَٰلِكَ لِتَعْلَمُوا أَنَّ اللَّهَ يَعْلَمُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ وَأَنَّ اللَّهَ بِكُلِّ شَيْءٍ عَلِيمٌ (97) اعْلَمُوا أَنَّ اللَّهَ شَدِيدُ الْعِقَابِ وَأَنَّ اللَّهَ غَفُورٌ رَّحِيمٌ (98) مَّا عَلَى الرَّسُولِ إِلَّا الْبَلَاغُ ۗ وَاللَّهُ يَعْلَمُ مَا تُبْدُونَ وَمَا تَكْتُمُونَ (99) قُل لَّا يَسْتَوِي الْخَبِيثُ وَالطَّيِّبُ وَلَوْ أَعْجَبَكَ كَثْرَةُ الْخَبِيثِ ۚ فَاتَّقُوا اللَّهَ يَا أُولِي الْأَلْبَابِ لَعَلَّكُمْ تُفْلِحُونَ (100) يَا أَيُّهَا الَّذِينَ آمَنُوا لَا تَسْأَلُوا عَنْ أَشْيَاءَ إِن تُبْدَ لَكُمْ تَسُؤْكُمْ وَإِن تَسْأَلُوا عَنْهَا حِينَ يُنَزَّلُ الْقُرْآنُ تُبْدَ لَكُمْ عَفَا اللَّهُ عَنْهَا ۗ وَاللَّهُ غَفُورٌ حَلِيمٌ (101) قَدْ سَأَلَهَا قَوْمٌ مِّن قَبْلِكُمْ ثُمَّ أَصْبَحُوا بِهَا كَافِرِينَ (102) مَا جَعَلَ اللَّهُ مِن بَحِيرَةٍ وَلَا سَائِبَةٍ وَلَا وَصِيلَةٍ وَلَا حَامٍ ۙ وَلَٰكِنَّ الَّذِينَ كَفَرُوا يَفْتَرُونَ عَلَى اللَّهِ الْكَذِبَ ۖ وَأَكْثَرُهُمْ لَا يَعْقِلُونَ (103)';
}
