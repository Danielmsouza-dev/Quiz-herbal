#!/bin/bash

ARQ="script.js"

echo "🔧 Ajustando texto do botão de transição..."

# Insere a linha dentro da função showTransition
sed -i '/showScreen("transition")/i\
    document.getElementById("btn-next-level").innerText = "Tentar próximo desafio →";
' "$ARQ"

echo "✅ Botão atualizado com sucesso!"
