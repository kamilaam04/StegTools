# StegTools

O StegTools é uma ferramenta desenvolvida em Bash para auxiliar na análise de arquivos em desafios de CTF (Capture The Flag), com foco em esteganografia. Reúne ferramentas conhecidas para identificar metadados, detectar dados ocultos e localizar arquivos incorporados em imagens.

## Funcionalidades

| Ferramenta | Função |
|---|---|
| ExifTool | Análise de metadados. |
| Zsteg | Busca de dados ocultos em pixels. |
| Binwalk | Detecção de arquivos incorporados. |
| Steghide | Recuperação de dados ocultados. |
| Análise completa | Executa todas as ferramentas. |

## Instalação e uso

Clone o repositório:

```bash
git clone https://github.com/kamilaam04/StegTools.git
cd StegTools
```

Instale as dependências:

```bash
sudo apt update
sudo apt install libimage-exiftool-perl binwalk steghide ruby-full -y
sudo gem install zsteg
```

Execute a ferramenta:

```bash
chmod +x stegtools.sh
./stegtools.sh
```

## Aviso

Projeto desenvolvido para fins educacionais e estudos de segurança da informação, especialmente em desafios CTF.