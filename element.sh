#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# If first argument is not provided
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit 0
fi

# If first argument is number
if [[ $1 =~ ^[0-9]+$ ]]
then
  ATOMIC_NUMBER=$1
  RESULT=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM properties JOIN elements USING(atomic_number) JOIN types USING(type_id) WHERE atomic_number = $ATOMIC_NUMBER;")
  echo $RESULT

  # If first argument is symbol
else 
  if [[ $1 =~ ^[A-Za-z]{1,2}$ ]]
  then
    SYMBOL=$1
    RESULT=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM properties JOIN elements USING(atomic_number) JOIN types USING(type_id) WHERE SYMBOL = '$SYMBOL';")
  else
    NAME=$1
    RESULT=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM properties JOIN elements USING(atomic_number) JOIN types USING(type_id) WHERE name = '$NAME';")
  fi
fi

# If no result found
if [[ -z $RESULT ]]; then
  echo "I could not find that element in the database."
  exit 0
fi


# print the result
echo $RESULT | while IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT
do
  echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
done


