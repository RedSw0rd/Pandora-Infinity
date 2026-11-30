#!/usr/bin/env bash
#
#
# PANDORA INFINITY
# EVOLUTION PROCESS SCRIPT - Stage 4
#
#
# PANDORA VERSION   : 0.0.1.0
# SCRIPT VERSION    : 0.0.1.0
#
#
# ================================================================
#
#
# Strict Execution Mode:
# -e: Exit immediately if a command exits with a non-zero status.
# -u: Treat unset variables as an error.
# -o pipefail: Return the exit status of the rightmost command in a pipeline
#              that failed (crucial for catching sub-script failures).
#

set -euo pipefail

##################################################################
# GLOBAL CONFIG
##################################################################

PANDORA_ARCHIVE_URL="http://192.168.1.69/RedSword_dev/pandorainfinity/versions/pandora-latest.tar.gz"
PANDORA_CHECKSUM_URL="http://192.168.1.69/RedSword_dev/pandorainfinity/versions/pandora-latest.sum"
PANDORA_SIGNATURE_URL="http://192.168.1.69/RedSword_dev/pandorainfinity/versions/pandora-latest.sig"
PANDORA_PUBLIC_KEY_URL="https://raw.githubusercontent.com/RedSw0rd/PandoraInfinity/refs/heads/main/pandora-infinity.pub"

#
CHARS='abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*()_+-=[]{}|;:,.<>/?'
RANDOM_PART=$(head /dev/urandom | tr -dc "$CHARS" | head -c 16)
export PASSWORD="pandora_${RANDOM_PART}"
export ARGON2ID_HASH=$(php -r "echo password_hash('$PASSWORD', PASSWORD_ARGON2ID);")

#
LOGFILE="/root/Pandora-Infinity-stage4.log"
scriptVersion="0.0.1.0"

#
bgpurple="\033[48;5;93m";
bgcyan="\033[48;5;51m";
bgdark="\033[48;5;233m";
grad1="\033[38;5;213m";
grad2="\033[38;5;207m";
grad3="\033[38;5;147m";
grad4="\033[38;5;051m";
grad5="\033[38;5;045m";
grad6="\033[38;5;123m";

reset="\033[0m";
red='\033[0;31m'
purple='\033[0;35m'
lpurple='\033[1;35m'
cyan='\033[0;36m'
lightcyan='\033[1;36m'
white='\033[1;37m'
green='\033[0;92m'
fgcyan="\033[38;5;51m";
fgpurple1="\033[38;5;92m";
fgpurple2="\033[38;5;13m";
fgred="\033[38;5;9m";
fggray="\033[38;5;240m";
fglightgray="\033[38;5;245m";

textColor="$fglightgray";
borderColor="$fgcyan";
insideBorderColor="$lpurple"
plus="$borderColor│$insideBorderColor""+""$borderColor│$textColor"
minus="$borderColor│$insideBorderColor""-""$borderColor│$textColor"
sup="$borderColor│$insideBorderColor"">""$borderColor│$textColor"
warn="$borderColor│$insideBorderColor""!""$borderColor│$textColor"
err="$borderColor│$insideBorderColor""E""$borderColor│$textColor"

STATUS_OK="\r\t\t\t\t\t\t\t\t\t\t\t\t     $white[$green OK $white]$textColor"
STATUS_KO="\r\t\t\t\t\t\t\t\t\t\t\t\t     $white[$red K0 $white]$textColor"


##################################################################
# BANNER
##################################################################

