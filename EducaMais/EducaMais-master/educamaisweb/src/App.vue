<template>
  <div id="app-container">
    <Navbar />
    <main>
      <router-view />
    </main>
  </div>
</template>

<script setup>
import { provide } from 'vue';
import { useDark } from '@vueuse/core';
import { useSmoothScroll } from './composables/useSmoothScroll';
import Navbar from './components/Navbar.vue';

useSmoothScroll();
const isDark = useDark(); 
provide('isDark', isDark);
</script>

<style>
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700;800&display=swap');

:root {
  /* Light Mode */
  --bg-primary: #F7F7F7;
  --bg-secondary: #FFFFFF;
  --bg-subtle: #EFEFEF;
  --text-primary: #111111;
  --text-secondary: #555555;
  --accent-color: #6a1b9a;
  --accent-hover: #5e1888;
  --border-color: #EAEAEA;
  --border-hover: #D1D1D1;
}

html.dark {
  /* Dark Mode */
  --bg-primary: #111111; /* Agora usado para outros componentes, ex: cards */
  --bg-secondary: #1C1C1C;
  --bg-subtle: #161616;
  --text-primary: #F0F0F0;
  --text-secondary: #A0A0A0;
  --border-color: #333333;
  --border-hover: #444444;
  
  /* Cores do degradê agora são variáveis também */
  --dark-bg-start: #2d0727;
  --dark-bg-end: #0c0822;
}

/* Reset e estilos base para o body */
body {
  margin: 0;
  padding: 0;
  font-family: 'Inter', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}

/* Estilos de rolagem suave */
html.lenis { height: auto; }
.lenis.lenis-smooth { scroll-behavior: auto !important; }
.lenis.lenis-stopped { overflow: hidden; }

/* A MUDANÇA PRINCIPAL ESTÁ AQUI */
#app-container {
  min-height: 100vh;
  transition: background 0.3s ease, color 0.3s ease;

  /* Estilo padrão (Light Mode) */
  background-color: var(--bg-primary);
  color: var(--text-primary);
}

html.dark #app-container {
  /* Estilo do Dark Mode com degradê */
  background-color: var(--dark-bg-end); /* Fallback */
  background-image: linear-gradient(to bottom, var(--dark-bg-start), var(--dark-bg-end));
  background-attachment: fixed;
  background-size: cover;
  color: var(--text-primary);
}
</style>