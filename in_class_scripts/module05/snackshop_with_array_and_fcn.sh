#!/bin/bash
#add date and time
#name of company - contact
#add a list of items they purchased

#functions
update_list()
{
	local snackname=$2
	local cost=$1
	local owed=$3
	local quantity=$4
	#update total
	echo
	#add item and price to thier list
	for ((i=1;i<=quantity;i++));
	do
		
		itemslist+=("$snackname - \$$cost")
		total=$((total + cost))
	done
	
	echo "Added: $snackname - \$$cost x $quantity"
	echo "Running subtotal: \$$total"
	
}

#variables and array
total=0
itemslist=()

clear

echo "Welcome to the Snack Shop!"
echo
echo "Enter a 0 when you are done ordering!"
echo
read -p "Enter your name:" customer

while ((total >= 0))
do
	#display the menu
	echo
	echo "---MENU---"
	echo
	awk -F ':' '{print $1 ". " $2 " - $" $3}' menu.txt
	echo "0. Checkout"
	echo

	#prompt user to give their order
	read -p "Choose an item (0 to checkout):" item
	
	if ((item == 0)); then
		break
	fi
	read -p "How many do you want? " quantity
	
	choice=$(awk -F ':' -v id="$item" '$1 == id {print $2}' menu.txt)
	price=$(awk -F ':' -v id="$item" '$1 == id {print $3}' menu.txt)
	
	if [[ -z "$choice" ]];then
		echo "Thanks for trying... Try again"
		echo
	else
		update_list $price $choice $total $quantity
	fi
done

echo
echo "Thank you for shopping, here is your receipt:"
echo
echo "--------------------"
echo "Customer: $customer"
echo
echo "Items purchased:"

for i in "${itemslist[@]}"
do
	echo "$i"
done
echo
echo "Number of items ordered: ${#itemslist[@]}"
echo
echo "Subtotal: \$$total"
tax=$((total * 2))
echo "Tax: \$$tax"
echo "Total: \$$((total + tax))"
echo "--------------------"
