#include "data_generation.h"

void trains_gen() {
  std::string path_to_file = "../../data/trains.csv";
  std::ofstream out;
  out.open(path_to_file);

  std::vector<std::string> types = {"Express", "Regional", "Night", "Freight", "High-speed", "Сommercial", "State"};

  std::random_device rd;
  std::mt19937 gen(rd());
  std::uniform_int_distribution<int> wagon_num(1, 35);
  std::uniform_int_distribution<int> capacity(2000, 10000);

  for (int i = 0; i < 20; ++i) {
    std::string type = types[gen() % types.size()];
    int wagons = wagon_num(gen);
    int cap = capacity(gen);
    cap -= (cap % 1000);

    out << type << "," << wagons << "," << cap << "\n";
  }

  out.close();
}