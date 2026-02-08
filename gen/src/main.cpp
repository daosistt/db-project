#include "data_generation.h"

int main() {

  stations_gen();
  trains_gen();
  routes_gen();
  railways_gen();

  companies_gen();
  products_gen();
  cmproutes_gen();

  passengers_gen();
  tickets_gen();

  return 0;
}