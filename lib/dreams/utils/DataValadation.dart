
class DataValadation {

  ///validates the hour time to make sure it isnt out of bounds
  ///
  ///if the number is out of bounds, it sets it to the nearest min/max
  ///
  ///eg. if you enter "0:45" itll set the value to "1:45"
  int checkAlarmHourTime(int hour) {
    //check to see if the hour is within 1-12
    if (hour < 1 || hour > 12) {
      if (hour > 12) hour = 12;
      if (hour < 1) hour = 1;
    }
    return hour;
  }

  ///validates the minute time to make sure it isnt out of bounds
  ///
  ///if the number is out of bounds, it sets it to the nearest min/max
  ///
  ///eg. if you enter "5:67" itll set the value to "5:59"
  int checkAlarmMinuteTime(int minute) {
    //check to see if the minute is within 0-59
    if (minute < 0 || minute > 59) {
      if (minute < 0) minute = 0;
      if (minute > 59) minute = 59;
    }
    return minute;
  }


  ///validates the hour time to make sure it isnt out of bounds
  ///
  ///if the number is out of bounds, it sets it to the nearest min/max
  ///
  ///eg. if you enter "26" itll set the value to "24"
  int checkHourTime(int hour) {
    //check to see if the hour is within 1-12
    if (hour < 0 || hour > 24) {
      if (hour > 24) hour = 24;
      if (hour < 0) hour = 0;
    }
    return hour;
  }

  ///validates the input to make sure it isnt out of bounds
  ///
  ///if the number is out of bounds, it sets it to the nearest min/max
  ///
  ///eg. if you enter "-16" itll set the value to "0"
  int checkHealthLogInput(int input) {
    if (input < 0) input = 0;
    return input;
  }


  ///Taken from the internet. Regex is scary.
  ///
  ///Here is an explanation of what this does:
  ///
  ///  r'^
  ///
  ///  (?=.*[A-Z])        -should contain at least one upper case
  ///
  ///  (?=.*[a-z])        -should contain at least one lower case
  ///
  ///  (?=.*?[0-9])       -should contain at least one digit
  ///
  ///  (?=.*?[!@#\$&*~])  -should contain at least one Special character
  ///
  ///  .{8,}              -Must be at least 8 characters in length
  ///
  /// $
  ///
  ///source: https://stackoverflow.com/questions/56253787/how-to-handle-textfield-validation-in-password-in-flutter
  String validatePassword(String input) {
    RegExp regex =
    RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');
    if (input.isEmpty) {
      print('Please enter password');
      throw FormatException("Cannot have an empty password");
    } else {
      if (!regex.hasMatch(input)) {
        throw FormatException('''Enter valid password. Password should contain atleast:
                   * one upper case letter
                   * one lower case letter
                   * one digit
                   * one special character
                   * 8 characters in length''');
      } else {
          return input;
      }
    }

  }

}