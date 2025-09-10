#!/bin/bash
# Interactive CRUD helper for the API

BASE_URL="http://94.237.59.30:50284/api.php"

read_all() {
  curl -s "$BASE_URL/city" | jq
}

read_one() {
  read -p "Enter city name: " city
  curl -s "$BASE_URL/city/$city" | jq
}

create_city() {
  read -p "Enter new city name: " city
  read -p "Enter country name: " country
  curl -sX POST "$BASE_URL/city" \
    -H 'Content-Type: application/json' \
    -d "{\"city_name\":\"$city\",\"country_name\":\"$country\"}" | jq
}

update_city() {
  read -p "Enter existing city name: " oldcity
  read -p "Enter new city name: " newcity
  read -p "Enter new country name: " country
  curl -sX PUT "$BASE_URL/city/$oldcity" \
    -H 'Content-Type: application/json' \
    -d "{\"city_name\":\"$newcity\",\"country_name\":\"$country\"}" | jq
}

delete_city() {
  read -p "Enter city name to delete: " city
  curl -sX DELETE "$BASE_URL/city/$city" | jq
}

menu() {
  clear
  echo "========== CRUD API MENU =========="
  echo "1) Read all cities"
  echo "2) Read one city"
  echo "3) Create city"
  echo "4) Update city"
  echo "5) Delete city"
  echo "6) Exit"
  echo "=================================="
}

while true; do
  menu
  read -p "Choose option [1-6]: " choice
  case $choice in
    1) read_all ;;
    2) read_one ;;
    3) create_city ;;
    4) update_city ;;
    5) delete_city ;;
    6) echo "Goodbye!"; exit 0 ;;
    *) echo "Invalid choice!" ;;
  esac
  echo
  read -p "Press Enter to continue..."
done
