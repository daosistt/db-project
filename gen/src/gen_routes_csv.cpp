#include "data_generation.h"

void routes_gen() {
  std::string path_to_file = "../../data/routes.csv";
  std::ofstream out;
  out.open(path_to_file);

  std::random_device rd;
  std::mt19937 gen(rd());
  std::uniform_int_distribution<int> start(1, 19);
  std::uniform_int_distribution<int> destination(1, 19);
  std::uniform_int_distribution<int> train(1, 19);

  for (int i = 0; i < 70; ++i) {
    int start_id = start(gen);
    int destination_id = destination(gen);
    int train_id = train(gen);

    auto dts = gen_time();

    out << start_id << "," << destination_id << "," << dts.first << "," << dts.second << "," << train_id << "\n";
  }

  out.close();
}