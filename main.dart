import 'dart:io';

void main() {
  var workH = "0";
  var workM = "0";
  var workS = "0";
  var breakH = "0";
  var breakM = "0";
  var breakS = "0";
  stdout.write("Length of your work period (Use the format xxH,xxM,xxS): ");
  String workTime = stdin.readLineSync() ?? '';
  stdout.write("Length of your break period (Use the format xxH,xxM,xxS): ");
  String breakTime = stdin.readLineSync() ?? '';
  List workTimeL = workTime.split(",");
  for (String item in workTimeL) {
    if (item.contains("H")) {
      workH = item.replaceAll("H", "");
    }
    if (item.contains("M")) {
      workM = item.replaceAll("M", "");
    }
    if (item.contains("S")) {
      workS = item.replaceAll("S", "");
    }
  }
  List breakTimeL = breakTime.split(",");
  for (String item in breakTimeL) {
    if (item.contains("H")) {
      breakH = item.replaceAll("H", "");
    }
    if (item.contains("M")) {
      breakM = item.replaceAll("M", "");
    }
    if (item.contains("S")) {
      breakS = item.replaceAll("S", "");
    }
  }
  while (true) {
    print("Time for work!");
    sleep(
      Duration(
        hours: int.parse(workH),
        minutes: int.parse(workM),
        seconds: int.parse(workS),
      ),
    );
    print("Take a break!");
    sleep(
      Duration(
        hours: int.parse(breakH),
        minutes: int.parse(breakM),
        seconds: int.parse(breakS),
      ),
    );
  }
}
