<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SoulScript | Discover Your Essence</title>
    <style>
        :root {
            --primary: #a892ee;
            --secondary: #6ee7b7;
            --bg-gradient: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%);
            --glass: rgba(255, 255, 255, 0.05);
            --text: #f8fafc;
        }

        * { box-sizing: border-box; transition: all 0.3s ease; }

        body { 
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            background: var(--bg-gradient);
            background-attachment: fixed;
            color: var(--text);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            overflow: hidden;
        }

        /* Top Navigation */
        .top-nav {
            position: fixed;
            top: 20px;
            right: 30px;
            display: flex;
            gap: 15px;
            z-index: 100;
        }

        .nav-link {
            text-decoration: none;
            color: var(--text);
            font-size: 0.85rem;
            font-weight: 500;
            padding: 8px 18px;
            border-radius: 20px;
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            cursor: pointer;
        }

        .nav-link:hover {
            background: var(--primary);
            color: #1e1b4b;
            transform: translateY(-2px);
        }

        /* Background Effects */
        .orb {
            position: absolute;
            width: 500px;
            height: 500px;
            background: var(--primary);
            filter: blur(130px);
            opacity: 0.12;
            z-index: -1;
            border-radius: 50%;
            animation: float 15s infinite alternate;
        }

        @keyframes float {
            from { transform: translate(-25%, -25%); }
            to { transform: translate(25%, 25%); }
        }

        /* Main Container */
        .container { 
            max-width: 550px; 
            width: 90%; 
            background: var(--glass);
            backdrop-filter: blur(25px);
            -webkit-backdrop-filter: blur(25px);
            padding: 50px; 
            border-radius: 32px; 
            text-align: center;
            border: 1px solid rgba(255,255,255,0.08);
            box-shadow: 0 30px 60px rgba(0, 0, 0, 0.5);
        }

        .progress-container {
            width: 100%;
            height: 4px;
            background: rgba(255,255,255,0.1);
            border-radius: 10px;
            margin-bottom: 40px;
        }

        #progress-fill {
            height: 100%;
            width: 0%;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            border-radius: 10px;
            transition: width 0.6s cubic-bezier(0.23, 1, 0.32, 1);
        }

        .question-text { 
            font-size: 1.6rem; 
            font-weight: 600;
            margin-bottom: 35px; 
            line-height: 1.3;
            letter-spacing: -0.5px;
        }

        .options { display: flex; flex-direction: column; gap: 14px; }

        button.opt-btn { 
            background: rgba(255,255,255,0.04); 
            border: 1px solid rgba(255,255,255,0.1); 
            color: white; 
            padding: 20px; 
            border-radius: 16px; 
            cursor: pointer; 
            font-size: 1rem;
            font-weight: 400;
        }

        button.opt-btn:hover { 
            background: rgba(255,255,255,0.1); 
            border-color: var(--primary);
            transform: scale(1.02);
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
        }

        /* Quote Section */
        .quote-container {
            margin-top: 40px;
            padding-top: 25px;
            border-top: 1px solid rgba(255,255,255,0.1);
            min-height: 80px;
        }

        #quote-text {
            font-style: italic;
            color: #94a3b8;
            font-size: 0.95rem;
            line-height: 1.5;
            opacity: 0;
            animation: fadeIn 1s forwards;
        }

        @keyframes fadeIn { to { opacity: 1; } }

        #result { display: none; }
        
        .pillar-name { 
            font-size: 3.2rem; 
            background: linear-gradient(to right, #a892ee, #6ee7b7);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin: 15px 0;
            font-weight: 800;
        }

        .desc { color: #94a3b8; line-height: 1.8; font-size: 1.15rem; margin-bottom: 20px;}
    </style>
</head>
<body>

<nav class="top-nav">
    <a href="hom.php" class="nav-link" onclick="location.reload()">Home</a>
    <a href="error.php" class="nav-link"  onclick="handleLogout()">Logout</a>
</nav>

<div class="orb"></div>

<div class="container">
    <div id="quiz">
        <div class="progress-container">
            <div id="progress-fill"></div>
        </div>
        <div class="question-text" id="q-text">Loading...</div>
        <div class="options" id="opt-container"></div>

        <div class="quote-container">
            <div id="quote-text">"Your journey begins within."</div>
        </div>
    </div>

    <div id="result">
        <p style="text-transform: uppercase; letter-spacing: 4px; font-size: 0.7rem; color: var(--primary); font-weight: 700;">Manifested Essence</p>
        <div class="pillar-name" id="p-name"></div>
        <p class="desc" id="p-desc"></p>
        <button class="opt-btn" onclick="location.reload()" style="width: 100%; border-color: var(--primary); background: rgba(168, 146, 238, 0.1);">Retake the Journey</button>
    </div>
</div>

<script>
    const quotes = [
        "The soul always knows what to do to heal itself.",
        "Your vision will become clear only when you can look into your own heart.",
        "Everything you can imagine is real.",
        "What you seek is seeking you.",
        "The only journey is the one within.",
        "Be the master of your own script.",
        "Wisdom begins in wonder.",
        "Connect with the rhythm of your own heart.",
        "Purpose is the reason you journey.",
        "Vitality is the art of being alive."
    ];

    const questions = [
        { q: "Your energy is best recharged by...", 
          opts: [{t: "Intense movement", p: "Vitality"}, {t: "Silent study", p: "Wisdom"}, {t: "Laughter with friends", p: "Connection"}] },
        { q: "When you look at the future, you see...", 
          opts: [{t: "A puzzle to solve", p: "Wisdom"}, {t: "A mountain to climb", p: "Purpose"}, {t: "A story to feel", p: "Resonance"}] },
        { q: "Which symbol speaks to your soul?", 
          opts: [{t: "The Flame", p: "Vitality"}, {t: "The Anchor", p: "Connection"}, {t: "The Compass", p: "Purpose"}] },
        { q: "In a team, you are naturally the...", 
          opts: [{t: "The Strategist", p: "Wisdom"}, {t: "The Motivator", p: "Vitality"}, {t: "The Mediator", p: "Connection"}] },
        { q: "Your greatest fear is...", 
          opts: [{t: "Wasted potential", p: "Purpose"}, {t: "Being misunderstood", p: "Resonance"}, {t: "Losing independence", p: "Vitality"}] },
        { q: "Pick your preferred landscape:", 
          opts: [{t: "Ocean Cliffs", p: "Resonance"}, {t: "Dense Library", p: "Wisdom"}, {t: "Shared Campfire", p: "Connection"}] },
        { q: "What defines success to you?", 
          opts: [{t: "Influence & Legacy", p: "Purpose"}, {t: "Inner Peace", p: "Wisdom"}, {t: "Strong Bonds", p: "Connection"}] },
        { q: "When someone is upset, you...", 
          opts: [{t: "Fix the problem", p: "Vitality"}, {t: "Listen deeply", p: "Resonance"}, {t: "Remind them they aren't alone", p: "Connection"}] },
        { q: "Your mind is most often...", 
          opts: [{t: "Analyzing patterns", p: "Wisdom"}, {t: "Creating visions", p: "Purpose"}, {t: "Feeling rhythms", p: "Resonance"}] },
        { q: "Life is meant to be...", 
          opts: [{t: "Conquered", p: "Vitality"}, {t: "Understood", p: "Wisdom"}, {t: "Experienced", p: "Resonance"}] }
    ];

    const pillars = {
        "Vitality": "You are the primal spark. Your script is written in grit and physical transformation.",
        "Wisdom": "You are the quiet observer. Your script is woven from logic and deep insight.",
        "Resonance": "You are the artist of emotion. Your script is composed of empathy and internal harmony.",
        "Connection": "You are the vital thread. Your script is defined by the bridges you build between souls.",
        "Purpose": "You are the architect of destiny. Your script is carved by clear vision and legacy."
    };

    let current = 0;
    let scores = { Vitality: 0, Wisdom: 0, Resonance: 0, Connection: 0, Purpose: 0 };

    function showQuestion() {
        const item = questions[current];
        document.getElementById('progress-fill').style.width = ((current + 1) / 10 * 100) + "%";
        document.getElementById('q-text').innerText = item.q;
        
        // Update Quote with animation
        const quoteEl = document.getElementById('quote-text');
        quoteEl.style.animation = 'none';
        quoteEl.offsetHeight; /* trigger reflow */
        quoteEl.style.animation = 'fadeIn 1s forwards';
        quoteEl.innerText = `"${quotes[current]}"`;

        const container = document.getElementById('opt-container');
        container.innerHTML = "";
        
        item.opts.forEach(o => {
            const btn = document.createElement('button');
            btn.className = 'opt-btn';
            btn.innerText = o.t;
            btn.onclick = () => {
                scores[o.p]++;
                current++;
                if(current < 10) showQuestion(); else showResult();
            };
            container.appendChild(btn);
        });
    }

    function showResult() {
        document.getElementById('quiz').style.display = 'none';
        const resultDiv = document.getElementById('result');
        resultDiv.style.display = 'block';
        
        const winner = Object.keys(scores).reduce((a, b) => scores[a] > scores[b] ? a : b);
        document.getElementById('p-name').innerText = winner;
        document.getElementById('p-desc').innerText = pillars[winner];
    }

    function handleLogout() {
        if(confirm("Exit SoulScript?")) location.reload();
    }

    showQuestion();
</script>
      <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>


</body>
</html>