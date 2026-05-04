#!/bin/bash

ARQ="script.js"

echo "🔧 Corrigindo função showTransition..."

# Apaga a função antiga completamente
awk '
/function showTransition/ {flag=1; next}
/^}/ && flag {flag=0; next}
!flag {print}
' "$ARQ" > temp.js

# Adiciona a função nova no final do arquivo
cat >> temp.js << 'JS'

function showTransition(fromLevel) {
    gameActive = false;

    if (fromLevel === "facil") {
        transitionEmoji.innerText = "⚠️";
        transitionTitle.innerText = "Atenção!";
        transitionMessage.innerText = `${playerName}, você acertou ${levelScore}/5 no nível Fácil. Agora o desafio aumenta no nível MÉDIO.`;
    } else {
        transitionEmoji.innerText = "🔥";
        transitionTitle.innerText = "Última chance!";
        transitionMessage.innerText = `${playerName}, você fez ${levelScore}/5 no nível Médio. Agora é tudo ou nada no nível DIFÍCIL!`;
    }

    showScreen("transition");
}
JS

# Substitui o arquivo original
mv temp.js "$ARQ"

echo "✅ Agora sim, atualizado com sucesso!"
