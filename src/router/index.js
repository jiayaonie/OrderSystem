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

// 定义 router 变量
const router = new Router({
    routes: [
        // 前台
        { 
          path: '/', 
          name: 'Front', 
          component: Front,
          meta: { title: '校园点餐系统-首页' }
        },
        { 
          path: '/pay', 
          name: 'Pay', 
          component: Pay,
          meta: { title: '校园点餐系统-支付页面' }
        },
        { 
          path: '/person', 
          name: 'Person', 
          component: Person,
          meta: { title: '校园点餐系统-个人中心' }
        },

        // 后台布局
        {
            path: '/manage',
            component: MainLayout,
            meta: { title: '校园点餐系统-后台管理' },
            children: [
                { 
                  path: 'foods', 
                  component: Foods,
                  meta: { title: '后台-菜品管理' }
                },
                { 
                  path: 'order', 
                  component: Order,
                  meta: { title: '后台-订单管理' }
                },
                { 
                  path: 'user', 
                  component: User,
                  meta: { title: '后台-用户管理' }
                },
                { 
                  path: 'chart', 
                  component: Chart,
                  meta: { title: '后台-数据统计' }
                }
            ]
        },

        // 登录页
        { 
          path: '/login', 
          component: () => import('@/views/Login.vue'),
          meta: { title: '校园点餐系统-登录' }
        },
    ]
})

// 路由守卫：未登录不能进后台、个人中心
router.beforeEach((to, from, next) => {
  if (to.meta.title) {
    document.title = to.meta.title
  }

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