#!/bin/bash

echo "⏳ Instalando dependências..."
sudo apt update && sudo apt install -y translate-shell

if ! command -v trans &> /dev/null; then
    echo "❌ Falha na instalação do translate-shell. Saindo..."
    exit 1
fi

echo "✅ translate-shell instalado com sucesso."

echo "⚙️ Criando script manpt..."

cat << 'EOF' > /tmp/manpt
#!/bin/bash

# Verifica se o translate-shell está instalado
if ! command -v trans &> /dev/null; then
    echo "Erro: translate-shell não está instalado. Instale com: sudo apt install translate-shell"
    exit 1
fi

# Verifica se o argumento foi passado
if [ -z "$1" ]; then
    echo "Uso: manpt <comando>"
    exit 1
fi

# Captura o conteúdo do man, removendo formatação
man_output=$(man "$@" 2>/dev/null | col -b)

# Verifica se o man retornou algo
if [ -z "$man_output" ]; then
    echo "Erro: não foi possível encontrar o manual para '$*'"
    exit 1
fi

# Traduz o conteúdo e envia para paginação
echo "$man_output" | trans -b :pt | less
EOF

chmod +x /tmp/manpt
sudo mv /tmp/manpt /usr/local/bin/

echo "✅ Script 'manpt' instalado com sucesso!"
echo "🚀 Agora você pode usar: manpt <comando>"