echo -ne "$fgcyan""___________________________________________________________________________________________________________\n"
echo -ne "$bgpurple                                                                                                           $reset\n"
echo -ne "$bgpurple$fgcyan                                 W E L C O M E   N E W   C O M M A N D E R                                 $reset\n"
echo -ne "$bgpurple                                                                                                           $reset\n"
echo ""
echo ""
echo -e "$grad1  ______ _______ _______ ______  _______ ______  _______    _ _______ _______ _ _______ _ _______ _     _"
echo -e "$grad2 (_____ (_______|_______|______)(_______|_____ \(_______)  | (_______|_______) (_______) (_______) |   | |"
echo -e "$grad3  _____) )______ _     _ _     _ _     _ _____) )_______   | |_     _ _____  | |_     _| |   _   | |___| |"
echo -e "$grad4 |  ____/  ___  | |   | | |   | | |   | |  __  /|  ___  |  | | |   | |  ___) | | |   | | |  | |  |_____  |"
echo -e "$grad5 | |    | |   | | |   | | |__/ /| |___| | |  \ \| |   | |  | | |   | | |     | | |   | | |  | |   _____| |"
echo -e "$grad6 |_|    |_|   |_|_|   |_|_____/  \_____/|_|   \_|_|   |_|  |_|_|   |_|_|     |_|_|   |_|_|  |_|  (_______|"
echo ""
echo -ne "$fggray""                ____________________________________________________________________________\n"
echo ""
#echo -e "                   $fggray[$cyan \033[4mP\033[24m""$fggray""roactive $cyan \033[4mH\033[24m""$fggray""acking $cyan \033[4mA\033[24m""$fggray""nd $cyan \033[4mN\033[24m""$fggray""etwork $cyan \033[4mT\033[24m""$fggray""actical $cyan \033[4mO\033[24m""$fggray""perations $cyan \033[4mM\033[24m""$fggray""anagement ]"
echo -e "                                   $fggray[$cyan P A R A S I T I C   M E T A - O S $fggray]"
echo ""
echo ""
echo ""
echo -e "$fggray                                       $fgred Red \033[1;37mSWORD$fglightgray │ Security - 2026 $fggray"
echo ""
echo ""
echo -ne "$fgpurple2""___________________________________________________________________________________________________________\n"
echo -ne "$bgcyan                                                                                                           $reset\n"
echo -ne "$bgcyan$fgpurple1                        \033[5m P A R A S I T I C   I N S E R T I O N   S E Q U E N C E\033[25m                           $reset\n"
echo -ne "$bgcyan                                                                                                           $reset\n"
echo -ne "$bgdark                                                                                                           $reset\n"
echo -ne "$bgdark                                                                                                           $reset\n"
echo -ne "$bgdark$fgred                                            *** DISCLAIMER ***                                             $reset\n"
echo -ne "$bgdark                                                                                                           $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │ This software is provided for educational and testing purposes only and cannot be used for law         $reset\n"
echo -ne "$bgdark$fgcyan│ │ violation or personal gain. Its use must comply with the laws and regulations in force in your country $reset\n"
echo -ne "$bgdark$fgcyan│ │ or region. The author and contributors of this project disclaim any liability for abusive or unlawful  $reset\n"
echo -ne "$bgdark$fgcyan│ │ use thereof.                                                                                           $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │ This software is provided \"as is\", without any warranty, express or implied, including but not         $reset\n"
echo -ne "$bgdark$fgcyan│ │ limited to the warranties of merchantability or fitness for a particular purpose. In no event shall    $reset\n"
echo -ne "$bgdark$fgcyan│ │ the authors or copyright holders be liable for any damages arising directly or indirectly from the     $reset\n"
echo -ne "$bgdark$fgcyan│ │ use of this software or its inability to be used.                                                      $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │ The use of this tool is at your own risk. Make sure you have the necessary permissions before using    $reset\n"
echo -ne "$bgdark$fgcyan│ │ it on systems that do not belong to you or for which you have not obtained explicit permission.        $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │ By using this tool, you acknowledge that you have read and agreed to the terms of this disclaimer.     $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark                                                                                                           $reset\n"
echo -ne "$bgdark$fggray""___________________________________________________________________________________________________________$reset\n"
echo -e "$textColor"
echo -ne "$plus Are you agree ? Enter 'YES' to accept :$fgcyan "
read -p ""
if [[ ! $REPLY == "YES" ]]
then
        echo -e "$warn Parasitic insertion sequence interrupted - Exiting"
        exit 1
fi

echo -e "$plus Engine version : $scriptVersion"
echo -ne "$plus Parasitic insertion sequence initiated at "
echo $(date +"%d/%m/%y %H:%M:%S")

echo "$(date +"%d/%m/%y %H:%M:%S") PANDORA INFINITY - PARASITIC INSERTION STARTED" > $LOGFILE


#
#
#
#
#
echo -ne "\n$sup Assessing host viability for parasitic integration"

# ROOT CHECK
echo -ne "\n$plus Checking if we are root "
R=$(id -u)
if [[ $R -eq 0 ]]
then
        echo -e "$STATUS_OK"
else
        echo -e "$STATUS_KO"
        echo "$err Insertion require root privilege. Please run this script as root."
        exit 1
