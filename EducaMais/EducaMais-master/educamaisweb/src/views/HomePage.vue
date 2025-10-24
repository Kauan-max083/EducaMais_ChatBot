<template>
  <div class="home-page">
    <header class="main-header">
    </header>

    <main class="content">
      <h1 class="welcome-title">
        Bem-vindo ao<br>Educa+
      </h1>
      <p class="subtitle">Sua jornada para o conhecimento começa aqui.</p>
      <p class="access-login-subtitle">Faça login para ter acesso a todo conteúdo.</p>
      <button class="access-button">Acessar</button>
    </main>
  </div>
</template>

<script setup>
</script>

<style scoped>
@import url('https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;700&display=swap');

:root {
  --background-start: #2d0727;
  --background-end: #0c0822;
  --accent-pink: #E020CF;
  --text-primary: #FFFFFF;
  --text-secondary: #c0c0c0;
}

.home-page {
  background: linear-gradient(to bottom, var(--background-start), var(--background-end));
  height: 100vh;
  width: 100%;
  display: grid;
  place-items: center;
  font-family: 'Outfit', sans-serif;
  color: var(--text-primary);
  box-sizing: border-box;
  overflow: hidden;
  position: relative;
  padding: 1rem;
}

.content {
  display: flex;
  flex-direction: column;
  align-items: center;
  text-align: center;
  max-width: 90%;
}

.welcome-title {
  font-size: clamp(2.8rem, 7vw, 4rem);
  font-weight: 700;
  line-height: 1.1;
  margin: 0 0 1rem 0;
}

.subtitle {
  font-size: 1.2rem;
  color: var(--text-secondary);
  margin: 0 0 2rem 0;
  max-width: 400px;
}

.access-login-subtitle{
  font-size: 1rem;
  color: var(--text-secondary);
  margin: 0 0 1.5rem 0;
}

.access-button {
  background-color: rgb(163, 4, 163);
  color: var(--text-primary);
  border: none;
  border-radius: 8px;
  padding: 1rem 3rem;
  font-family: 'Outfit', sans-serif;
  font-size: 1.1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 2px 10px rgba(224, 32, 207, 0.3);
}

.access-button:hover {
  transform: scale(1.05);
  filter: brightness(1.1);
}
</style>