#include "data_generation.h"

void passengers_gen() {
  std::string path_to_file = "../../data/passengers.csv";
  std::ofstream out;
  out.open(path_to_file);

  std::vector<std::string> m_names =
  {
    "Maxim", "Michael", "Ivan", "Igor", "Oleg",
    "Konstantin", "Alexandr", "Ewsey", "Egor",
    "Artem", "Vadim", "Vasiliy", "Victor",
    "Boris", "Roman", "Vitaliy", "Andrew"
  };

  std::vector<std::string> fm_names = {
    "Vera", "Maria", "Olga", "Daria", "Alexandra",
    "Polina", "Alina", "Alica", "Svetlana",
    "Ekaterina", "Elisaveta", "Anastasia",
  };

  std::vector<std::string> surnames = 
  {
    "Smirnov", "Sidorov", "Popov", "Ivanov",
    "Romanov", "Petrov", "Minin", "Lebedev",
    "Kuznetsov", "Volkov", "Fedorov", "Morozov",
    "Pavlov", "Sokolov", "Mikhailov", "Novikov",
    "Kozlov"
  };

  std::random_device rd;
  std::mt19937 gen(rd());
  std::uniform_int_distribution<int> passport_gen(600000,700000);
  std::uniform_int_distribution<int> age_gen(18, 70);
  std::uniform_int_distribution<int> gender_gen(0, 1);
  std::uniform_int_distribution<int> route_gen(1, 69);

  for (int i = 0; i < 100; ++i) {
    int passport = passport_gen(gen);
    int gender = gender_gen(gen);
    std::string fname = gender == 0 ? m_names[gen() % m_names.size()] : fm_names[gen() % fm_names.size()];
    std::string surname = gender == 0 ? surnames[gen() % surnames.size()] : surnames[gen() % surnames.size()] + "a";
    std::string name = fname + " " + surname;
    int age = age_gen(gen);
    int route_id = route_gen(gen);

    out << passport << "," << name << "," << age << ", " << route_id << "\n";
  }

  out.close();
}