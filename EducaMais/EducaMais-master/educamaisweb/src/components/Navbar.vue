<template>
  <header>
    <div class="logo-container">
      <div class="logo">
        <img src="../assets/images/logo.png" alt="Logo">
      </div>
    </div>
  </header>
</template>

<style scoped>
header {
  padding: 20px 0;
  margin-top: 20px;
}

.logo-container {
  display: flex;
  justify-content: center;
  border-bottom: 1px solid rgba(255, 255, 255, 0.15);
}

.logo img {
  width: 200px;
  height: auto;
  display: block;
}
</style>