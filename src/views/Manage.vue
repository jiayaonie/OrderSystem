<template>
  <div class="manage-container">
    <!-- 左侧菜单 -->
    <Aside style="width:200px;" />
    <!-- 右侧主体区域 -->
    <div class="main-content">
      <Header style="height:60px; padding:0 20px; border-bottom:1px solid #eee;" />
      <div class="content-wrapper">
        <router-view />
      </div>
    </div>
  </div>
</template>

<script>
import Aside from '@/components/Aside.vue'
import Header from '@/components/Header.vue'

export default {
  name: "Manage",
  components: { Aside, Header }
}
</script>

<style scoped>
/* 全局布局容器 */
.manage-container {
  display: flex;
  height: 100vh;
  overflow: hidden; 
}

/* 右侧主体区域*/
.main-content {
  flex: 1;
  display:flex;
  flex-direction:column;
  height: 100vh;
  overflow: hidden;
}

/* 内容包裹层 */
.content-wrapper {
  flex:1;
  padding:20px;
  overflow:auto; 
  background: #f6f2a8; 
  scrollbar-width: thin;
}

.content-wrapper::-webkit-scrollbar {
  width: 6px;
  height: 6px;
}
.content-wrapper::-webkit-scrollbar-thumb {
  border-radius: 3px;
  background-color: rgba(0,0,0,0.2);
}
.content-wrapper::-webkit-scrollbar-track {
  background-color: transparent;
}
</style>