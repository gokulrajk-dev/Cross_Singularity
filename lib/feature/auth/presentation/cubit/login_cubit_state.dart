enum loginStatus { idle,loading, success, failed }

enum Userrole { student, hod, mentor, subject_Teacher }

class LoginCubitState {
  final Userrole role;
  final loginStatus log;
  final String err;

  LoginCubitState({this.log=loginStatus.idle, this.err ="", this.role =Userrole.student});
}
