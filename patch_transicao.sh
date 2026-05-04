#!/bin/bash

ARQ="script.js"

if [ ! -f "$ARQ" ]; then
  echo "❌ script.js não encontrado"
  exit 1
fi

echo "🔧 Aplicando ajuste profissional de mensagens..."

# Substituir a função showTransition inteira
sed -i '/function showTransition/,/^}/c\
function showTransition(fromLevel) {\
    gameActive = false;\
\
    if (fromLevel === "facil") {\
        transitionEmoji.innerText = "⚠️";\
        transitionTitle.innerText = "Atenção!";\
        transitionMessage.innerText = `${playerName}, você acertou ${levelScore}/5 no nível Fácil. Agora o desafio aumenta no nível MÉDIO.`;\
    } else {\
        transitionEmoji.innerText = "🔥";\
        transitionTitle.innerText = "Última chance!";\
        transitionMessage.innerText = `${playerName}, você fez ${levelScore}/5 no nível Médio. Agora é tudo ou nada no nível DIFÍCIL!`;\
    }\
\
    showScreen("transition");\
}' "$ARQ"

echo "✅ Ajuste aplicado com sucesso!"
