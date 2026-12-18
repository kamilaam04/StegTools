#!/bin/bash

# Cores
VERDE='\033[0;32m'
CIANO='\033[0;36m'
VERMELHO='\033[0;31m'
AMARELO='\033[0;33m'
BRANCO='\033[1;37m'
CINZA='\033[0;90m'
RESET='\033[0m'

banner() {
    clear
    echo -e "${VERDE}"
    cat << 'EOF'
███████╗████████╗███████╗ ██████╗████████╗ ██████╗  ██████╗ ██╗     ███████╗
██╔════╝╚══██╔══╝██╔════╝██╔════╝╚══██╔══╝██╔═══██╗██╔═══██╗██║     ██╔════╝
███████╗   ██║   █████╗  ██║  ███╗  ██║   ██║   ██║██║   ██║██║     ███████╗
╚════██║   ██║   ██╔══╝  ██║   ██║  ██║   ██║   ██║██║   ██║██║     ╚════██║
███████║   ██║   ███████╗╚██████╔╝  ██║   ╚██████╔╝╚██████╔╝███████╗███████║
╚══════╝   ╚═╝   ╚══════╝ ╚═════╝   ╚═╝    ╚═════╝  ╚═════╝ ╚══════╝╚══════╝
EOF
    echo -e "${RESET}"
    echo -e "${CINZA}Ferramenta de Esteganografia para CTFs${RESET}"
    echo
}

selecionar_arquivo() {
    echo -e "${CIANO}Digite o caminho do arquivo:${RESET}"
    read -r arquivo

    # Remove aspas externas, caso existam
    arquivo="${arquivo%\"}"
    arquivo="${arquivo#\"}"
    arquivo="${arquivo%\'}"
    arquivo="${arquivo#\'}"

    if [[ ! -f "$arquivo" ]]; then
        echo -e "${VERMELHO}[!] Arquivo não encontrado.${RESET}"
        return 1
    fi

    arquivo=$(realpath "$arquivo")
    return 0
}

analisar_exif() {
    echo -e "\n${AMARELO}[*] Analisando metadados...${RESET}"
    exiftool "$arquivo"
}

analisar_zsteg() {
    echo -e "\n${AMARELO}[*] Procurando dados ocultos nos pixels...${RESET}"
    zsteg -a "$arquivo"
}

analisar_binwalk() {
    echo -e "\n${AMARELO}[*] Identificando arquivos incorporados...${RESET}"
    binwalk "$arquivo"

    echo
    read -r -p "Deseja tentar extrair os arquivos encontrados? (s/n): " resposta

    if [[ "$resposta" =~ ^[Ss]$ ]]; then
        binwalk -e "$arquivo"
    fi
}

analisar_steghide() {
    echo -e "\n${AMARELO}[*] Tentando extrair dados com Steghide...${RESET}"
    steghide extract -sf "$arquivo"
}

analise_completa() {
    echo -e "\n${VERDE}========== ANÁLISE COMPLETA ==========${RESET}"

    analisar_exif

    analisar_zsteg

    analisar_binwalk

    analisar_steghide

    echo -e "\n${VERDE}[+] Análise concluída!${RESET}"
}

menu() {
    while true; do
        banner

        echo -e "${BRANCO}Selecione uma opção:${RESET}\n"

        echo -e "${CIANO}1) ExifTool${RESET} - Análise de metadados."
        echo -e "${CIANO}2) Zsteg${RESET}     - Busca de dados ocultos em pixels."
        echo -e "${CIANO}3) Binwalk${RESET}   - Detecta arquivos incorporados na imagem."
        echo -e "${CIANO}4) Steghide${RESET}  - Recupera dados ocultados por esteganografia."
        echo -e "${CIANO}5) Completa${RESET}  - Executa todas as ferramentas."
        echo -e "${VERMELHO}0) Sair${RESET}"

        echo
        read -r -p "Opção: " opcao

        case "$opcao" in
            1)
                selecionar_arquivo && analisar_exif
                ;;
            2)
                selecionar_arquivo && analisar_zsteg
                ;;
            3)
                selecionar_arquivo && analisar_binwalk
                ;;
            4)
                selecionar_arquivo && analisar_steghide
                ;;
            5)
                selecionar_arquivo && analise_completa
                ;;
            0)
                echo -e "${VERDE}[+] Encerrando StegTools...${RESET}"
                exit 0
                ;;
            *)
                echo -e "${VERMELHO}[!] Opção inválida.${RESET}"
                ;;
        esac

        echo
        read -r -p "Pressione ENTER para voltar ao menu..."
    done
}

menu
