#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

HANDLE_ELEMENT_DATA() {
  ELEMENT_DATA = $1
  if [[ ! $ELEMENT_DATA ]]
  then 
  echo I could not find that element in the database.
  else
   IFS="|" read ATOMIC_NUMBER SYMBOL NAME ATOMIC_MASS MELTING_POINT BOILING_POINT TYPE <<< "$ELEMENT_DATA"
   echo -e "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
  fi
}

if [[ ! $1 ]]
then
echo Please provide an element as an argument.
else
if [[ $1 =~ ^[0-9]+$ ]]
then
  ELEMENT_DATA=$($PSQL "SELECT atomic_number, symbol, name, atomic_mass, melting_point_celsius, boiling_point_celsius, type FROM elements LEFT JOIN properties USING(atomic_number)  LEFT JOIN types USING(type_id) WHERE atomic_number = $1")
  HANDLE_ELEMENT_DATA ELEMENT_DATA
else
  ELEMENT_DATA=$($PSQL "SELECT atomic_number, symbol, name, atomic_mass, melting_point_celsius, boiling_point_celsius, type FROM elements LEFT JOIN properties USING(atomic_number)  LEFT JOIN types USING(type_id) WHERE symbol = '$1' OR name = '$1'")
  HANDLE_ELEMENT_DATA ELEMENT_DATA
fi
fi


