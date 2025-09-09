import 'package:ar_guidance_fyp/Global/Global.dart';
import 'package:flutter/material.dart';
import '../Model/userlog.dart';

class Filterscreen extends StatefulWidget {
  final VoidCallback onApplyFilter;
  const Filterscreen({super.key, required this.onApplyFilter});

  @override
  State<Filterscreen> createState() => _FilterscreenState();
}

class _FilterscreenState extends State<Filterscreen> {
  bool isDateSelect = true;
  bool isTimeSelect = false;
  TimeOfDay? selectedStartTime;
  TimeOfDay? selectedEndTime;

  final datecontroller = TextEditingController();
  final startcontroller = TextEditingController();
  final endcontroller = TextEditingController();

  List<String> selectedItems = [];

  final allDetectedItems = [
    'car', 'bus', 'truck', 'bike',
    'red', 'green', 'yellow',
    'textsignboard', 'stop', 'speed', 'noparking'
  ];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        datecontroller.text = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  Future<void> _selectTime(BuildContext context, TextEditingController controller, bool isStartTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      final String formattedTime = picked.format(context);
      setState(() {
        controller.text = formattedTime;
        if (isStartTime) {
          selectedStartTime = picked;
        } else {
          selectedEndTime = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      color: const Color.fromARGB(255, 1, 31, 87),
      height: screenHeight,
      width: screenWidth,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text("    Filter By:", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 20),

            // Date Section
            _buildToggleSection("Date", isDateSelect, () {
              setState(() => isDateSelect = !isDateSelect);
            }),
            if (isDateSelect) _buildDatePicker(context),

            const SizedBox(height: 20),

            // Time Section
            _buildToggleSection("Time", isTimeSelect, () {
              setState(() => isTimeSelect = !isTimeSelect);
            }),
            if (isTimeSelect) _buildTimePickers(context),

            const SizedBox(height: 20),

            // Combined Filter Section (Object + Alert)
            _buildCheckboxSection("Detected Items (Object/Alert)", allDetectedItems, selectedItems),

            const SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
                  backgroundColor: const Color.fromARGB(255, 192, 173, 149),
                ),
                onPressed: _applyFilters,
                child: const Text("Apply Filter", style: TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold)),
              ),
            )
          ]),
        ),
      ),
    );
  }

  Widget _buildToggleSection(String title, bool expanded, VoidCallback onPressed) {
    return Row(
      children: [
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: EdgeInsets.zero,
            backgroundColor: const Color.fromARGB(255, 18, 167, 23),
            visualDensity: VisualDensity.compact,
            minimumSize: const Size(10, 10),
          ),
          onPressed: onPressed,
          label: Icon(expanded ? Icons.arrow_drop_up : Icons.arrow_drop_down, color: Colors.white),
        ),
        const SizedBox(width: 10),
        Container(
          height: 25,
          width: 100,
          padding: const EdgeInsets.only(left: 5),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6)),
          child: Text("$title:", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
        ),
      ],
    );
  }

  Widget _buildDatePicker(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.only(left: 60),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Select Date", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Row(
            children: [
              const Text("Enter Date", style: TextStyle(fontSize: 18)),
              const Spacer(),
              IconButton(onPressed: () => _selectDate(context), icon: const Icon(Icons.calendar_month)),
            ],
          ),
          TextFormField(
            controller: datecontroller,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: "Date",
              hintText: "YYYY-MM-DD",
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimePickers(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.only(left: 60),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          _buildTimePickerRow("Start Time", startcontroller, () => _selectTime(context, startcontroller, true)),
          const SizedBox(height: 10),
          _buildTimePickerRow("End Time", endcontroller, () => _selectTime(context, endcontroller, false)),
        ],
      ),
    );
  }

  Widget _buildTimePickerRow(String label, TextEditingController controller, VoidCallback onTap) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text("$label:", style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
            const Spacer(),
            IconButton(onPressed: onTap, icon: const Icon(Icons.access_time_filled_outlined))
          ],
        ),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            hintText: "HH:MM",
            labelText: label,
            hintStyle: const TextStyle(fontSize: 13),
            labelStyle: const TextStyle(fontSize: 13),
          ),
        ),
      ],
    );
  }

  Widget _buildCheckboxSection(String title, List<String> options, List<String> selectedList) {
    return Container(
      margin: const EdgeInsets.only(left: 60),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 15, bottom: 8),
            child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ),
          ...options.map((option) {
            return CheckboxListTile(
              value: selectedList.contains(option),
              onChanged: (bool? selected) {
                setState(() {
                  if (selected == true) {
                    selectedList.add(option);
                  } else {
                    selectedList.remove(option);
                  }
                });
              },
              title: Text(option),
              dense: true,
              controlAffinity: ListTileControlAffinity.leading,
            );
          }),
        ],
      ),
    );
  }

  void _applyFilters() {
    String selectedDateStr = datecontroller.text.trim();
    DateTime? baseDate;
    DateTime? startDateTime;
    DateTime? endDateTime;

    try {
      if (selectedDateStr.isNotEmpty) {
        baseDate = DateTime.parse(selectedDateStr);
      }

      if (selectedStartTime != null) {
        DateTime date = baseDate ?? DateTime.now();
        startDateTime = DateTime(date.year, date.month, date.day, selectedStartTime!.hour, selectedStartTime!.minute);
      }

      if (selectedEndTime != null) {
        DateTime date = baseDate ?? DateTime.now();
        endDateTime = DateTime(date.year, date.month, date.day, selectedEndTime!.hour, selectedEndTime!.minute);
      }

      List<Userlog> filtered = logs.where((log) {
        DateTime logDateTime = DateTime(log.date.year, log.date.month, log.date.day, log.time.hour, log.time.minute);

        if (baseDate != null && startDateTime == null && endDateTime == null) {
          if (log.date.year != baseDate.year ||
              log.date.month != baseDate.month ||
              log.date.day != baseDate.day) return false;
        }

        if (startDateTime != null && logDateTime.isBefore(startDateTime)) return false;
        if (endDateTime != null && logDateTime.isAfter(endDateTime)) return false;

        if (selectedItems.isNotEmpty) {
          final obj = log.detected_object.toLowerCase();
          final alert = log.alert.toLowerCase();
          if (!selectedItems.contains(obj) && !selectedItems.contains(alert)) return false;
        }

        return true;
      }).toList();

      setState(() {
        filteredLogs = filtered;
      });

      widget.onApplyFilter();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid date/time format: $e")));
    }
  }
}
