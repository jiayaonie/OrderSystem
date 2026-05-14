import axios from 'axios';
import { Message, MessageBox } from 'element-ui';

const service = axios.create({
  timeout: 10000
});

// 请求拦截：自动加token
service.interceptors.request.use(
  config => {
    const token = localStorage.getItem('token');
    if (token) {
      config.headers['Authorization'] = 'Bearer ' + token;
    }
    return config;
  },
  error => {
    return Promise.reject(error);
  }
);

// 响应拦截：统一处理错误
service.interceptors.response.use(
  response => {
    const res = response.data;
    if (res.code !== 200) {
      Message.error(res.msg || '操作失败');
      return Promise.reject(res);
    }
    return res;
  },
  error => {
    if (error.response?.status === 401) {
      MessageBox.confirm('登录已过期，请重新登录', '提示', {
        type: 'warning'
      }).then(() => {
        localStorage.removeItem('token');
        location.href = '/#/login';
      });
    } else {
      Message.error('服务器异常，请稍后重试');
    }
    return Promise.reject(error);
  }
);

export default service;