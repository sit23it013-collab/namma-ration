// DATE SECTION

import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({Key? key}) : super(key: key);

  @override
  ScheduleScreenState createState() => ScheduleScreenState();
}

class ScheduleScreenState extends State<ScheduleScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  final Map<DateTime, List<String>> _events = {
    DateTime(2026, 2, 15): ['Ration Distribution - Shop #23'],
    DateTime(2026, 2, 28): ['Monthly Quota Update'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Distribution Schedule'),
        backgroundColor: Color(0xFF7CD35C),
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2026, 1, 1),
            lastDay: DateTime.utc(2026, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            eventLoader: (day) {
              return _events[DateTime.utc(day.year, day.month, day.day)] ?? [];
            },
            calendarStyle: CalendarStyle(
              todayDecoration: BoxDecoration(color: Color(0xFF7CD35C)),
            ),
          ),
          Expanded(
            child: _selectedDay != null
                ? ListView(
                    children: _events[_selectedDay]!
                        .map(
                          (event) => ListTile(
                            leading: Icon(
                              Icons.event,
                              color: Color(0xFF7CD35C),
                            ),
                            title: Text(event),
                            trailing: ElevatedButton(
                              child: Text('Book'),
                              onPressed: () {
                                // Book slot API call
                              },
                            ),
                          ),
                        )
                        .toList(),
                  )
                : Center(child: Text('Select a date')),
          ),
        ],
      ),
    );
  }
}
