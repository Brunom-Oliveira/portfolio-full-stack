<template>
  <footer class="footer">
    <div class="identity">
      <img class="logo" src="/logo-original.png" alt="Logo Bruno Oliveira" />
      <div>
        <p class="name">Bruno Oliveira</p>
        <p class="role">Desenvolvedor Full Stack Junior</p>
      </div>
    </div>

    <div class="links">
      <a href="https://github.com/Brunom-Oliveira" target="_blank" rel="noreferrer">GitHub</a>
      <a
        href="https://www.linkedin.com/in/bruno-oliveira-445bb2285?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=android_app"
        target="_blank"
        rel="noreferrer"
      >
        LinkedIn
      </a>
      <a href="mailto:brunomateusoliveira6@gmail.com">Email</a>
    </div>

    <p class="copy">2026 • Em evolucao constante com foco em projetos reais.</p>
  </footer>
</template>

<style scoped>
.footer {
  margin: 0;
  width: 100vw;
  margin-left: calc(50% - 50vw);
  padding: 0.75rem 1rem;
  display: grid;
  grid-template-columns: 1fr 1fr 1fr;
  gap: 0.75rem;
  align-items: center;
  background: rgba(9, 18, 36, 0.36);
  border: 0;
  box-shadow: none;
  border-radius: 0;
}

.name {
  font-family: var(--font-title);
  font-weight: 700;
}

.identity {
  display: flex;
  align-items: center;
  gap: 0.7rem;
  justify-self: center;
}

.logo {
  width: 34px;
  height: 34px;
  border-radius: 9px;
  flex-shrink: 0;
  transition: transform 0.28s ease, filter 0.28s ease, box-shadow 0.28s ease;
  animation: logoFloat 3.2s ease-in-out infinite;
}

.identity:hover .logo {
  transform: translateY(-2px) scale(1.08) rotate(-4deg);
  filter: saturate(1.12);
  box-shadow: none;
}

.identity:active .logo {
  transform: scale(0.96) rotate(0deg);
}

.role,
.copy {
  color: var(--text-soft);
  font-size: 0.86rem;
  text-align: center;
}

.role {
  color: var(--text-soft);
  font-size: 0.86rem;
}

.links {
  display: flex;
  gap: 0.8rem;
  flex-wrap: wrap;
  justify-self: center;
  justify-content: center;
}

.links a {
  font-weight: 700;
  color: var(--text-soft);
}

.links a:hover {
  color: var(--brand);
}

@keyframes logoFloat {
  0%,
  100% {
    transform: translateY(0);
  }
  50% {
    transform: translateY(-1px);
  }
}

@media (max-width: 760px) {
  .footer {
    grid-template-columns: 1fr;
    text-align: center;
  }

  .identity,
  .links,
  .copy {
    justify-self: center;
  }
}
</style>