fi

# OS CHECK
echo -ne "$plus Checking if we are on Kali "
OS=$(cat /etc/os-release | grep "^ID" | grep -v LIKE | cut -d'=' -f2)
if [[ "$OS" == "kali" ]]
then
        echo -e "$STATUS_OK"
else
        echo -e "$STATUS_KO"
        echo -e "$warn Pandora Infinity is based on Kali Linux. Please use Kali to install Pandora Infinity"
        exit 1
fi

# PREVIOUS INSTALLATION CHECK
echo -ne "$plus Checking for previous insertion "
if [[ -e /var/www/pandora ]]
then
        echo -e "$STATUS_KO"
        echo -e "$err Previous insertion found. Please run INVERSION script before."
        exit 1
else
        echo -e "$STATUS_OK"
fi

###################################################################
#
###################################################################

raspiPlatform=0
echo -e "$sup Detecting plateform "
if [[ -e /sys/firmware/devicetree/base/model ]]
then
        echo -e "$plus Raspberry Pi detected "
        platform=$(cat /sys/firmware/devicetree/base/model)
        echo -e "$plus $platform "

        raspiPlatform=1

elif [[ -e /sys/class/dmi/id/product_name ]]
then
        virt=$(dmidecode --string system-manufacturer)
        if [ "$virt" == "QEMU" ]
        then
                echo -e "$sup Virtual machine powered by $virt "
        fi

        platform=$(cat /sys/class/dmi/id/product_name)
        echo -e "$sup $platform "
else
        echo -e "$warn Plateform undetermined "
fi

###################################################################
#
###################################################################

# DOWNLOAD ARCHIVE
rm -f pandora-latest.tar.gz > /dev/null 2>&1
echo "$(date +"%d/%m/%y %H:%M:%S") DOWNLOADING ARCHIVE FILE" >> $LOGFILE
echo -ne "$plus Downloading Pandora Infinity Archive "
wget $PANDORA_ARCHIVE_URL > /dev/null 2>&1
if [[ -e "pandora-latest.tar.gz" ]]
then
        echo -e "$STATUS_OK"
else
        echo -e "$STATUS_KO"
        echo -e "$err FATAL ERROR: Archive download failed. Check your connectivity and if the url is reacheable"
        exit 1
fi

echo -ne "$plus Downloading signature "
rm -f pandora-latest.sig > /dev/null 2>&1
wget $PANDORA_SIGNATURE_URL > /dev/null 2>&1
if [[ -e "pandora-latest.sig" ]]
then
        echo -e "$STATUS_OK"
        #SUM2=$(cat pandora-latest.sum)
        #echo ">>> $SUM2 "
else
        echo -e "$STATUS_KO"
        echo -e "$err FATAL ERROR: Signature file download failed. Check your connectivity and if the url is reacheable"
        exit 1
fi

echo -ne "$plus Downloading public key "
rm -f pandora-infinity.pub > /dev/null 2>&1
wget $PANDORA_PUBLIC_KEY_URL > /dev/null 2>&1
if [[ -e "pandora-infinity.pub" ]]
then
        echo -e "$STATUS_OK"
else
        echo -e "$STATUS_KO"
        echo -e "$err FATAL ERROR: Public key download failed. Check your connectivity and if the url is reacheable"
        exit 1
fi

echo -ne "$plus Checking installation package signature"
if openssl dgst -sha256 -verify pandora-infinity.pub -signature pandora-latest.sig pandora-latest.tar.gz >> $LOGFILE 2>&1
then
        echo -e "$STATUS_OK"
else
        echo -e "$STATUS_KO"
        echo -e "$err FATAL ERROR: Signature verification failed - Aborted"
        exit 1
fi


#
echo -ne "$borderColor│ │$textColor"
echo -ne "\n$plus$fgcyan Starting parasitic insertion sequence"
echo -ne "\n$borderColor│ │$textColor\n"

# DECOMPRESS ARCHIVES
echo "$(date +"%d/%m/%y %H:%M:%S") DECOMPRESSING ARCHIVE" >> $LOGFILE
echo -ne "$plus Decompressing archive in /tmp directory "
tar -xzf pandora-latest.tar.gz -C /tmp/
echo -e "$STATUS_OK"

