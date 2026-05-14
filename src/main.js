// 点餐系统项目入口文件
// 编写人：聂嘉瑶
import Vue from 'vue'
import request from './utils/request'
Vue.prototype.$http = request
import App from './App.vue'
import router from './router'

// 引入 element-ui 组件库
import ElementUI from 'element-ui'
import 'element-ui/lib/theme-chalk/index.css'

import '@/assets/css/style.css'

// 注册插件
Vue.use(ElementUI)

// 引入 axios 发送请求
import axios from 'axios'

// 设置后端请求基础路径
axios.defaults.baseURL = "http://localhost:8080"
// 请求超时配置（10秒没响应就报错）
axios.defaults.timeout = 10000

// 响应拦截器：处理后端返回结果（补全错误处理+Token失效跳转）
axios.interceptors.response.use(
  function (resp) {
    let data = resp.data
    if (data.code === 444) {
      // 原代码只打印日志 → 改为：提示用户+清token+跳登录
      ElementUI.Message.warning('登录状态失效，请重新登录');
      localStorage.removeItem("token"); // 清除无效token
      router.push('/login'); // 跳转到登录页
    }
    return data
  },
  // 响应失败的处理（网络错误/后端报错）
  function (error) {
    // 友好提示错误信息
    const errMsg = error.response 
      ? `请求失败：${error.response.status} - ${error.response.data?.msg || '服务器错误'}`
      : '网络异常，请检查网络连接';
    ElementUI.Message.error(errMsg);
    return Promise.reject(error);
  }
)

// 统一携带 token（优化：删无用日志+Token加Bearer前缀）
axios.interceptors.request.use(
  function (req) {
    // 移除：console.log(req.url) // 无用的调试日志，生产环境要删
    const token = localStorage.getItem("token")
    if (token) {
      req.headers['Authorization'] = `Bearer ${token}`;
    }
    return req;
  },
  function (error) {
    // 新增：请求发送失败的友好提示
    ElementUI.Message.error('请求发送失败，请检查网络');
    return Promise.reject(error);
  }
);

// 挂载到 Vue 原型
Vue.prototype.$http = axios

Vue.config.productionTip = false

new Vue({
  router,
  render: h => h(App)
}).$mount('#app')