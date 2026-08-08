# Diagnóstico de Rede em Bash

Script desenvolvido em Bash para coletar informações da rede e realizar testes básicos de conectividade em sistemas Linux.

## Funcionalidades

- Exibe o endereço IP da máquina
- Identifica o gateway padrão
- Mostra a interface de rede ativa
- Exibe o prefixo CIDR
- Converte alguns prefixos CIDR para máscara de rede
- Mostra os servidores DNS configurados
- Identifica o endereço de broadcast
- Identifica a rede atual
- Mede a latência média até o gateway
- Verifica a perda de pacotes
- Testa a comunicação com o gateway
- Testa o acesso à internet
- Verifica a resolução de DNS
- Verifica se a interface de rede está ativa
- Classifica perda de pacotes em OK, ATENÇÃO ou FALHA
- Classifica a latência em OK, ATENÇÃO ou ALTA

## Tecnologias e comandos utilizados

- Bash
- ip
- ping
- grep
- awk
- cut
- tr
- getent

## Como executar

Dê permissão de execução ao script:

```bash
chmod +x diagnostico-rede.sh
./diagnostico-rede.sh
``

## Exemplo de saida

```text
===CONFIGURAÇÕES===
IP da maquina: 192.0.2.100
Gateway: 192.0.2.1
Interface: wlo1
Prefixo CIDR: /24
Mascara de rede: 255.255.255.0
Broadcast: 192.0.2.255
Rede: 192.0.2.0/24
Latencia media: 2.3 ms
Perda de pacotes: 0%

===TESTES DE CONECTIVIDADE===
Gateway acessivel: OK
Internet acessivel: OK
DNS acessivel: OK
Interface ativa: OK
Perda de pacotes: OK
Latencia: OK
```
## Objetivo

Projeto desenvolvido para praticar conceitos de Linux, Bash, redes e lógica de programação por meio da criação de uma ferramenta simples de diagnóstico de rede.
´´´
