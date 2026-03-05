#!/usr/bin/env bash

TARGETS=(
"223.5.5.5 AliDNS"
"119.29.29.29 DNSPod"
"180.76.76.76 BaiduDNS"
)

echo "======================================"
echo " VPS -> China Line Quality Test"
echo " Small Packet vs Large Packet"
echo "======================================"
echo

install_tools() {

if command -v apt >/dev/null 2>&1; then
apt update -y
apt install -y mtr traceroute
elif command -v yum >/dev/null 2>&1; then
yum install -y mtr traceroute
fi

}

ping_test() {

ip=$1
name=$2

echo
echo "========== $name ($ip) =========="
echo

for size in 56 200 500 1000 1400; do

avg=$(ping -c 10 -s $size $ip | grep avg | awk -F '/' '{print $5}')

printf "Packet %-5s : avg %s ms\n" "$size" "$avg"

done

}

mtr_test() {

ip=$1
name=$2

echo
echo "----- MTR Small Packet -----"
mtr -rw -c 20 $ip

echo
echo "----- MTR Large Packet -----"
mtr -rw -c 20 -s 1400 $ip

}

tcp_trace() {

ip=$1

echo
echo "----- TCP traceroute (443) -----"
traceroute -T -p 443 $ip

}

install_tools

for target in "${TARGETS[@]}"
do

ip=$(echo $target | awk '{print $1}')
name=$(echo $target | awk '{print $2}')

ping_test $ip $name
mtr_test $ip $name
tcp_trace $ip

echo
echo "======================================"
echo

done

echo
echo "Test Completed"#!/usr/bin/env bash

TARGETS=(
"223.5.5.5 AliDNS"
"119.29.29.29 DNSPod"
"180.76.76.76 BaiduDNS"
)

echo "======================================"
echo " VPS -> China Line Quality Test"
echo " Small Packet vs Large Packet"
echo "======================================"
echo

install_tools() {

if command -v apt >/dev/null 2>&1; then
apt update -y
apt install -y mtr traceroute
elif command -v yum >/dev/null 2>&1; then
yum install -y mtr traceroute
fi

}

ping_test() {

ip=$1
name=$2

echo
echo "========== $name ($ip) =========="
echo

for size in 56 200 500 1000 1400; do

avg=$(ping -c 10 -s $size $ip | grep avg | awk -F '/' '{print $5}')

printf "Packet %-5s : avg %s ms\n" "$size" "$avg"

done

}

mtr_test() {

ip=$1
name=$2

echo
echo "----- MTR Small Packet -----"
mtr -rw -c 20 $ip

echo
echo "----- MTR Large Packet -----"
mtr -rw -c 20 -s 1400 $ip

}

tcp_trace() {

ip=$1

echo
echo "----- TCP traceroute (443) -----"
traceroute -T -p 443 $ip

}

install_tools

for target in "${TARGETS[@]}"
do

ip=$(echo $target | awk '{print $1}')
name=$(echo $target | awk '{print $2}')

ping_test $ip $name
mtr_test $ip $name
tcp_trace $ip

echo
echo "======================================"
echo

done

echo
echo "Test Completed"
