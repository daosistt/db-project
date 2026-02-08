#include <string>
#include <vector>
#include <random>
#include <fstream>

void cmproutes_gen() {
  std::string path_to_file = "../../data/company_routes.csv";
  std::ofstream out;
  out.open(path_to_file);

  std::random_device rd;
  std::mt19937 gen(rd());
  std::uniform_int_distribution<int> company_gen(1, 14);
  std::uniform_int_distribution<int> route_gen(1, 69);
  std::uniform_int_distribution<int> product_gen(1, 29);

  for (int i = 0; i < 30; ++i) {
    int company_id = company_gen(gen);
    int route_id = route_gen(gen);
    int product_id = product_gen(gen);

    out << company_id << "," << route_id << "," << product_id << "\n";
  }

  out.close();
}