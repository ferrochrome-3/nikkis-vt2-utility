#!/bin/bash
# Created by Kristine
# Owner of Ferrochrome
# https://discord.gg/624wVgpf9W


ppbutton() {
  echo "we have to open ccd and spam PP button for like five minutes"
  echo "REMEMBER: "
  echo "* when Press PP button now! is outputted PRESS THE POWER BUTTON"
  echo "* when Another press will be required! is outputted **__WAIT__** do NOT press anything"
  echo "======================================================================================="
  echo "on successful completion you will see PP DONE and youll reboot into verified mode"
  echo "re enable developer mode and come back here"
  echo ""
  read -p "have you already went through this process? [Y/n]" process
  case "$process" in
  [yY]) return 0 ;;
  *) sudo gsctool -a -o ;;
  esac
}
suzyqcable() {
  ls /dev/ttyUSB*
  read -p "do you see /dev/ttyUSB0, /dev/ttyUSB1, and /dev/ttyUSB2? [Y/n]" usb
  case "$usb" in
  [yY]) : ;;
  *) echo "i didnt add anything to troubleshoot good luck" && exit 0 ;;
  esac
  echo "wp disable" > /dev/ttyUSB0
  echo "wp disable atboot" > /dev/ttyUSB0
  echo "ccd reset factory" > /dev/ttyUSB0
  read -N1 -sr -p "press any key to reboot"
  reboot
  #yk kristine you dont make a bad read command for press any key to continue prompts 
}
ti50() {
  ppbutton
  suzyqcable
}
# clear the screen
printf "\ec"

# infinite loop
while true; do
echo "Kristine's WP Helper"
echo "This utility will kinda??? automate disabling WP."
printf "\n"
echo "Is your chromebook Ti50 or Cr50."
echo "1. Ti50"
echo "2. Cr50"
echo "3. I don't know/what does this mean."
read -p "Choose an option: " q1
if [ $q1 = 1 ]; then
#mother fucker i have to code ts for you
#:skull:
printf "\n"
ti50
elif [ $q1 = 2 ]; then
printf "\n"
# put a check for boards that dont use battery sense line for wp maybe?????
echo "something something code here your dedede lol you suck"
echo "Your chromebook uses a jumper for WP."
echo "If you havent already, open up your chromebook and use something to bridge the connection. (Tin foil, a paper clip, or solder if you're feeling fancy.)"
echo "This script will now run a wp loop that i DEFINITELY didnt steal from sh1mmer to make things easier for you." #MOTHER FUCKER IT CANNOT BE THAT HARD
# TO SKID IT FROM SH1MMER

read -N1 -sr -p "Press any key to run the wp loop..."
# credits to the mercuryworkshop team for this wp loop! https://github.com/MercuryWorkshop/sh1mmer
set -e

COLOR_RESET="\033[0m"
COLOR_RED_B="\033[1;31m"
COLOR_GREEN_B="\033[1;32m"

wp_disable() {
	while :; do
		if flashrom --wp-disable; then
			echo -e "${COLOR_GREEN_B}Success. Note that some devices may need to reboot before the chip is fully writable.${COLOR_RESET}"
			return 0
		fi
		echo -e "${COLOR_RED_B}Press CTRL+C to cancel.${COLOR_RESET}"
		sleep 1
	done
}
# ill leave kristines skiddy self alone since ig skidding from sh1mmer wouldve worked
# yk igbigyklig (i guess bro i guess you know like i guess)
trap 'exit 1' INT
wp_disable
echo "Your chromebook uses the battery's sense line to control wp status."
echo "This means you will have to disconnect the battery and boot from external power (a charger)."
echo "If you havent disconnected the battery, please turn off your chromebook (wait for the light on the side to turn off) and remove the battery."
read -N1 -sr -p "If you have already done so, press any key to continue..."
echo "Disabling software write protection!"
flashrom --wp-disable
echo "Finished!"
exit
elif [ $q1 = 3 ]; then
printf "\n"
#echo "While i technically could make a list of every single cr50 board and do some grep bullshit to see if you have a cr50 board, im not gonna do that!"
#echo "Look it up! :3"
#thats the worst way ive seen someone detect cr50 or ti50
#sudo gsctool -a -I | grep AllowUnverifiedRo this command is all you need mf read the mrchromebox.tech docs
  wp=$(sudo gsctool -a -I | grep AllowUnverifiedRo)
  if [[ "$wp" == "" ]]; then
    echo "you have cr50!"
  else
    echo "you have ti50!"
  fi
fi
done
