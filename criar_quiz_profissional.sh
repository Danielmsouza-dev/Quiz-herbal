#!/bin/bash

DOWNLOAD_DIR="$HOME/Downloads"
PROJETO_DIR="$DOWNLOAD_DIR/Projeto-IFA"

mkdir -p "$PROJETO_DIR"
cd "$PROJETO_DIR" || { echo "Erro ao acessar $PROJETO_DIR"; exit 1; }

# ==================== index.html ====================
cat > index.html << 'HTML'
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Quiz Herbal - Plantas Medicinais</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
    <script defer src="script.js"></script>
</head>
<body>
    <div class="bg-gradient"></div>
    <div class="container">
        <div id="screen-initial" class="screen active">
            <div class="hero-card">
                <div class="floating-leaves"></div>
                <h1>🌿 Quiz Herbal</h1>
                <p>Teste seus conhecimentos sobre plantas medicinais<br>e suba de nível!</p>
                <button id="btn-start" class="btn-primary glow">🌱 Iniciar Jornada</button>
            </div>
        </div>

        <div id="screen-name" class="screen">
            <div class="card animate-in">
                <h2>🍃 Como devo te chamar?</h2>
                <input type="text" id="player-name" placeholder="Seu nome" maxlength="30" autocomplete="off">
                <button id="btn-continue" class="btn-primary">Continuar →</button>
            </div>
        </div>

        <div id="screen-quiz" class="screen">
            <div class="quiz-panel">
                <div class="stats-bar">
                    <div class="level-badge" id="level-badge">FÁCIL</div>
                    <div class="score-chip">🎯 <span id="level-score">0</span> / <span id="level-total">5</span></div>
                    <div class="progress-chip">
                        <div class="progress-bar-bg"><div id="progress-fill" class="progress-fill"></div></div>
                        <span id="question-counter">1/5</span>
                    </div>
                </div>
                <div class="question-card">
                    <h2 id="question-text">Carregando...</h2>
                    <div id="options-container" class="options-grid"></div>
                </div>
                <div class="quiz-footer" id="greeting-message"></div>
            </div>
        </div>

        <div id="screen-transition" class="screen">
            <div class="card transition-card">
                <div class="emoji-big" id="transition-emoji">🌱</div>
                <h2 id="transition-title">Continue assim!</h2>
                <p id="transition-message"></p>
                <button id="btn-next-level" class="btn-primary pulse">Próximo Nível →</button>
            </div>
        </div>

        <div id="screen-success" class="screen">
            <div class="card success-card">
                <div class="confetti">🏆🌿🏆</div>
                <h1>Parabéns, <span id="success-name"></span>!</h1>
                <p>Você dominou todos os desafios e provou seu conhecimento em plantas medicinais.</p>
                <button id="btn-play-again" class="btn-primary">🌿 Jogar Novamente</button>
            </div>
        </div>

        <div id="screen-failure" class="screen">
            <div class="card failure-card">
                <div class="emoji-big">😔🍂</div>
                <h2>Que pena, <span id="failure-name"></span>.</h2>
                <p id="failure-message"></p>
                <button id="btn-retry" class="btn-primary warning">🔄 Refazer Tentativa</button>
                <div class="attempts-badge">⭐ Tentativas restantes: <span id="attempts-left">3</span></div>
            </div>
        </div>
    </div>
</body>
</html>
HTML

# ==================== style.css ====================
cat > style.css << 'CSS'
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Plus Jakarta Sans', sans-serif;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 1.5rem;
    position: relative;
    overflow-x: hidden;
}

