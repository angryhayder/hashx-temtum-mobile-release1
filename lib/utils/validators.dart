class Validators {
  Validators._();

  static bool isValidEmail(String? email) {
    return RegExp(
                r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
            .stringMatch(email ?? "") ==
        email;
  }

  static bool isValidPassword(String? password) => (password?.length ?? 0) >= 8;

  static bool isValidName(String? name) => name?.isNotEmpty ?? false;
}
