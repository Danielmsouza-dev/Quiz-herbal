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

    document.getElementById("btn-next-level").innerText = "Tentar próximo desafio →";
    showScreen("transition");
}
