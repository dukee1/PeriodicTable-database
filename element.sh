#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z "$1" ]]
then
  echo -e "Please provide an element as an argument."
  exit
fi

ELEMENT_INFO() {
  #Check if the input is a number
  if [[ "$1" =~ ^[0-9]+$ ]]
  then
    CONDITION="atomic_number = $1"
  else
    CONDITION="symbol = '$1' OR name = '$1'"
  fi

  #Search for an element in the database
  INFO=$($PSQL "SELECT atomic_number, symbol, name, atomic_mass, melting_point_celsius, boiling_point_celsius, type
  FROM elements
  INNER JOIN properties
  USING(atomic_number)
  INNER JOIN types
  USING(type_id)
  WHERE $CONDITION")
  if [[ -z "$INFO" ]]
  then
    echo "I could not find that element in the database."
  else
    echo "$INFO" | while IFS="|" read ATOMIC_NUMBER SYMBOL NAME ATOMIC_MASS MELTING_POINT BOILING_POINT TYPE
  do
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
  done
fi
}

ELEMENT_INFO "$1"