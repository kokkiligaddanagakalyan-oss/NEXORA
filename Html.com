
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="theme-color" content="#080d18">
<title>NEXORA | MALLORA</title>

<style>
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  background: #080d18;
  color: white;
  font-family: Arial, sans-serif;
  min-height: 100vh;
}

header {
  padding: 20px;
  display: flex;
  justify-content: space-between;
  border-bottom: 1px solid #26354d;
}

.logo {
  font-size: 25px;
  font-weight: bold;
  letter-spacing: 3px;
}

.online {
  color: #45e7a0;
  font-size: 12px;
}

main {
  max-width: 650px;
  margin: auto;
  padding: 20px;
}

.hero {
  text-align: center;
  padding: 35px 10px;
}

.orb {
  width: 105px;
  height: 105px;
  border-radius: 50%;
  margin: auto auto 20px;
  background: radial-gradient(circle, #69edff, #1762d9, #10172d);
  box-shadow: 0 0 45px #1679e8;
  animation: glow 3s infinite alternate;
}

@keyframes glow {
  to { box-shadow: 0 0 65px #28cfff; }
}

h1 {
  font-size: 32px;
  letter-spacing: 4px;
}

.subtitle {
  color: #a6b5c9;
  margin-top: 10px;
}

.edition {
  color: #48cfff;
  margin-top: 15px;
  font-size: 13px;
}

.panel {
  background: #111c2d;
  border: 1px solid #293c58;
  border-radius: 15px;
  padding: 18px;
  margin-bottom: 18px;
}

.panel h2 {
  font-size: 16px;
  margin-bottom: 15px;
}

.modules {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 10px;
}

.modules button {
  background: #1a2c45;
  color: white;
  border: 1px solid #385271;
  border-radius: 10px;
  padding: 14px 5px;
  font-size: 13px;
}

.modules button:active,
.send:active {
  opacity: 0.7;
}

.chat {
  height: 220px;
  overflow-y: auto;
  display: flex;
  flex-direction: column;
  gap: 12px;
  margin-bottom: 15px;
}

.message {
  padding: 12px;
  border-radius: 12px;
  max-width: 90%;
  font-size: 14px;
  line-height: 1.5;
}

.bot {
  background: #1d304b;
  align-self: flex-start;
}

.user {
  background: #14558c;
  align-self: flex-end;
}

.input-area {
  display: flex;
  gap: 8px;
}

input {
  min-width: 0;
  flex: 1;
  background: #080d18;
  border: 1px solid #385271;
  color: white;
  border-radius: 10px;
  padding: 13px;
  outline: none;
}

.send {
  background: #1479e8;
  border: none;
  color: white;
  border-radius: 10px;
  padding: 0 18px;
}

footer {
  text-align: center;
  padding: 25px;
  color: #71839c;
  font-size: 11px;
}
</style>
</head>

<body>

<header>
  <div class="logo">NEXORA</div>
  <div class="online">● ONLINE</div>
</header>

<main>

<section class="hero">
  <div class="orb"></div>
  <h1>MALLORA</h1>
  <p class="subtitle">Your Intelligent Action System</p>
  <p class="edition">SPECIAL EDITION • M.S/05</p>
</section>

<section class="panel">
  <h2>MISSION CONTROL</h2>

  <div class="modules">
    <button onclick="quick('Explain')">Visual Explain</button>
    <button onclick="quick('HoloVision')">HoloVision</button>
    <button onclick="quick('Mission Planner')">Mission Planner</button>
    <button onclick="quick('System Status')">System Status</button>
  </div>
</section>

<section class="panel">
  <h2>MALLORA INTERFACE</h2>

  <div class="chat" id="chat">
    <div class="message bot">
      Certainly, Boss! All prototype systems initialized.
      How can I assist you?
    </div>
  </div>

  <div class="input-area">
    <input id="command"
      placeholder="Give me a command, Boss..."
      onkeydown="if(event.key==='Enter') sendMessage()">

    <button class="send" onclick="sendMessage()">SEND</button>
  </div>
</section>

<footer>
  NEXORA × MALLORA<br>
  Autonomous Physical Intelligence Platform<br>
  Early Development Prototype
</footer>

</main>

<script>
const chat = document.getElementById("chat");

function addMessage(text, type) {
  const msg = document.createElement("div");
  msg.className = "message " + type;
  msg.textContent = text;
  chat.appendChild(msg);
  chat.scrollTop = chat.scrollHeight;
}

function reply(command) {
  const c = command.toLowerCase();

  if (c.includes("hello") || c.includes("hi")) {
    return "Hello, Boss! Certainly, how can I help?";
  }

  if (c.includes("status")) {
    return "NEXORA interface is operational. External AI and device connections are not yet integrated.";
  }

  if (c.includes("holo")) {
    return "MALLORA HOLOVISION selected. Task-specific video previews are planned for a future module.";
  }

  if (c.includes("mission") || c.includes("plan")) {
    return "Mission Planner selected. Tell me your goal and I will help organize the steps.";
  }

  if (c.includes("explain")) {
    return "Visual Explanation module selected. Interactive diagrams and animations will be added in future development.";
  }

  return "Command received, Boss! I am an early prototype. Full AI intelligence and real-world actions are not connected yet.";
}

function sendMessage() {
  const input = document.getElementById("command");
  const value = input.value.trim();

  if (!value) return;

  addMessage(value, "user");
  input.value = "";

  setTimeout(() => {
    addMessage(reply(value), "bot");
  }, 400);
}

function quick(value) {
  document.getElementById("command").value = value;
  sendMessage();
}
</script>

</body>
</html>
