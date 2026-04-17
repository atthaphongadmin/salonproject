#! /bin/bash
PSQL="psql --username=freecodecamp --dbname=salon  --tuples-only -c"

#echo $($PSQL "TRUNCATE customers, appointments RESTART IDENTITY")

SERVICE_ITEMS=$($PSQL "SELECT service_id, name FROM services order by service_id");

MAIN_MENU() {
  echo -e "\n~~~~~ MY SALON ~~~~~"
  if [[ $1 ]]
  then
    echo -e "\n$1"
  fi

  echo -e "\nWelcome to My Salon, how can I help you?\n"

  echo "$SERVICE_ITEMS" | while read SERVICE_ID BAR NAME
  do
    echo -e "$SERVICE_ID) $NAME"  
  done

  read SERVICE_ID_SELECTED
  case $SERVICE_ID_SELECTED in
    1) RESERVE_CUT;;
    2) RESERVE_COLOR;;
    3) RESERVE_PERM;;
    4) RESERVE_STYLE;;
    5) RESERVE_TRIM;;
    *) MAIN_MENU "I could not find that service. What would you like today?"
    esac
    
}

RESERVE_CUT() {
  echo -e "\nWhat's your phone number?"
  read CUSTOMER_PHONE

  #GET customers check phone number
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")

  if [[ -z $CUSTOMER_NAME ]]
  then
    echo -e "\nI don't have a record for that phone number, what's your name?"
    read CUSTOMER_NAME
    INSERT_CUSTOMER=$($PSQL "INSERT INTO customers(name, phone) VALUES('$CUSTOMER_NAME', '$CUSTOMER_PHONE')")
    
    if [[ -z $INSERT_CUSTOMER ]]
    then
      MAIN_MENU "Sorry, I can't record please contact admin"
    else
      CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")
    fi
  fi

  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE  phone='$CUSTOMER_PHONE'")
  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id=$SERVICE_ID_SELECTED")

  if [[ -z $CUSTOMER_ID ]]
  then
    MAIN_MENU "I can't found customer"
  else 
    echo -e "\nWhat time would you like your $(echo $SERVICE_NAME | sed -r 's/^ *| *$//g'), $(echo $CUSTOMER_NAME | sed -r 's/^ *| *$//g')?"
    read SERVICE_TIME

    INSERT_APPOINTMENTS=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")
    if [[ -z $INSERT_APPOINTMENTS ]]
    then
      MAIN_MENU "I don't appointment"
    else
      echo -e "\nI have put you down for a $(echo $SERVICE_NAME | sed -r 's/^ *| *$//g') at $(echo $SERVICE_TIME | sed -r 's/^ *| *$//g'), $(echo $CUSTOMER_NAME | sed -r 's/^ *| *$//g').\n"
    fi
  fi
}

RESERVE_COLOR() {
  echo -e "\nWhat's your phone number?"
  read CUSTOMER_PHONE

  #GET customers check phone number
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")

  if [[ -z $CUSTOMER_NAME ]]
  then
    echo -e "\nI don't have a record for that phone number, what's your name?"
    read CUSTOMER_NAME
    INSERT_CUSTOMER=$($PSQL "INSERT INTO customers(name, phone) VALUES('$CUSTOMER_NAME', '$CUSTOMER_PHONE')")
    
    if [[ -z $INSERT_CUSTOMER ]]
    then
      MAIN_MENU "Sorry, I can't record please contact admin"
    else
      CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")
    fi
  fi
 
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE  phone='$CUSTOMER_PHONE'")
  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id=$SERVICE_ID_SELECTED")

  if [[ -z $CUSTOMER_ID ]]
  then
    MAIN_MENU "I can't found customer"
  else 
    echo -e "\nWhat time would you like your $(echo $SERVICE_NAME | sed -r 's/^ *| *$//g'), $(echo $CUSTOMER_NAME | sed -r 's/^ *| *$//g')?"
    read SERVICE_TIME

    INSERT_APPOINTMENTS=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")
    if [[ -z $INSERT_APPOINTMENTS ]]
    then
      MAIN_MENU "I don't appointment"
    else
      echo -e "\nI have put you down for a $(echo $SERVICE_NAME | sed -r 's/^ *| *$//g') at $(echo $SERVICE_TIME | sed -r 's/^ *| *$//g'), $(echo $CUSTOMER_NAME | sed -r 's/^ *| *$//g').\n"
    fi
  fi
}

RESERVE_PERM() {
  echo "PERM"
}

RESERVE_STYLE() {
  echo "STYLE"
}

RESERVE_TRIM() {
  echo "TRIM"
}

MAIN_MENU