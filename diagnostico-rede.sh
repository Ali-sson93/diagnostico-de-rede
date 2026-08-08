#!/bin/bash
echo "========================="
echo "  DIAGNOSTICO DE REDE"
echo "========================="
# Coleta de informações da rede
IP=$(hostname -I | awk '{print $1}')
GATEWAY=$(ip route | grep default | awk '{print $3; exit}')
PING_GATEWAY=$(ping -c 4 "$GATEWAY")
INTERFACE=$( ip route | grep default | awk '{print $5}')
PREFIXO=$( ip addr show "$INTERFACE" | grep "inet " | awk '{print $2}'| cut -d'/' -f2 )
DNS=$( grep nameserver /etc/resolv.conf | awk '{print $2}')
BROADCAST=$(ip addr show "$INTERFACE" | grep "inet " | awk '{print $4}')
REDE=$(ip route | grep "$INTERFACE" | grep -v default | awk '{print $1}')
LATENCIA=$(echo  -c 4 "$PING_GATEWAY" | tail -1 | awk -F'/' '{print $5}')
PACOTE_LOSS=$(echo  -c 4 "$PING_GATEWAY" | grep "packet loss" | awk  '{print $6}')
PERDA_NUM=$(echo "$PACOTE_LOSS" | tr -d '%')
# Conversão do prefixo CIDR em máscara
case "$PREFIXO" in
8)
	MASCARA="255.0.0.0"
;;

16)

	MASCARA=="255.255.0.0"
;;

24)
        MASCARA="255.255.255.0"
;;

*)
	MASCARA="Prefixo /$PREFIXO não tratado"
;;

esac
# Exibição das configurações
echo
echo "===CONFIGURAÇÕes==="
echo "Ip da maquina: $IP"
echo  "Gateway: $GATEWAY"
echo "Interface: $INTERFACE"
echo "Prefixo CIDR: /$PREFIXO"
echo "Mascara de rede: $MASCARA"
echo "DNS configurado:"
echo "$DNS"
echo "Broadcast: $BROADCAST"
echo "Rede: $REDE"
echo "Latencia media: ${LATENCIA} ms"
echo "Perda de pacotes: $PACOTE_LOSS"
echo
echo " ===TESTES DE CONECTIVIDADE==="
# Testes de conectividade 
if  ping -c 1 "$GATEWAY" > /dev/null
then
echo "Gateway acessivel: OK"

else 
echo "Gateway acessivel: FALHA"
fi

 if ping -c 1 8.8.8.8 > /dev/null
then
echo "Internet acessivel: OK"
 else
echo "Internet acessivel: FALHA"

fi


if getent hosts google.com > /dev/null
then
echo "DNS acessivel: OK"

else 
echo "DNS acessivel: FALHA"

fi

ESTADO=$(cat /sys/class/net/"$INTERFACE"/operstate)
if [ "$ESTADO" = "up" ] 
then
    echo "Interface ativa: OK"

else 
    echo " Interface ativa: FALHA"

fi

if [ "$PERDA_NUM" -eq 0 ]
then
echo "Perda de pacotes: OK"
elif [ "$PERDA_NUM" -le 10 ]
then

echo "Perda de pacotes: ATENÇÃO ($PACOTE_LOSS)"

else
 echo "Perda de pacotes: FALHA ($PACOTE_LOSS)"
fi

if awk "BEGIN {exit !($LATENCIA <= 20)}"
then
echo "Latencia: OK"
elif  awk "BEGIN {exit !($LATENCIA <= 80)}"
then
echo "Latencia: ATENÇÃO (${LATENCIA}ms)"
else 
echo "Latencia: ALTA (${LATENCIA}ms)"
fi
