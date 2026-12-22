abstract class AttendanceRecordEvent{
  const AttendanceRecordEvent();
}

class GetAttendanceRecord extends AttendanceRecordEvent{
  final String date;

  GetAttendanceRecord({required this.date});

}
