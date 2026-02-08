#pragma once

#include <string>
#include <vector>
#include <random>
#include <fstream>

void stations_gen();
void trains_gen();
void routes_gen();
void railways_gen();

void companies_gen();
void products_gen();
void cmproutes_gen();

void passengers_gen();
void tickets_gen();

std::string gen_date();
std::pair<std::string, std::string> gen_time();
