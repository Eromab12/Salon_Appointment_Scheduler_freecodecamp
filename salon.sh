#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=salon --no-align --tuples-only -c"

 echo -e "\n~~~~~ MY SALON ~~~~~\n"

MAIN_MENU()
{
 if [[ $1 ]]
  then
  echo -e "\n$1"
  fi
  echo -e "\nWelcome to My Salon, how can I help you?"
  echo  "1) cut" 
  echo  "2) color"
  echo  "3) perm" 
  echo  "4) style"
  echo  "5) trim"
  echo  "6) exit"
  read SERVICE_ID_SELECTED

case $SERVICE_ID_SELECTED in
  1) 
    CUT_SERVICE
		;;
  2) 
    COLOR_SERVICE
    ;;  
	3)
    PERM_SERVICE
    ;;
  4)
    STYLE_SERVICE
    ;;
  5)
    TRIM_SERVICE
    ;;  
  6)
    echo "Thanks for using salon program, come back again :)"
    exit 1
    ;;
  *)
		MAIN_MENU "I could not find that service. What would you like today?"
    ;;
esac


}



CUT_SERVICE()
{
 # find phone number
  echo -e "\n What's your phone number?"
  read CUSTOMER_PHONE
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
  #check if number is empty
  if [[ -z $CUSTOMER_ID ]]
  then
    #ask for the name instead
    echo -e "\nI don't have a record for that phone number, what's your name?"
    read CUSTOMER_NAME
    #save the customer's name and phone
    echo "$($PSQL "INSERT INTO customers(phone,name) VALUES ('$CUSTOMER_PHONE','$CUSTOMER_NAME') ")"
    
    #call for the customer_id again
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
    
    echo -e "\nWhat time would you like your cut, $CUSTOMER_NAME? (type it in this format HH:MM please)"
    read SERVICE_TIME

    #querie for save the appointment
    echo "$($PSQL "INSERT INTO appointments(customer_id,time,service_id) VALUES ($CUSTOMER_ID, '$SERVICE_TIME', 1)")"
    echo -e "\nI have put you down for a cut at $SERVICE_TIME, $CUSTOMER_NAME."
  else
    CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")
    echo -e "\nWhat time would you like your cut, $CUSTOMER_NAME? (type it in this format HH:MM please)"
    read SERVICE_TIME
    #querie for save the appointment
    echo "$($PSQL "INSERT INTO appointments(customer_id,time,service_id) VALUES ($CUSTOMER_ID, '$SERVICE_TIME', 1)")"
    echo -e "\nI have put you down for a cut at $SERVICE_TIME, $CUSTOMER_NAME."
  fi

}

COLOR_SERVICE()
{
 # find phone number
  echo -e "\n What's your phone number?"
  read CUSTOMER_PHONE
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
  #check if number is empty
  if [[ -z $CUSTOMER_ID ]]
  then
    #ask for the name instead
    echo -e "\nI don't have a record for that phone number, what's your name?"
    read CUSTOMER_NAME
    #save the customer's name and phone
    echo "$($PSQL "INSERT INTO customers(phone,name) VALUES ('$CUSTOMER_PHONE','$CUSTOMER_NAME') ")"
    
    #call for the customer_id again
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
    
    echo -e "\nWhat time would you like your color, $CUSTOMER_NAME? (type it in this format HH:MM please)"
    read SERVICE_TIME

    #querie for save the appointment
    echo "$($PSQL "INSERT INTO appointments(customer_id,time,service_id) VALUES ($CUSTOMER_ID, '$SERVICE_TIME', 2)")"
    echo -e "\nI have put you down for a color at $SERVICE_TIME, $CUSTOMER_NAME."
  else
    CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")
    echo -e "\nWhat time would you like your color, $CUSTOMER_NAME? (type it in this format HH:MM please)"
    read SERVICE_TIME
    #querie for save the appointment
    echo "$($PSQL "INSERT INTO appointments(customer_id,time,service_id) VALUES ($CUSTOMER_ID, '$SERVICE_TIME', 2)")"
    echo -e "\nI have put you down for a color at $SERVICE_TIME, $CUSTOMER_NAME."
  fi

}