echo -ne "$plus Check if /tmp/www exists "
if [[ -e "/tmp/www" ]]
then
        echo -e "$STATUS_OK"
else
        echo -e "$STATUS_KO"
        echo -e "$err FATAL ERROR: Decompression failed."
        exit 1
fi

echo -ne "$plus Check if /tmp/lib exists "
if [[ -e "/tmp/lib" ]]
then
        echo -e "$STATUS_OK"
else
        echo -e "$STATUS_KO"
        echo -e "$err FATAL ERROR: Decompression failed."
        exit 1
fi

# INSTALL APP STRUCTURE
echo -ne "$plus Moving www dir to /var/www/pandora "
mv /tmp/www/pandora /var/www/pandora
if [[ -e "/var/www/pandora" ]]
then
        echo -e "$STATUS_OK"
else
        echo -e "$STATUS_KO"
        echo -e "$err FATAL ERROR: Directory move failed."
        exit 1
fi

echo -ne "$plus Moving lib dir to /var/lib/pandora "
mv /tmp/lib/pandora /var/lib/pandora
if [[ -e "/var/lib/pandora" ]]
then
        echo -e "$STATUS_OK"
else
        echo -e "$STATUS_KO"
        echo -e "$err FATAL ERROR: Directory move failed. What's happenned ?"
        exit 1
fi

##################################################################
# SETUP
##################################################################

#
echo -ne "$borderColor│ │$textColor"
echo -ne "\n$plus$fgcyan Starting parasitic insertion sequence"
echo -ne "\n$borderColor│ │$textColor\n"

echo -ne "$plus Veryfing Orchestator "
if [[ -e "/var/lib/pandora/setup/phases/00_INDEX.sh" ]]
then
        echo -e "$STATUS_OK"
else
        echo -e "$STATUS_KO"
        echo -e "$err Orchestator not found (/var/lib/pandora/setup/phases/00_INDEX.sh)"
        exit 1
fi

bash /var/lib/pandora/setup/phases/00_INDEX.sh

echo -e "$borderColor│ │$textColor"
echo -ne "$plus Updating the password hash "
sqlite3 /var/lib/pandora/db/system/account.db "UPDATE PANDORA_ACCOUNT SET PASSWORDHASH = '$ARGON2ID_HASH' WHERE ID = 1;"
echo -e "$STATUS_OK"


##################################################################
# CLEANING
##################################################################

echo -ne "$plus Cleaning "
rm /root/pandora-latest.tar.gz
rm /root/pandora-latest.sig
rm /root/pandora-infinity.pub
rm -rf /tmp/www
rm -rf /tmp/lib
if [[ ! -e "/tmp/pandora" ]]
then
        echo -e "$STATUS_OK"
else
        echo -e "$STATUS_KO"
fi


##################################################################
# END
##################################################################

echo -ne "$fgpurple2""___________________________________________________________________________________________________________\n"
echo -ne "$bgcyan                                                                                                           $reset\n"
echo -ne "$bgcyan$fgpurple1                                 \033[5m S E Q U E N C E   C O M P L E T E D \033[25m                                     $reset\n"
echo -ne "$bgcyan                                                                                                           $reset\n"

echo -ne "$bgdark                                                                                                           $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │ CONGRATULATIONS !                                                                                      $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │ You have successfully installed PANDORA INFINTY.                                                      $reset\n"
echo -ne "$bgdark$fgcyan│ │ Read the online documentation on https://redsword.io for the post-installation actions.                $reset\n"
echo -ne "$bgdark$fgcyan│ │ Your are near the final steps.                                                                         $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │ Informations :                                                                                         $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │ URL      : https://<IP>:31415                                                                          $reset\n"
echo -ne "$bgdark$fgcyan│ │ Login    :$fgred Commander                                                                                   $reset\n"
echo -ne "$bgdark$fgcyan│ │ Password :$fgred $PASSWORD                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │$fgred REBOOT IS REQUIRED                                                                                     $reset\n"
echo -ne "$bgdark$fgcyan│ │ Please enter the reboot command to restart the system.                                                 $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fgcyan│ │                                                                                                        $reset\n"
echo -ne "$bgdark$fggray""___________________________________________________________________________________________________________$reset\n"

echo "$(date +"%d/%m/%y %H:%M:%S") PANDORA INFINITY - EVOLUTION PROCESS TERMINATED" >> $LOGFILE
exit 0
