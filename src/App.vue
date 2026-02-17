<script setup lang="ts">
import { onMounted, onUnmounted } from 'vue';
import { ref } from 'vue';
import Container from './components/layout/Container.vue';
import Header from './components/layout/Header.vue';
import Footer from './components/layout/Footer.vue';

const updatePointerGlow = (event: PointerEvent) => {
  document.documentElement.style.setProperty('--pointer-x', `${event.clientX}px`);
  document.documentElement.style.setProperty('--pointer-y', `${event.clientY}px`);
};

const codeSnippets = [
  "import { z } from 'zod';",
  '',
  "type TicketStatus = 'open' | 'in_progress' | 'resolved';",
  "type TicketPriority = 'low' | 'medium' | 'high';",
  '',
  'interface Ticket {',
  '  id: string;',
  '  title: string;',
  '  module: "WMS" | "BILLING" | "INVENTORY";',
  '  status: TicketStatus;',
  '  priority: TicketPriority;',
  '  ownerId: string | null;',
  '  createdAt: Date;',
  '  updatedAt: Date;',
  '}',
  '',
  'interface TicketRepository {',
  '  findById(id: string): Promise<Ticket | null>;',
  '  update(ticket: Ticket): Promise<Ticket>;',
  '}',
  '',
  'interface MetricsGateway {',
  '  increment(name: string, tags?: Record<string, string>): void;',
  '}',
  '',
  'const updateTicketSchema = z.object({',
  '  ticketId: z.string().min(5),',
  '  status: z.enum(["open", "in_progress", "resolved"]),',
  '  ownerId: z.string().min(3).nullable(),',
  '  actorId: z.string().min(3),',
  '});',
  '',
  'type UpdateTicketInput = z.infer<typeof updateTicketSchema>;',
  '',
  'class TicketNotFoundError extends Error {',
  '  constructor(ticketId: string) {',
  "    super(`Ticket ${ticketId} not found`);",
  "    this.name = 'TicketNotFoundError';",
  '  }',
  '}',
  '',
  'class TicketService {',
  '  constructor(',
  '    private readonly repository: TicketRepository,',
  '    private readonly metrics: MetricsGateway,',
  '  ) {}',
  '',
  '  async updateStatus(rawInput: UpdateTicketInput): Promise<Ticket> {',
  '    const input = updateTicketSchema.parse(rawInput);',
  '',
  '    const ticket = await this.repository.findById(input.ticketId);',
  '    if (!ticket) {',
  '      this.metrics.increment("ticket.update.not_found");',
  '      throw new TicketNotFoundError(input.ticketId);',
  '    }',
  '',
  '    const statusChanged = ticket.status !== input.status;',
  '',
  '    const updatedTicket: Ticket = {',
  '      ...ticket,',
  '      status: input.status,',
  '      ownerId: input.ownerId,',
  '      updatedAt: new Date(),',
  '    };',
  '',
  '    const persisted = await this.repository.update(updatedTicket);',
  '',
  '    this.metrics.increment("ticket.update.success", {',
  '      module: persisted.module,',
  '      status: persisted.status,',
  '      changed: String(statusChanged),',
  '      actorId: input.actorId,',
  '    });',
  '',
  '    return persisted;',
  '  }',
  '}',
  '',
  'export { TicketService, TicketNotFoundError, updateTicketSchema };',
];

const fullCode = `${codeSnippets.join('\n')}\n`;
const typedCode = ref('');
let typingTimeout: number | null = null;

const startTypingBackground = () => {
  let index = 0;
  const tick = () => {
    if (index < fullCode.length) {
      typedCode.value += fullCode[index];
      index += 1;
      const isLineBreak = fullCode[index - 1] === '\n';
      const delay = isLineBreak ? 130 : 58;
      typingTimeout = window.setTimeout(tick, delay);
      return;
    }

    typingTimeout = null;
  };

  tick();
};

onMounted(() => {
  window.addEventListener('pointermove', updatePointerGlow, { passive: true });
  startTypingBackground();
});

onUnmounted(() => {
  window.removeEventListener('pointermove', updatePointerGlow);
  if (typingTimeout !== null) {
    window.clearTimeout(typingTimeout);
  }
});
</script>

<template>
  <div class="scene">
    <div class="code-bg" aria-hidden="true">
      <pre>{{ typedCode }}<span class="cursor">|</span></pre>
    </div>
    <div class="app-shell">
      <Header />
      <Container>
        <RouterView />
      </Container>
      <Footer />
    </div>
  </div>
</template>

<style scoped>
.scene {
  position: relative;
  min-height: 100vh;
}

.app-shell {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.code-bg {
  position: absolute;
  inset: 0;
  z-index: 0;
  pointer-events: none;
  overflow: hidden;
  display: block;
  opacity: 0.22;
}

.code-bg pre {
  margin: 0;
  min-height: 100%;
  padding: 0.8rem 1.4rem;
  color: #7ed4ff;
  font-family: "JetBrains Mono", "Fira Code", "Consolas", monospace;
  font-size: clamp(0.74rem, 1.3vw, 0.95rem);
  line-height: 1.65;
  white-space: pre;
  word-break: break-word;
}

.cursor {
  animation: blink 0.8s step-end infinite;
}

@keyframes blink {
  50% {
    opacity: 0;
  }
}

@media (max-width: 900px) {
  .code-bg {
    opacity: 0.16;
  }
}

@media (prefers-reduced-motion: reduce) {
  .cursor {
    animation: none;
  }
}
</style>
