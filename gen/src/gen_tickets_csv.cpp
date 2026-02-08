#include "data_generation.h"

void tickets_gen() {
  std::string path_to_file = "../../data/tickets.csv";
  std::ofstream out;
  out.open(path_to_file);

  std::random_device rd;
  std::mt19937 gen(rd());
  std::uniform_int_distribution<int> pass_gen(1, 99);
  std::uniform_int_distribution<int> route_gen(1, 69);
  std::uniform_int_distribution<int> price_gen(1000, 10000);
  std::uniform_int_distribution<int> seat_gen(1, 500);

  for (int i = 0; i < 100; ++i) {
    int pass_id = pass_gen(gen);
    int route_id = route_gen(gen);
    int price = price_gen(gen);
    price = price - (price % 100);
    int seat_num = seat_gen(gen);
    std::string dt = gen_date();

    out << pass_id << "," << route_id << "," << price << "," << seat_num << "," << dt << "\n";
  }

  out.close();
}