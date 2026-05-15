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
body {
  background-color: #f6f2a8;
  margin: 0;
  padding: 0;
  font-family: "Microsoft YaHei", sans-serif; 
  color: #333 ;
}
button {
  border-radius: 6px; 
}
.el-table__row:hover td {
  background-color: #fdfac4 !important;
}

input {
  border-radius: 6px;
  padding: 6px 10px;
}
</style>
