#include "data_generation.h"

std::string gen_date() {
  std::random_device rd;
  std::mt19937 gen(rd());
  std::uniform_int_distribution<int> year_gen(2002, 2025);
  std::uniform_int_distribution<int> month_gen(1, 12);
  std::uniform_int_distribution<int> day_gen(1, 28);

  int year = year_gen(gen);
  int month = month_gen(gen);
  int day = day_gen(gen);

  std::string dt = std::to_string(year) + "-" + std::to_string(month) + "-" + std::to_string(day);
  return dt;
}

std::pair<std::string, std::string> gen_time() {
  std::random_device rd;
  std::mt19937 gen(rd());
  std::uniform_int_distribution<int> year_gen(2024, 2025);
  std::uniform_int_distribution<int> month_gen(1, 12);
  std::uniform_int_distribution<int> day_gen(1, 28);
  std::uniform_int_distribution<int> hour_gen(0, 23);
  std::uniform_int_distribution<int> min_gen(0, 59);
  std::uniform_int_distribution<int> sec_gen(0, 59);

  while (true) {
    int year1 = year_gen(gen), year2 = year_gen(gen);
    int month1 = month_gen(gen), month2 = month_gen(gen);
    int day1 = day_gen(gen), day2 = day_gen(gen);
    int hour1 = hour_gen(gen), hour2 = hour_gen(gen);
    int min1 = min_gen(gen), min2 = min_gen(gen);
    int sec1 = sec_gen(gen), sec2 = sec_gen(gen);

    if (year1 == year2 && month1 == month2 && day2 - day1 <= 14 && day2 - day1 > 0) {
      std::string dt1 = std::to_string(year1) + "-" + std::to_string(month1) + "-" + std::to_string(day1) + " "
      + std::to_string(hour1) + ":" + std::to_string(min1) + ":" + std::to_string(sec1);

      std::string dt2 = std::to_string(year2) + "-" + std::to_string(month2) + "-" + std::to_string(day2) + " "
      + std::to_string(hour2) + ":" + std::to_string(min2) + ":" + std::to_string(sec2);

      return {dt1, dt2};
    }
  }
}
