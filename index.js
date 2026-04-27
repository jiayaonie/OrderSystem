import Vue from 'vue'
import VueRouter from 'vue-router'

Vue.use(VueRouter)

const routes = [
  { path: '/', redirect: '/goods' },
  { path: '/goods', component: () => import('@/views/Goods.vue') },
  { path: '/inbound', component: () => import('@/views/Inbound.vue') },
  { path: '/outbound', component: () => import('@/views/Outbound.vue') },
  { path: '/stock', component: () => import('@/views/Stock.vue') },
  { path: '/report', component: () => import('@/views/Report.vue') }
]

const router = new VueRouter({ routes })

export default router