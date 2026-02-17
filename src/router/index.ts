import { createRouter, createWebHistory } from "vue-router";

import Home from "../pages/home/index.vue";
import Projetos from "../../src/pages/projetos/index.vue";
import Contato from "../../src/pages/contato/index.vue";
import User from "../../src/pages/user/index.vue";

const routes = [
  {
    path: "/",
    name: "home",
    component: Home,
  },
  {
    path: "/projetos",
    name: "projetos",
    component: Projetos,
  },
  {
    path: "/contato",
    name: "contato",
    component: Contato,
  },
  {
    path: "/user",
    name: "user",
    component: User,
  },
];

const router = createRouter({
  history: createWebHistory(),
  routes: routes,
});

export default router;
