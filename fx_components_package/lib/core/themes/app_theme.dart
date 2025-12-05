import 'package:flutter/material.dart' show Color;

/// Abstract class [AppThemes] serves as a blueprint for defining theme-specific properties
/// within the application. It ensures that all themes implement a consistent set of properties,
/// such as [fontFamily], and a comprehensive list of color names used across the app's UI.
/// This approach facilitates the creation of new themes by providing a structured template,
/// thereby preventing omissions of key color definitions and maintaining visual consistency.
/// Developers extending this class are required to define all abstract properties, ensuring
/// that each theme is complete and aligned with the app's design standards.

abstract class AppThemes {
  String get themeName;

  String get fontFamily;

  Color get primaryColor;

  Color get fontColor;

  Color get brandDeepBlue50;
  Color get brandDeepBlue100;
  Color get brandDeepBlue200;
  Color get brandDeepBlue300;
  Color get brandDeepBlue400;
  Color get brandDeepBlue500;
  Color get brandDeepBlue600;
  Color get brandDeepBlue700;
  Color get brandDeepBlue800;
  Color get brandDeepBlue900;
  Color get brandDeepBlue950Main;

  Color get brandLightBlue50;
  Color get brandLightBlue100;
  Color get brandLightBlue200;
  Color get brandLightBlue300;
  Color get brandLightBlue400;
  Color get brandLightBlue500;
  Color get brandLightBlue600;
  Color get brandLightBlue700Main;
  Color get brandLightBlue800;
  Color get brandLightBlue900;
  Color get brandLightBlue950;

  Color get accentTeal50;
  Color get accentTeal100;
  Color get accentTeal200;
  Color get accentTeal300;
  Color get accentTeal400;
  Color get accentTeal500;
  Color get accentTeal600;
  Color get accentTeal700;
  Color get accentTeal800;
  Color get accentTeal900;
  Color get accentTeal950;

  Color get accentLavender50;
  Color get accentLavender100;
  Color get accentLavender200;
  Color get accentLavender300;
  Color get accentLavender400;
  Color get accentLavender500;
  Color get accentLavender600;
  Color get accentLavender700;
  Color get accentLavender800;
  Color get accentLavender900;
  Color get accentLavender950;

  Color get accentPink50;
  Color get accentPink100;
  Color get accentPink200;
  Color get accentPink300;
  Color get accentPink400;
  Color get accentPink500;
  Color get accentPink600;
  Color get accentPink700;
  Color get accentPink800;
  Color get accentPink900;
  Color get accentPink950;

  Color get accentTangerine50;
  Color get accentTangerine100;
  Color get accentTangerine200;
  Color get accentTangerine300;
  Color get accentTangerine400;
  Color get accentTangerine500;
  Color get accentTangerine600;
  Color get accentTangerine700;
  Color get accentTangerine800;
  Color get accentTangerine900;
  Color get accentTangerine950;

  Color get statesSuccess50;
  Color get statesSuccess100;
  Color get statesSuccess200;
  Color get statesSuccess300;
  Color get statesSuccess400;
  Color get statesSuccess500;
  Color get statesSuccess600;
  Color get statesSuccess700;
  Color get statesSuccess800;
  Color get statesSuccess900;
  Color get statesSuccess950;

  Color get statesWarning50;
  Color get statesWarning100;
  Color get statesWarning200;
  Color get statesWarning300;
  Color get statesWarning400;
  Color get statesWarning500;
  Color get statesWarning600;
  Color get statesWarning700;
  Color get statesWarning800;
  Color get statesWarning900;
  Color get statesWarning950;

  Color get statesAlert50;
  Color get statesAlert100;
  Color get statesAlert200;
  Color get statesAlert300;
  Color get statesAlert400;
  Color get statesAlert500;
  Color get statesAlert600;
  Color get statesAlert700;
  Color get statesAlert800;
  Color get statesAlert900;
  Color get statesAlert950;

  Color get neutralGray50;
  Color get neutralGray100;
  Color get neutralGray200;
  Color get neutralGray300;
  Color get neutralGray400;
  Color get neutralGray500;
  Color get neutralGray600;
  Color get neutralGray700;
  Color get neutralGray800;
  Color get neutralGray900;
  Color get neutralGray950;

  Color get neutralTonal50;
  Color get neutralTonal100;
  Color get neutralTonal200;
  Color get neutralTonal300;
  Color get neutralTonal400;
  Color get neutralTonal500;
  Color get neutralTonal600;
  Color get neutralTonal700;
  Color get neutralTonal800;
  Color get neutralTonal900;
  Color get neutralTonal950;
}
