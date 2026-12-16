# PANDORA INFINITY

Parasitic Meta-OS

<img src="pandora.png" alt="Pandora Infinity Interface" width="400" />


Hi everybody,

Welcome in the Pandora Infinity project.

You will find more informations here : https://www.redsword.io


## Quick Install

WARNING: NOT READY - NOT FUNCTIONAL - PANDORA NOT PUBLISHED YET

Required:
* A fresh Kali Linux
* 4 Go RAM
* 100 Go storage


Install the first layer:
```bash
wget https://raw.githubusercontent.com/RedSw0rd/PandoraInfinity/main/pandora-infinity-deps.list
apt-get -y install $(cat pandora-infinity-deps.list)
```

Install the second layer:
```bash
wget https://raw.githubusercontent.com/RedSw0rd/PandoraInfinity/main/pandora-insertion.sh
chmod +x pandora-insertion.sh
./pandora-insertion.sh
```

Install the third layer:
Open a terminal, switch into system mode and install the arsenal.
```bash
:sys
:forge assemble
```


Ulysse,
Redsword Admiral

