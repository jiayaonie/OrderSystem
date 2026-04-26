// 点餐系统项目入口文件
// 编写人：聂嘉瑶
import Vue from 'vue'
import App from './App.vue'
import router from './router'

// 引入 element-ui 组件库
import ElementUI from 'element-ui'
import 'element-ui/lib/theme-chalk/index.css'

// 引入全局样式
import '@/assets/css/style.css'

// 注册插件
Vue.use(ElementUI)

// 引入 axios 发送请求
import axios from 'axios'

// 设置后端请求基础路径
axios.defaults.baseURL = "http://localhost:8080"

// 响应拦截器：处理后端返回结果
axios.interceptors.response.use(function (resp) {
  let data = resp.data
  if (data.code === 444) {
    console.log("login_null")
  }
  return data
})

// 统一携带 token
axios.interceptors.request.use(function (req) {
  console.log(req.url)
  const token = localStorage.getItem("token")
  if (token) {
    req.headers['Authorization'] = token
  }
  return req;
}, function (error) {
  return Promise.reject(error);
});

// 挂载到 Vue 原型
Vue.prototype.$http = axios

Vue.config.productionTip = false

new Vue({
  router,
  render: h => h(App)
}).$mount('#app')
