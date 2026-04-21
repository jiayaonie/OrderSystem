<template>
  <div id="app">
    <el-container style="height: 100vh">
      <!-- 侧边栏菜单 -->
      <el-aside width="200px" style="background-color: white">
        <el-menu
          router
          default-active="/goods"
          class="el-menu-vertical-demo"
        >
          <el-menu-item index="/goods">商品管理</el-menu-item>
          <el-menu-item index="/inbound">入库管理</el-menu-item>
          <el-menu-item index="/outbound">出库管理</el-menu-item>
          <el-menu-item index="/stock">库存查询</el-menu-item>
          <el-menu-item index="/report">数据统计</el-menu-item>
        </el-menu>
      </el-aside>

      <!-- 主内容区 -->
      <el-container>
        <el-header style="text-align: right; font-size: 16px; background: #fff; border-bottom: 1px solid #eee;">
          仓库管理系统
        </el-header>
        <el-main>
          <router-view />
        </el-main>
      </el-container>
    </el-container>
  </div>
</template>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}
</style>
