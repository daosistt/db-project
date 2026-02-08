#include "data_generation.h"

void companies_gen() {
  std::string path_to_file = "../../data/companies.csv";
  std::ofstream out;
  out.open(path_to_file);

  std::vector<std::string> names =
  {
    "MinTrans", "RZD", "OOO RYBAKOV", "FastFreight"
  , "GlobalShippers", "IronHorse", "PrimeCarriers", "UnitedCargo"
  , "SwiftTransit", "GoldenFreight", "OceanicHaulers", "SkylineLogistics"
  , "PioneerShipping", "GoydaTransport", "Roscosmos"
  };

  std::pair<std::string, std::string> countries("Russia", "Belarus");

  std::random_device rd;
  std::mt19937 gen(rd());
  std::uniform_int_distribution<int> duration_gen(5, 10);
  std::uniform_int_distribution<int> index_gen(0, 1);
  for (int i = 0; i < 15; ++i) {
    std::string name = names[i];
    int duration = duration_gen(gen);
    int index = index_gen(gen);
    std::string country = index == 0 ? countries.first : countries.second;
    std::string date = gen_date();

    out << name << "," << country << "," << date << "," << duration << "\n";
  }

  out.close();
}