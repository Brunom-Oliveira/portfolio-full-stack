<template>
  <section class="hero section-shell">
    <div class="hero-copy">
      <p class="eyebrow">Full Stack Junior</p>
      <h1>Desenvolvedor Full Stack Junior com base solida em operacoes e foco em solucao real.</h1>
      <p class="body-soft">
        Atuo em suporte tecnico na R3 Sistemas | Harpia WMS e aplico tecnologia para resolver
        problemas de rotina operacional com mais eficiencia e previsibilidade.
      </p>
      <div class="hero-cta">
        <router-link class="btn btn-primary" to="/projetos">Ver projetos principais</router-link>
        <router-link class="btn btn-secondary" to="/contato">Conversar sobre oportunidade</router-link>
      </div>
    </div>

    <div class="hero-panel card">
      <p class="tag">Evolucao recente</p>
      <ul>
        <li><strong>Atual:</strong> Suporte tecnico em sistema WMS (R3 Sistemas | Harpia WMS).</li>
        <li><strong>Base forte:</strong> 5+ anos em logistica, expedicao e faturamento.</li>
        <li><strong>Formacao:</strong> trilha tecnica (JS, Web, Node, Express, SQL, MongoDB) e lideranca.</li>
      </ul>
    </div>
  </section>

  <section class="section-shell">
    <div class="section-head">
      <p class="eyebrow">Projetos de destaque</p>
      <h2>Projetos que conectam tecnologia com dores reais de operacao.</h2>
    </div>

    <div class="projects-grid">
      <article class="project card">
        <p class="tag">WMS e Operacoes</p>
        <h3>Fluxos de suporte e organizacao operacional</h3>
        <p class="body-soft">Problema: atividades manuais com baixa rastreabilidade.</p>
        <p class="body-soft">Solucao: uso de sistema, padronizacao e analise tecnica de chamados.</p>
        <p class="result"><strong>Impacto:</strong> atendimento mais rapido e processos mais claros.</p>
      </article>

      <article class="project card">
        <p class="tag">Back-End</p>
        <h3>APIs com Node.js e Express</h3>
        <p class="body-soft">Problema: necessidade de base robusta para apps e integracoes.</p>
        <p class="body-soft">Solucao: estudo aplicado de rotas, regras de negocio e REST APIs.</p>
        <p class="result"><strong>Evolucao:</strong> consolidacao de fundamentos para projetos full stack.</p>
      </article>

      <article class="project card">
        <p class="tag">Dados</p>
        <h3>Modelagem e consultas com SQL e MongoDB</h3>
        <p class="body-soft">Problema: transformar informacao em apoio para decisao operacional.</p>
        <p class="body-soft">Solucao: consultas estruturadas e organizacao de dados para leitura rapida.</p>
        <p class="result"><strong>Foco:</strong> melhor qualidade de informacao para o negocio.</p>
      </article>
    </div>
  </section>

  <section class="section-shell">
    <div class="section-head">
      <p class="eyebrow">Stack e engenharia</p>
      <h2>Construindo base tecnica consistente para crescer como full stack.</h2>
    </div>

    <div class="stack-grid">
      <article class="stack card">
        <h3>Frontend</h3>
        <p class="body-soft">Vue, TypeScript, acessibilidade, performance web e design system.</p>
      </article>
      <article class="stack card">
        <h3>Backend</h3>
        <p class="body-soft">Node, APIs REST, filas assicronas, seguranca e observabilidade.</p>
      </article>
      <article class="stack card">
        <h3>Entrega</h3>
        <p class="body-soft">CI/CD, cobertura de testes, logs estruturados e monitoramento.</p>
      </article>
    </div>
  </section>
</template>

<style scoped>
.hero {
  display: grid;
  grid-template-columns: 1.2fr 0.8fr;
  gap: var(--space-4);
  align-items: stretch;
}

.hero-copy {
  display: grid;
  gap: var(--space-3);
}

h1 {
  font-size: clamp(2rem, 5vw, 3.8rem);
  max-width: 18ch;
}

.hero-copy p {
  max-width: 58ch;
}

.hero-cta {
  display: flex;
  flex-wrap: wrap;
  gap: 0.8rem;
}

.hero-panel {
  padding: var(--space-4);
  display: grid;
  align-content: start;
  gap: var(--space-2);
}

.hero-panel ul {
  display: grid;
  gap: 0.8rem;
  color: var(--text-soft);
}

.projects-grid,
.stack-grid {
  display: grid;
  gap: var(--space-3);
}

.projects-grid {
  grid-template-columns: repeat(3, minmax(0, 1fr));
}

.stack-grid {
  grid-template-columns: repeat(3, minmax(0, 1fr));
}

.project,
.stack {
  padding: var(--space-3);
  display: grid;
  gap: 0.8rem;
}

.project h3,
.stack h3 {
  font-size: 1.2rem;
}

.result {
  font-size: 0.95rem;
}

@media (max-width: 1000px) {
  .hero {
    grid-template-columns: 1fr;
  }

  .projects-grid,
  .stack-grid {
    grid-template-columns: 1fr 1fr;
  }
}

@media (max-width: 700px) {
  .projects-grid,
  .stack-grid {
    grid-template-columns: 1fr;
  }
}
</style>
