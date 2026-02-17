<template>
  <section class="section-shell">
    <div class="section-head">
      <p class="eyebrow">Minha evolucao</p>
      <h1>Trajetoria profissional com transicao de operacoes para tecnologia.</h1>
    </div>

    <div class="timeline">
      <article class="card step">
        <h2>1. Base operacional</h2>
        <p class="body-soft">
          Atuei em expedicao, faturamento e lideranca de equipe na Epoca Distribuicao, com foco em
          eficiencia e organizacao de processos.
        </p>
      </article>
      <article class="card step">
        <h2>2. Transicao para tecnologia</h2>
        <p class="body-soft">
          Migrei para Suporte Tecnico na R3 Sistemas | Harpia WMS, aproximando operacao e sistema no
          dia a dia.
        </p>
      </article>
      <article class="card step">
        <h2>3. Formacao tecnica continua</h2>
        <p class="body-soft">
          Conclui certificacoes em Introducao ao Desenvolvimento Web, Fundamentos de JavaScript,
          Node.js, Express.js, SQL, MongoDB e Desenvolvimento Back-End.
        </p>
      </article>
      <article class="card step">
        <h2>4. Proximo passo de carreira</h2>
        <p class="body-soft">
          Busco oportunidade como desenvolvedor full stack junior para aplicar minha experiencia de
          negocio e acelerar a entrega de produtos.
        </p>
      </article>
    </div>

    <div class="section-head cert-head">
      <p class="eyebrow">Certificacoes</p>
      <h2>Formacao complementar em tecnologia, lideranca e operacoes.</h2>
    </div>

    <div class="cert-grid">
      <article class="card cert">
        <h3>Trilha tecnica</h3>
        <ul class="body-soft">
          <li>Desenvolvedor Back-End</li>
          <li>API com NodeJS</li>
          <li>Desenvolvimento de API com ExpressJS</li>
          <li>SQL e MongoDB</li>
          <li>Bancos de dados relacionais com MySQL</li>
          <li>Fundamentos de JavaScript e Introducao ao Desenvolvimento Web</li>
        </ul>
      </article>

      <article class="card cert">
        <h3>Trilha comportamental e lideranca</h3>
        <ul class="body-soft">
          <li>Comunicacao Empatica no Ambiente de Trabalho</li>
          <li>Inteligencia Relacional</li>
          <li>Lideranca com Inovacao e Lideranca Agil</li>
          <li>Delegacao e gestao de equipes</li>
          <li>Linguagem Corporal da Lideranca</li>
          <li>Dicas e estrategias para lideranca de alto impacto</li>
        </ul>
      </article>

      <article class="card cert">
        <h3>Trilha operacional</h3>
        <ul class="body-soft">
          <li>White Belt Lean Six Sigma</li>
          <li>Gestao de Estoques</li>
          <li>Gestao de Conflitos para Equipes</li>
          <li>Libras Modulo 1</li>
          <li>Criacao da plataforma digital CondoPay</li>
        </ul>
      </article>
    </div>
  </section>
</template>

<style scoped>
h1 {
  font-size: clamp(1.8rem, 4vw, 2.8rem);
}

.timeline {
  display: grid;
  gap: var(--space-3);
}

.step {
  padding: var(--space-3);
  display: grid;
  gap: 0.6rem;
}

.step h2 {
  font-size: 1.15rem;
}

.cert-head {
  margin-top: var(--space-5);
}

.cert-grid {
  display: grid;
  gap: var(--space-3);
  grid-template-columns: repeat(3, minmax(0, 1fr));
}

.cert {
  padding: var(--space-3);
  display: grid;
  gap: 0.8rem;
}

.cert h3 {
  font-size: 1.05rem;
}

.cert ul {
  display: grid;
  gap: 0.5rem;
  list-style: disc;
  padding-left: 1.1rem;
}

@media (max-width: 980px) {
  .cert-grid {
    grid-template-columns: 1fr;
  }
}
</style>
