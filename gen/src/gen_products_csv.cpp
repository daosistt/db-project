#include "data_generation.h"

void products_gen() {
  std::string path_to_file = "../../data/products.csv";
  std::ofstream out;
  out.open(path_to_file);

  std::vector<std::string> types = {"Oil", "Sand", "Wood", "Steel", "Stone", "Coal", "Mail", "Military equipment", "Food"};

  std::random_device rd;
  std::mt19937 gen(rd());
  std::uniform_int_distribution<int> weight_gen(1, 9000);
  std::uniform_int_distribution<int> profit_gen(100, 1000);

  for (int i = 0; i < 30; ++i) {
    std::string type = types[gen() % types.size()];
    int weight = weight_gen(gen);
    int profit = profit_gen(gen);

    out << type << "," << weight << "," << profit << "\n";
  }

  out.close();
}