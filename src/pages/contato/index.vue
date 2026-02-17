<template>
  <section class="section-shell">
    <div class="section-head">
      <p class="eyebrow">Contato</p>
      <h1>Vamos construir algo relevante juntos.</h1>
      <p class="body-soft">
        Disponivel para projetos full stack, lideranca tecnica e evolucao de produto digital.
      </p>
    </div>

    <div class="contact card">
      <a href="mailto:brunomateusoliveira6@gmail.com">brunomateusoliveira6@gmail.com</a>
      <a
        href="https://www.linkedin.com/in/bruno-oliveira-445bb2285?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=android_app"
        target="_blank"
        rel="noreferrer"
      >
        linkedin.com/in/bruno-oliveira-445bb2285
      </a>
      <a href="https://github.com/Brunom-Oliveira" target="_blank" rel="noreferrer">
        github.com/Brunom-Oliveira
      </a>
    </div>
  </section>
</template>

<style scoped>
h1 {
  font-size: clamp(1.8rem, 4vw, 2.8rem);
}

.contact {
  padding: var(--space-4);
  display: grid;
  gap: var(--space-2);
  max-width: 620px;
}

.contact a {
  font-size: 1.05rem;
  font-weight: 700;
  width: fit-content;
  border-bottom: 1px solid transparent;
  transition: border-color 0.2s ease, color 0.2s ease;
}

.contact a:hover {
  color: var(--brand);
  border-color: var(--brand);
}
</style>