PERM_SERVICE()
{
 # find phone number
  echo -e "\n What's your phone number?"
  read CUSTOMER_PHONE
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
  #check if number is empty
  if [[ -z $CUSTOMER_ID ]]
  then
    #ask for the name instead
    echo -e "\nI don't have a record for that phone number, what's your name?"
    read CUSTOMER_NAME
    #save the customer's name and phone
    echo "$($PSQL "INSERT INTO customers(phone,name) VALUES ('$CUSTOMER_PHONE','$CUSTOMER_NAME') ")"
    
    #call for the customer_id again
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
    
    echo -e "\nWhat time would you like your perm, $CUSTOMER_NAME? (type it in this format HH:MM please)"
    read SERVICE_TIME

    #querie for save the appointment
    echo "$($PSQL "INSERT INTO appointments(customer_id,time,service_id) VALUES ($CUSTOMER_ID, '$SERVICE_TIME', 3)")"
    echo -e "\nI have put you down for a perm at $SERVICE_TIME, $CUSTOMER_NAME."
  else
    CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")
    echo -e "\nWhat time would you like your perm, $CUSTOMER_NAME? (type it in this format HH:MM please)"
    read SERVICE_TIME
    #querie for save the appointment
    echo "$($PSQL "INSERT INTO appointments(customer_id,time,service_id) VALUES ($CUSTOMER_ID, '$SERVICE_TIME', 3)")"
    echo -e "\nI have put you down for a perm at $SERVICE_TIME, $CUSTOMER_NAME."
  fi

}

STYLE_SERVICE()
{
 # find phone number
  echo -e "\n What's your phone number?"
  read CUSTOMER_PHONE
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
  #check if number is empty
  if [[ -z $CUSTOMER_ID ]]
  then
    #ask for the name instead
    echo -e "\nI don't have a record for that phone number, what's your name?"
    read CUSTOMER_NAME
    #save the customer's name and phone
    echo "$($PSQL "INSERT INTO customers(phone,name) VALUES ('$CUSTOMER_PHONE','$CUSTOMER_NAME') ")"
    
    #call for the customer_id again
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
    
    echo -e "\nWhat time would you like your style, $CUSTOMER_NAME? (type it in this format HH:MM please)"
    read SERVICE_TIME

    #querie for save the appointment
    echo "$($PSQL "INSERT INTO appointments(customer_id,time,service_id) VALUES ($CUSTOMER_ID, '$SERVICE_TIME', 4)")"
    echo -e "\nI have put you down for a style at $SERVICE_TIME, $CUSTOMER_NAME."
  else
    CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")
    echo -e "\nWhat time would you like your style, $CUSTOMER_NAME? (type it in this format HH:MM please)"
    read SERVICE_TIME
    #querie for save the appointment
    echo "$($PSQL "INSERT INTO appointments(customer_id,time,service_id) VALUES ($CUSTOMER_ID, '$SERVICE_TIME', 4)")"
    echo -e "\nI have put you down for a style at $SERVICE_TIME, $CUSTOMER_NAME."
  fi

}

TRIM_SERVICE()
{
 # find phone number
  echo -e "\n What's your phone number?"
  read CUSTOMER_PHONE
  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
  #check if number is empty
  if [[ -z $CUSTOMER_ID ]]
  then
    #ask for the name instead
    echo -e "\nI don't have a record for that phone number, what's your name?"
    read CUSTOMER_NAME
    #save the customer's name and phone
    echo "$($PSQL "INSERT INTO customers(phone,name) VALUES ('$CUSTOMER_PHONE','$CUSTOMER_NAME') ")"
    
    #call for the customer_id again
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
    
    echo -e "\nWhat time would you like your trim, $CUSTOMER_NAME? (type it in this format HH:MM please)"
    read SERVICE_TIME

    #querie for save the appointment
    echo "$($PSQL "INSERT INTO appointments(customer_id,time,service_id) VALUES ($CUSTOMER_ID, '$SERVICE_TIME', 5)")"
    echo -e "\nI have put you down for a trim at $SERVICE_TIME, $CUSTOMER_NAME."
  else
    CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")
    echo -e "\nWhat time would you like your trim, $CUSTOMER_NAME? (type it in this format HH:MM please)"
    read SERVICE_TIME
    #querie for save the appointment
    echo "$($PSQL "INSERT INTO appointments(customer_id,time,service_id) VALUES ($CUSTOMER_ID, '$SERVICE_TIME', 5)")"
    echo -e "\nI have put you down for a trim at $SERVICE_TIME, $CUSTOMER_NAME."
  fi

}




MAIN_MENU

