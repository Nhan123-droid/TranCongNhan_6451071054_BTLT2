import '../models/option_model.dart';

class AppConstants {
  static const String appBarTitle = "Simple Dialog Demo";
  static const String dialogTitle = "Choose an option";

  static const List<DialogOption> dialogOptions = [
    DialogOption(label: "Option 1: Proceed", value: "Option 1: Proceed"),
    DialogOption(label: "Option 2: Settings", value: "Option 2: Settings"),
    DialogOption(label: "Option 3: Cancel", value: "Option 3: Cancel"),
    DialogOption(label: "MSSV: 6451071054",value: "6451071054"),
  ];
}