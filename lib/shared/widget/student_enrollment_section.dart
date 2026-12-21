import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:singularity/feature/attendance_log/presentation/cubit/attendance_log_cubit.dart';
import 'package:singularity/feature/attendance_log/presentation/cubit/attendance_log_cubit_state.dart';
import 'package:singularity/feature/home/presentation/cubit/home_cubit.dart';
import 'package:singularity/shared/widget/status_class.dart';

// Import your actual AttendanceLogRecordCubit and AttendanceLogRecordState files.

class AttendanceLogSection extends StatelessWidget {
  final bool isHome;

  const AttendanceLogSection({super.key, required this.isHome});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AttendanceLogRecordCubit, AttendanceLogRecordState>(
      builder: (context, state) {
        switch (state.attRecStatus) {
          case ApiStatus.init:
            return const Center(
              child: Text('Initializing attendance log...'),
            );

          case ApiStatus.loading:
            return const Center(
              child: CircularProgressIndicator(),
            );

          case ApiStatus.success:
            final attendRecord = state.AttendanceLogRecord ?? [];

            if (attendRecord.isEmpty) {
              return const Center(
                child: Text('No attendance records available'),
              );
            }

            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Attendance Log',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        isHome
                            ? TextButton(
                                onPressed: () {
                                  context.read<HomeCubit>().change_index(1);
                                },
                                child: const Text(
                                  "View All",
                                  style: const TextStyle(color: Colors.blue),
                                ))
                            : const SizedBox.shrink()
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('Total records: ${attendRecord.length}'),
                    const SizedBox(height: 16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        dataRowMinHeight: 65,
                        dataRowMaxHeight: 90,
                        headingRowHeight: 50,
                        horizontalMargin: 12,
                        columnSpacing: 24,
                        headingRowColor: WidgetStateProperty.all(
                          Colors.blue.shade50,
                        ),
                        border: TableBorder.all(
                          color: Colors.grey.shade300,
                        ),
                        columns: const [
                          DataColumn(label: Text('Date')),
                          DataColumn(label: Text('Student')),
                          DataColumn(label: Text('Subject')),
                          DataColumn(label: Text('Day')),
                          DataColumn(label: Text('Period')),
                          DataColumn(label: Text('Time')),
                          DataColumn(label: Text('Status')),
                          DataColumn(label: Text('Recognition')),
                        ],
                        rows: (isHome ? attendRecord.take(5) : attendRecord)
                            .map((attend) {
                          final student = attend.enrollment?.student;

                          final timetable = attend.session?.timetablePeriod;

                          final subject = timetable?.subjectTeacher?.subject;

                          return DataRow(
                            cells: [
                              // Date
                              DataCell(
                                Text(
                                  attend.recognizedAt != null
                                      ? DateFormat('dd MMM yyyy').format(
                                          attend.recognizedAt!,
                                        )
                                      : '-',
                                ),
                              ),

                              // Student
                              DataCell(
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      student?.user?.username ?? 'N/A',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      '${student?.user?.registerNo ?? '-'}',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Subject
                              DataCell(
                                Text(subject?.subjectName ?? 'N/A'),
                              ),

                              // Day
                              DataCell(
                                Text(
                                  '${timetable?.dayOfWeek ?? '-'}',
                                ),
                              ),

                              // Period
                              DataCell(
                                Text(
                                  '${timetable?.periodNumber ?? '-'}',
                                ),
                              ),

                              // Time
                              DataCell(
                                Text(
                                  attend.recognizedAt != null
                                      ? DateFormat('hh:mm a').format(
                                          attend.recognizedAt!,
                                        )
                                      : '-',
                                ),
                              ),

                              // Status
                              DataCell(
                                Text(attend.status ?? '-'),
                              ),

                              // Recognition percentage
                              DataCell(
                                Text(
                                  attend.confidenceScore != null
                                      ? '${(attend.confidenceScore! * 100).toStringAsFixed(1)}%'
                                      : '-',
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            );

          case ApiStatus.failed:
            return Center(
              child: Text(
                state.err.isNotEmpty ? state.err : 'Attendance loading failed',
              ),
            );
        }
      },
    );
  }
}
