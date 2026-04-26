<template>
  <div id="app">
    <!-- 路由页面出口 -->
    <router-view></router-view>
  </div>
</template>

<script>
// 项目根组件
// 编写人：聂嘉瑶
export default {
  name: 'App'
};
</script>

<style>
/* 全局样式（自己调整过） */
body {
  background-color: #e8f5e9;
  margin: 0;
  padding: 0;
  font-family: "Microsoft YaHei", sans-serif; /* 改成微软雅黑 */
  color: #333; /* 字体深色更清晰 */
}

/* 全局按钮样式微调 */
button {
  border-radius: 6px; /* 按钮圆角 */
}

/* 全局输入框样式 */
input {
  border-radius: 6px;
  padding: 6px 10px;
}
</style>
