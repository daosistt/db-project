#include "data_generation.h"

void railways_gen() {
  std::string path_to_file = "../../data/railways.csv";
  std::ofstream out;
  out.open(path_to_file);

  std::random_device rd;
  std::mt19937 gen(rd());
  std::uniform_int_distribution<int> first(1, 19);
  std::uniform_int_distribution<int> second(1, 19);
  std::uniform_int_distribution<int> dist(100, 5000);

  for (int i = 0; i < 20; ++i) {
    int first_id = 0;
    int second_id = 0;
    while (true) {
      first_id = first(gen);
      second_id = second(gen);
      if (first_id != second_id) {
        break;
      }
    }

    int distance = dist(gen);

    out << first_id << "," << second_id << "," << distance << "\n";
  }

  out.close();
}