.bg-gradient {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: linear-gradient(145deg, #d4e9d6 0%, #a8d5a2 50%, #7bc47f 100%);
    z-index: -2;
}

.bg-gradient::before {
    content: "";
    position: absolute;
    width: 100%;
    height: 100%;
    background-image: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 200 200" opacity="0.1"><path fill="%232e7d32" d="M50,50 Q80,20 110,50 T170,50 Q180,80 150,110 T150,170 Q120,190 90,170 T30,170 Q10,140 30,110 T50,50Z"/><circle cx="140" cy="40" r="15"/><circle cx="40" cy="140" r="20"/></svg>');
    background-repeat: repeat;
    background-size: 80px;
    z-index: -1;
}

.container {
    max-width: 750px;
    width: 100%;
    margin: 0 auto;
    z-index: 2;
}

.screen {
    display: none;
    opacity: 0;
    transition: opacity 0.4s cubic-bezier(0.2, 0.9, 0.4, 1.1);
}

.screen.active {
    display: block;
    animation: fadeSlideUp 0.5s forwards;
}

@keyframes fadeSlideUp {
    from { opacity: 0; transform: translateY(25px); }
    to { opacity: 1; transform: translateY(0); }
}

.card, .hero-card, .quiz-panel {
    background: rgba(255, 255, 255, 0.96);
    backdrop-filter: blur(8px);
    border-radius: 2.5rem;
    padding: 2.2rem;
    box-shadow: 0 25px 45px -12px rgba(0, 0, 0, 0.25);
    border: 1px solid rgba(255, 255, 255, 0.6);
    transition: transform 0.2s;
}

.hero-card {
    text-align: center;
    background: rgba(255, 255, 255, 0.92);
}

h1 {
    font-size: 2.6rem;
    font-weight: 800;
    background: linear-gradient(135deg, #1b5e20, #4caf50);
    -webkit-background-clip: text;
    background-clip: text;
    color: transparent;
    margin-bottom: 0.5rem;
}

p {
    color: #2e5c2e;
    font-weight: 500;
    margin-bottom: 1.8rem;
}

.btn-primary {
    background: linear-gradient(145deg, #2e7d32, #1b5e20);
    border: none;
    padding: 0.9rem 2rem;
    font-size: 1.1rem;
    font-weight: 700;
    border-radius: 60px;
    color: white;
    cursor: pointer;
    transition: all 0.25s;
    box-shadow: 0 6px 14px rgba(27, 94, 32, 0.35);
    font-family: inherit;
}

.btn-primary:hover {
    transform: translateY(-3px);
    box-shadow: 0 12px 22px rgba(27, 94, 32, 0.5);
    background: linear-gradient(145deg, #3c8c40, #2e7d32);
}

.btn-primary:active {
    transform: translateY(1px);
}

.glow {
    animation: softGlow 2s infinite;
}

@keyframes softGlow {
    0% { box-shadow: 0 0 0 0 rgba(46, 125, 50, 0.4); }
    70% { box-shadow: 0 0 0 12px rgba(46, 125, 50, 0); }
    100% { box-shadow: 0 0 0 0 rgba(46, 125, 50, 0); }
}

input {
    width: 100%;
    padding: 1rem 1.2rem;
    font-size: 1rem;
    border: 2px solid #c8e6c9;
    border-radius: 60px;
    margin: 1.2rem 0;
    font-family: inherit;
    transition: 0.2s;
    background: white;
}

input:focus {
    outline: none;
    border-color: #2e7d32;
    box-shadow: 0 0 0 3px rgba(46, 125, 50, 0.2);
}

.stats-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: white;
    padding: 0.7rem 1.3rem;
    border-radius: 60px;
    margin-bottom: 2rem;
    flex-wrap: wrap;
    gap: 0.8rem;
    box-shadow: 0 4px 10px rgba(0,0,0,0.05);
}

.level-badge {
    background: #2e7d32;
    color: white;
    padding: 0.4rem 1.2rem;
    border-radius: 40px;
    font-weight: 700;
    font-size: 0.85rem;
    letter-spacing: 1px;
}

.score-chip {
    background: #e8f5e9;
    padding: 0.4rem 1.2rem;
    border-radius: 40px;
    font-weight: 700;
    color: #1b5e20;
}

.progress-chip {
    display: flex;
    align-items: center;
    gap: 0.8rem;
    background: #f1f8e9;
    padding: 0.2rem 1rem 0.2rem 0.8rem;
    border-radius: 40px;
}

.progress-bar-bg {
    width: 120px;
    height: 6px;
    background: #c8e6c9;
    border-radius: 10px;
    overflow: hidden;
}

.progress-fill {
    width: 0%;
    height: 100%;
    background: #2e7d32;
    border-radius: 10px;
    transition: width 0.3s ease;
}

.question-card {
    background: transparent;
    padding: 0;
}

.question-card h2 {
    font-size: 1.7rem;
    color: #1a3a1a;
    margin-bottom: 2rem;
    font-weight: 700;
    line-height: 1.3;
}

.options-grid {
    display: flex;
    flex-direction: column;
    gap: 1rem;
}

.option-btn {
    background: #ffffffdd;
    backdrop-filter: blur(4px);
    border: 1.5px solid #cfe9d0;
    padding: 1rem 1.2rem;
    border-radius: 60px;
    font-size: 1rem;
    font-weight: 600;
    text-align: left;
    cursor: pointer;
    transition: all 0.2s;
    font-family: inherit;
    color: #1f3a1f;
}

.option-btn:hover:not(:disabled) {
    background: #e8f5e9;
    border-color: #6fbf6b;
    transform: translateX(5px);
}

.option-btn.correct {
    background: #b9f6ca;
    border-color: #2e7d32;
    color: #1b5e20;
}

.option-btn.incorrect {
    background: #ffcdd2;
    border-color: #c62828;
    color: #b71c1c;
    text-decoration: line-through;
}

.option-btn:disabled {
    cursor: default;
    opacity: 0.9;
}

.quiz-footer {
    margin-top: 1.8rem;
    text-align: center;
    font-style: italic;
    color: #3a673a;
    font-weight: 500;
}

.transition-card, .success-card, .failure-card {
    text-align: center;
}

.emoji-big {
    font-size: 4rem;
    margin-bottom: 0.5rem;
}

.confetti {
    font-size: 3rem;
    margin-bottom: 0.5rem;
}

.success-card h1 {
    font-size: 2rem;
    margin-bottom: 0.5rem;
}

.attempts-badge {
    margin-top: 1.5rem;
    font-size: 0.9rem;
    background: #f0f4f0;
    display: inline-block;
    padding: 0.3rem 1rem;
    border-radius: 40px;
}

@media (max-width: 600px) {
    .container { padding: 0; }
    h1 { font-size: 2rem; }
    .question-card h2 { font-size: 1.3rem; }
    .stats-bar { flex-direction: column; align-items: stretch; text-align: center; }
    .progress-chip { justify-content: center; }
    .card, .hero-card, .quiz-panel { padding: 1.5rem; }
}

.pulse {
    animation: pulseScale 1.2s infinite;
}

@keyframes pulseScale {
    0% { transform: scale(1); }
    50% { transform: scale(1.02); }
    100% { transform: scale(1); }
}
CSS

# ==================== script.js ====================
cat > script.js << 'JS'
const perguntasFacil = [
    { pergunta: "Qual planta é conhecida por ajudar na ansiedade e insônia leve?", opcoes: ["Hortelã", "Boldo", "Erva-cidreira", "Camomila"], correta: 2 },
    { pergunta: "Qual o nome científico da Camomila?", opcoes: ["Melissa officinalis", "Mentha spicata", "Peumus boldus", "Matricaria chamomilla"], correta: 3 },
    { pergunta: "A hortelã é frequentemente usada para:", opcoes: ["Problemas de fígado", "Problemas digestivos", "Ansiedade", "Infecções"], correta: 1 },
    { pergunta: "Qual planta tem folhas com cheiro de limão?", opcoes: ["Boldo", "Camomila", "Erva-cidreira", "Hortelã"], correta: 2 },
    { pergunta: "O boldo é tradicionalmente utilizado para:", opcoes: ["Insônia", "Problemas hepáticos", "Tosse", "Dor de cabeça"], correta: 1 }
];

const perguntasMedio = [
    { pergunta: "Qual o nome científico da Erva-cidreira?", opcoes: ["Melissa officinalis", "Mentha spicata", "Peumus boldus", "Matricaria chamomilla"], correta: 0 },
    { pergunta: "Qual planta pertence à família Lamiaceae?", opcoes: ["Camomila", "Boldo", "Erva-cidreira", "Nenhuma"], correta: 2 },
    { pergunta: "A Camomila é conhecida por suas propriedades:", opcoes: ["Calmantes e anti-inflamatórias", "Estimulantes", "Laxativas", "Diuréticas"], correta: 0 },
    { pergunta: "Planta nativa da Europa/Ásia, muito cultivada no Brasil:", opcoes: ["Boldo", "Hortelã", "Erva-cidreira", "Camomila"], correta: 3 },
    { pergunta: "O chá de boldo é contraindicado para:", opcoes: ["Gestantes", "Crianças", "Hipertensos", "Diabéticos"], correta: 0 }
];

const perguntasDificil = [
    { pergunta: "Qual planta tem o princípio ativo 'mentol'?", opcoes: ["Erva-cidreira", "Boldo", "Hortelã", "Camomila"], correta: 2 },
    { pergunta: "Origem do Boldo (Peumus boldus):", opcoes: ["Brasil", "Chile", "Europa", "África"], correta: 1 },
    { pergunta: "A Erva-cidreira pertence à família:", opcoes: ["Asteraceae", "Lamiaceae", "Monimiaceae", "Poaceae"], correta: 1 },
    { pergunta: "Usada topicamente para queimaduras:", opcoes: ["Camomila", "Hortelã", "Erva-cidreira", "Boldo"], correta: 0 },
    { pergunta: "Matricaria chamomilla é o nome científico de:", opcoes: ["Erva-cidreira", "Boldo", "Hortelã", "Camomila"], correta: 3 }
];

let playerName = "";
let currentLevel = "facil";
let currentQuestions = [];
let currentIndex = 0;
let levelScore = 0;
let remainingAttempts = 3;
let gameActive = true;
let answered = false;

const screens = {
    initial: document.getElementById("screen-initial"),
    name: document.getElementById("screen-name"),
    quiz: document.getElementById("screen-quiz"),
    transition: document.getElementById("screen-transition"),
    success: document.getElementById("screen-success"),
    failure: document.getElementById("screen-failure")
};

const btnStart = document.getElementById("btn-start");
const btnContinue = document.getElementById("btn-continue");
const btnNextLevel = document.getElementById("btn-next-level");
const btnPlayAgain = document.getElementById("btn-play-again");
const btnRetry = document.getElementById("btn-retry");
const playerNameInput = document.getElementById("player-name");

const levelBadge = document.getElementById("level-badge");
const levelScoreSpan = document.getElementById("level-score");
const levelTotalSpan = document.getElementById("level-total");
const questionText = document.getElementById("question-text");
const optionsContainer = document.getElementById("options-container");
const progressFill = document.getElementById("progress-fill");
const questionCounter = document.getElementById("question-counter");
const greetingMsg = document.getElementById("greeting-message");
const successNameSpan = document.getElementById("success-name");
const failureNameSpan = document.getElementById("failure-name");
const attemptsLeftSpan = document.getElementById("attempts-left");
const transitionEmoji = document.getElementById("transition-emoji");
const transitionTitle = document.getElementById("transition-title");
const transitionMessage = document.getElementById("transition-message");

function shuffleArray(arr) {
    for (let i = arr.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        [arr[i], arr[j]] = [arr[j], arr[i]];
    }
    return arr;
}

function shuffleQuestionsAndOptions(questions) {
    let shuffled = shuffleArray([...questions]);
    shuffled = shuffled.map(q => {
        const correctText = q.opcoes[q.correta];
        const shuffledOpts = shuffleArray([...q.opcoes]);
        const newCorrect = shuffledOpts.indexOf(correctText);
        return { pergunta: q.pergunta, opcoes: shuffledOpts, correta: newCorrect };
    });
    return shuffled;
}

function showScreen(id) {
    Object.values(screens).forEach(s => s?.classList.remove("active"));
    screens[id].classList.add("active");
}

function updateLevelUI() {
    levelBadge.innerText = currentLevel === "facil" ? "FÁCIL" : (currentLevel === "medio" ? "MÉDIO" : "DIFÍCIL");
    levelScoreSpan.innerText = levelScore;
    levelTotalSpan.innerText = currentQuestions.length;
}

function loadLevel(level) {
    currentLevel = level;
    let base;
    if (level === "facil") base = perguntasFacil;
    else if (level === "medio") base = perguntasMedio;
    else base = perguntasDificil;
    currentQuestions = shuffleQuestionsAndOptions(base);
    currentIndex = 0;
    levelScore = 0;
    answered = false;
    gameActive = true;
    updateLevelUI();
    loadQuestion();
}

function loadQuestion() {
    if (!gameActive) return;
    answered = false;
    const q = currentQuestions[currentIndex];
    questionText.innerText = q.pergunta;
    optionsContainer.innerHTML = "";
    q.opcoes.forEach((opt, idx) => {
        const btn = document.createElement("button");
        btn.innerText = opt;
        btn.classList.add("option-btn");
        btn.addEventListener("click", () => handleAnswer(idx, btn));
        optionsContainer.appendChild(btn);
    });
    const percent = (currentIndex / currentQuestions.length) * 100;
    progressFill.style.width = `${percent}%`;
    questionCounter.innerText = `${currentIndex+1}/${currentQuestions.length}`;
}

function handleAnswer(selected, btn) {
    if (!gameActive || answered) return;
    answered = true;
    const q = currentQuestions[currentIndex];
    const isCorrect = (selected === q.correta);
    if (isCorrect) {
        levelScore++;
        updateLevelUI();
        btn.classList.add("correct");
        btn.style.transform = "scale(1.02)";
        setTimeout(() => btn.style.transform = "", 200);
    } else {
        btn.classList.add("incorrect");
        const correctBtn = document.querySelectorAll(".option-btn")[q.correta];
        correctBtn.classList.add("correct");
        btn.style.transform = "scale(0.98)";
        setTimeout(() => btn.style.transform = "", 200);
    }
    document.querySelectorAll(".option-btn").forEach(b => b.disabled = true);
    setTimeout(() => {
        if (currentIndex + 1 < currentQuestions.length) {
            currentIndex++;
            loadQuestion();
        } else {
            finishLevel();
        }
    }, 1200);
}

function finishLevel() {
    const passed = levelScore >= 4;
    if (passed) {
        showVictory();
    } else {
        if (currentLevel === "facil") {
            showTransition("facil");
        } else if (currentLevel === "medio") {
            showTransition("medio");
        } else {
            showDefeat();
        }
    }
}

function showTransition(fromLevel) {
    gameActive = false;
    if (fromLevel === "facil") {
        transitionEmoji.innerText = "🌱";
        transitionTitle.innerText = "Quase lá!";
        transitionMessage.innerText = `${playerName}, você acertou ${levelScore}/5 no nível Fácil. Vamos para o MÉDIO!`;
    } else {
        transitionEmoji.innerText = "🍃";
        transitionTitle.innerText = "Continue firme!";
        transitionMessage.innerText = `${playerName}, você acertou ${levelScore}/5 no Médio. Última chance: nível DIFÍCIL.`;
    }
    showScreen("transition");
}

function continueLevel() {
    if (currentLevel === "facil") {
        loadLevel("medio");
        greetingMsg.innerText = `🌿 Avançou para o MÉDIO, ${playerName}! Boa sorte.`;
        showScreen("quiz");
    } else if (currentLevel === "medio") {
        loadLevel("dificil");
        greetingMsg.innerText = `🔥 Nível DIFÍCIL, ${playerName}! Esta é a derradeira.`;
        showScreen("quiz");
    }
}

function showVictory() {
    successNameSpan.innerText = playerName;
    showScreen("success");
    gameActive = false;
}

function showDefeat() {
    remainingAttempts--;
    failureNameSpan.innerText = playerName;
    if (remainingAttempts > 0) {
        document.getElementById("failure-message").innerHTML = `Você não passou no nível Difícil (${levelScore}/5). Restam ${remainingAttempts} tentativa(s).`;
        attemptsLeftSpan.innerText = remainingAttempts;
        showScreen("failure");
    } else {
        document.getElementById("failure-message").innerHTML = `Suas 3 tentativas acabaram. Estude mais e tente outro dia!`;
        attemptsLeftSpan.innerText = "0";
        showScreen("failure");
        btnRetry.disabled = true;
        btnRetry.style.opacity = "0.5";
        btnRetry.style.cursor = "not-allowed";
    }
    gameActive = false;
}

function retryGame() {
    if (remainingAttempts <= 0) {
        alert("Sem tentativas restantes. Recarregue a página para um novo ciclo.");
        return;
    }
    gameActive = true;
    currentLevel = "facil";
    loadLevel("facil");
    greetingMsg.innerText = `🍃 Nova tentativa! Força, ${playerName}!`;
    showScreen("quiz");
}

function playAgain() {
    remainingAttempts = 3;
    gameActive = true;
    currentLevel = "facil";
    loadLevel("facil");
    greetingMsg.innerText = `🎉 Recomeçando! Boa sorte, ${playerName}!`;
    showScreen("quiz");
    if (btnRetry.disabled) {
        btnRetry.disabled = false;
        btnRetry.style.opacity = "1";
    }
}

function startQuiz() {
    let name = playerNameInput.value.trim();
    playerName = name === "" ? "Aventureiro" : name;
    remainingAttempts = 3;
    gameActive = true;
    currentLevel = "facil";
    loadLevel("facil");
    greetingMsg.innerText = `🍃 Vamos começar, ${playerName}! Nível FÁCIL.`;
    showScreen("quiz");
}

btnStart.addEventListener("click", () => { showScreen("name"); playerNameInput.value = ""; });
btnContinue.addEventListener("click", startQuiz);
btnNextLevel.addEventListener("click", continueLevel);
btnPlayAgain.addEventListener("click", playAgain);
btnRetry.addEventListener("click", retryGame);

levelTotalSpan.innerText = "5";
JS

echo "✅ Projeto profissional criado com sucesso em: $PROJETO_DIR"
echo "Arquivos gerados: index.html, style.css, script.js"
echo "Agora abra o index.html no navegador"
