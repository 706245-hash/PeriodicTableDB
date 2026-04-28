#!/bin/bash

# thing for the psql database prompt
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# if no input
if [[ -z $1 ]]
then

echo -e "Please provide an element as an argument."

else
  # if input is a number
  if [[ $1 =~ ^-?[0-9]+$ ]]
  then
    SELECTED_ELEMENT=$($PSQL "select atomic_number,name,symbol,type,atomic_mass,melting_point_celsius,boiling_point_celsius from elements full join properties using(atomic_number) full join types using(type_id) where atomic_number=$1")
  else
    SELECTED_ELEMENT=$($PSQL "select atomic_number,name,symbol,type,atomic_mass,melting_point_celsius,boiling_point_celsius from elements full join properties using(atomic_number) full join types using(type_id) where symbol like '$1' or name ilike '$1'")
  fi

  # if no element
  if  [[ -z $SELECTED_ELEMENT ]]
  then
    # error msg
    echo "I could not find that element in the database."

  else
    echo $SELECTED_ELEMENT | while IFS='|' read ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELT_POINT BOIL_POINT 
    do
      # output
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT_POINT celsius and a boiling point of $BOIL_POINT celsius."
    done
  fi
fi

