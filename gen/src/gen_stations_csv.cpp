#include "data_generation.h"

void stations_gen() {
  std::string path_to_file = "../../data/stations.csv";
  std::ofstream out;
  out.open(path_to_file);

  std::pair<std::string, std::string> countries = {"Russia", "Belarus"};

  std::vector<std::string> ru_cities = {
    "Moscow", "Saint-Petersburg", "Kazan", "Kiev", "Kharkov",
    "Stavropol", "Dolgoprudny", "Saratov", "Chita", "Donetsk"
  };

  std::vector<std::string> rb_cities = {
    "Minsk", "Grodno", "Brest", "Mogilev"
  };

  //std::random_device rd;
  std::mt19937 gen;
  std::uniform_int_distribution<int> tracks_num(2, 15);
  std::uniform_int_distribution<int> city_index(0, 13);

  for (int i = 0; i < 20; ++i) {
    std::string country;
    std::string city;
    int index = city_index(gen);
    if (index < 9) {
      country = countries.first;
      city = ru_cities[index];
    } else {
      country = countries.second;
      city = rb_cities[index - 10];
    }
    int tracks = tracks_num(gen);

    out << country << "," << city << "," << tracks << "\n";
  }

  out.close();
}