class Api_endpoint {
  // ==================== AUTH ====================

  static const String TeacherLogin = "/Teacher/Login/";
  static const String LoginUsingSession = "/Teacher/LoginUsingSessionView/";
  static const String RegisterUser = "/Teacher/RegisterUserView/";
  static const String UserViews = "/Teacher/userviews/";
  static const String TeacherCrud = "/Teacher/TeacherCrud/";
  static const String LoginTeacher = "/Teacher/loginTeacher/";

  static const String UpdateUserEmails = "/Teacher/UpdateUserEmails/";
  static const String ResetAllPasswords = "/Teacher/ResetAllPasswordsAPIView/";

  static const String TokenRefresh = "/Teacher/auth/token/refresh/";
  static const String logout = "/Teacher/auth/token/logout/";

  // ==================== COLLEGE ====================

  static const String CollegeCrud = "/College/CollegeCrud/";

  // ==================== CLASSROOM ====================

  static const String DepartmentCrud = "/Classroom/DepartmentCrud/";
  static const String ProgramCrud = "/Classroom/ProgramCrud/";
  static const String ClassroomCrud = "/Classroom/ClassroomCrud/";
  static const String SimpleClassroomCrud =
      "/Classroom/simpleClassroomCrudView/";

  static const String SubjectCrud = "/Classroom/SubjectCrud/";
  static const String SubjectTeacherCrud = "/Classroom/SubjectTeacherCrud/";
  static const String TimeTableCrud = "/Classroom/TimeTableCrud/";

  // ==================== STUDENTS ====================

  static const String StudentCrud = "/Students/StudentCrud/";
  static const String StudentEnrollment = "/Students/StudentEnrollmentCrud/";
  static const String StudentFaceRecognizer =
      "/Students/StudentFaceRecognizerCrud/";

  // ==================== ATTENDANCE ====================

  static const String AttendanceSessionCrud =
      "/Attendance/AttendanceSessionCrud/";
  static const String AttendanceSessionUpdate =
      "/Attendance/AttendanceSessionUpdate/";

  static const String AttendanceLogRecordCrud =
      "/Attendance/AttendanceRecordCrud/";
  static const String VerifyStudentFace = "/Attendance/verify-student-face/";

  static String getStudentEnrollment(String date) {
    return date.isEmpty ? StudentEnrollment : "$StudentEnrollment?timing=$date";
  }
}
