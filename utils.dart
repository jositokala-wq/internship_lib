class Validators {
  bool validate(String? value) {
    if (value!= null && value.isNotEmpty) {
      return true;
    } else {
      return false;
    }
  }
}
