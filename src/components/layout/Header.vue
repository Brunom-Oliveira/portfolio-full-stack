<template>
  <header class="header">
    <router-link class="brand" to="/" aria-label="Voltar para inicio">
      <img class="brand-logo" src="/logo-original.png" alt="Logo Bruno Oliveira" />
      <div>
        <p class="brand-title">Bruno Oliveira</p>
        <p class="brand-sub">Desenvolvedor Full Stack Junior</p>
      </div>
    </router-link>

    <nav class="menu" aria-label="Navegacao principal">
      <router-link class="link" to="/">Inicio</router-link>
      <router-link class="link" to="/projetos">Projetos</router-link>
      <router-link class="link" to="/user">Evolucao</router-link>
      <router-link class="link" to="/contato">Contato</router-link>
    </nav>
  </header>
</template>

<style scoped>
.header {
  position: sticky;
  top: 0;
  z-index: 20;
  margin-top: 0;
  margin-bottom: var(--space-4);
  width: 100vw;
  margin-left: calc(50% - 50vw);
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 1rem;
  padding: 0.75rem clamp(1rem, 4vw, 2.2rem);
  border-radius: 0;
  border-top: 0;
  border-left: 0;
  border-right: 0;
  border-bottom: 0;
  background: linear-gradient(125deg, rgba(9, 18, 36, 0.4), rgba(16, 28, 48, 0.36));
  box-shadow: none;
  backdrop-filter: blur(4px);
}

.brand {
  display: flex;
  align-items: center;
  gap: 0.7rem;
  min-width: 0;
}

.brand-logo {
  width: 40px;
  height: 40px;
  border-radius: 0;
  flex-shrink: 0;
  transition: transform 0.25s ease, box-shadow 0.25s ease;
}

.brand:hover .brand-logo {
  transform: translateY(-1px) scale(1.04);
  box-shadow: none;
}

.brand-title {
  font-family: var(--font-title);
  font-weight: 700;
  font-size: 1rem;
  color: #f1f5ff;
}

.brand-sub {
  color: #8ea0c6;
  font-size: 0.78rem;
}

.menu {
  display: flex;
  align-items: center;
  gap: 0.35rem;
  padding: 0.15rem;
  border-radius: 0;
  border: 0;
  background: transparent;
}

.link {
  position: relative;
  padding: 0.5rem 0.95rem;
  border-radius: 0;
  color: #a9b8d8;
  font-weight: 700;
  font-size: 0.84rem;
  border: 0;
  transition: color 0.22s ease, background 0.22s ease, transform 0.22s ease;
}

.link:hover {
  color: #dfeaff;
  background: transparent;
}

.menu .router-link-active {
  color: #8ed6ff;
  background: transparent;
  box-shadow: none;
}

.link:active {
  transform: scale(0.97);
}

@media (max-width: 880px) {
  .header {
    flex-direction: column;
    align-items: stretch;
  }

  .menu {
    width: 100%;
    justify-content: space-between;
  }
}

@media (max-width: 560px) {
  .brand-sub {
    display: none;
  }

  .link {
    font-size: 0.8rem;
    padding: 0.45rem 0.72rem;
  }
}
</style>
