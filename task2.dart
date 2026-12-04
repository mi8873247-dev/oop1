
void main() {

  Holiday h1 = Holiday("Independence Day", 4, "July");

  Holiday h2 = Holiday("Christmas", 25, "December");

  Holiday h3 = Holiday("Another Holiday", 10, "July");

  print(h1.inSameMonth(h1, h2));

  print(h1.inSameMonth(h1, h3));

  List<Holiday> holidays = [h1, h2, h3];

  print(Holiday.avgDate(holidays));

}

class Holiday {

  String name;
  int day;
  String month;

  Holiday(this.name, this.day, this.month);

  bool inSameMonth(Holiday h1, Holiday h2) {

    if (h1.month == h2.month) {
      return true;
    } else {
      return false;
    }

  }

  static double avgDate(List<Holiday> holidays) {

    int sum = 0;

    for (int i = 0; i < holidays.length; i++) {
      sum = sum + holidays[i].day;
    }

    return sum / holidays.length;

  }

}
