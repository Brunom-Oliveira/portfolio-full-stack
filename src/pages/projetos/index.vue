<template>
  <section class="section-shell">
    <div class="section-head">
      <p class="eyebrow">Portfolio tecnico</p>
      <h1>Projetos e estudos com foco em backend, APIs e dados.</h1>
      <p class="body-soft">
        Esta secao mostra os pilares que estou consolidando para atuar como full stack junior.
      </p>
    </div>

    <div class="grid">
      <article class="card item">
        <p class="tag">Node.js</p>
        <h2>APIs REST para regras de negocio</h2>
        <p class="body-soft">
          Estruturacao de endpoints, organizacao de rotas e tratamento de respostas para uso em
          aplicacoes web.
        </p>
      </article>
      <article class="card item">
        <p class="tag">Express.js</p>
        <h2>Servicos backend organizados</h2>
        <p class="body-soft">
          Desenvolvimento de estrutura com middlewares e separacao de responsabilidades para facilitar
          manutencao.
        </p>
      </article>
      <article class="card item">
        <p class="tag">SQL e MongoDB</p>
        <h2>Persistencia e consulta de dados</h2>
        <p class="body-soft">
          Pratica de modelagem, consultas e estrutura de dados para apoiar cenarios de negocio e
          operacao.
        </p>
      </article>
    </div>
  </section>
</template>

<style scoped>
h1 {
  font-size: clamp(1.8rem, 4vw, 3rem);
}

.grid {
  display: grid;
  gap: var(--space-3);
  grid-template-columns: repeat(3, minmax(0, 1fr));
}

.item {
  padding: var(--space-3);
  display: grid;
  gap: 0.8rem;
}

.item h2 {
  font-size: 1.15rem;
}

@media (max-width: 980px) {
  .grid {
    grid-template-columns: 1fr 1fr;
  }
}

@media (max-width: 680px) {
  .grid {
    grid-template-columns: 1fr;
  }
}
</style>
