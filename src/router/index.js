import Vue from 'vue'
import Router from 'vue-router'

// 前台
import Front from '@/views/Front.vue'
import Pay from '@/views/Pay.vue'
import Person from '@/views/Person.vue'

// 后台
import Foods from '@/views/Foods.vue'
import Order from '@/views/Order.vue'
import User from '@/views/User.vue'
import Chart from '@/views/Chart.vue'

// 后台布局
import MainLayout from '@/views/Manage.vue'

Vue.use(Router)

// 1. 先定义 router 变量（你原来缺少这个！）
const router = new Router({
    routes: [
        // 前台
        { path: '/', name: 'Front', component: Front },
        { path: '/pay', name: 'Pay', component: Pay },
        { path: '/person', name: 'Person', component: Person },

        // 后台布局
        {
            path: '/manage',
            component: MainLayout,
            children: [
                { path: 'foods', component: Foods },
                { path: 'order', component: Order },
                { path: 'user', component: User },
                { path: 'chart', component: Chart }
            ]
        },

        // 登录页
        { path: '/login', component: () => import('@/views/Login.vue') },
    ]
})

// 路由守卫：未登录不能进后台、个人中心
router.beforeEach((to, from, next) => {
  const token = localStorage.getItem('token')

  // 必须登录才能进
  const needLogin = [
    '/manage',
    '/manage/user',
    '/manage/foods',
    '/manage/order',
    '/manage/chart',
    '/person',
    '/pay'
  ]

  if (needLogin.includes(to.path) && !token) {
    alert('请先登录！')
    next('/login')
  } else {
    next()
  }
})

// 最后导出 router
export default router