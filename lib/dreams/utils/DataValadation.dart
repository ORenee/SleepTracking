
class DataValadation {

  String checkAlarmTime(String input) {
    String output = input;



    return output;
  }

  // String checkPassword(String input) {
  //   String output = input;
  //
  //   if (input.length < 6) {
  //     print("Password must be atleast 6 characters long");
  //     checkPassword(input);
  //   }
  //
  //   if (!regex.hasMatch(input))
  //
  //   if (input.contains(other))
  //
  //
  //   return output;
  // }

  /*
    Taken from the internet. Regex is scary.
    Here is an explanation of what this does:
      r'^
      (?=.*[A-Z])       // should contain at least one upper case
      (?=.*[a-z])       // should contain at least one lower case
      (?=.*?[0-9])      // should contain at least one digit
      (?=.*?[!@#\$&*~]) // should contain at least one Special character
      .{8,}             // Must be at least 8 characters in length
    $
    source: https://stackoverflow.com/questions/56253787/how-to-handle-textfield-validation-in-password-in-flutter
  */

  String? validatePassword(String input) {
    RegExp regex =
    RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');
    if (input.isEmpty) {
      return 'Please enter password'; //TODO: make the return values actually be what i want it to be
    } else {
      if (!regex.hasMatch(input)) {
        return 'Enter valid password';
      } else {
        return null;
      }
    }
  }

}