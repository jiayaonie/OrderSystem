<template>
  <div class="tabs-wrapper">
    <el-tabs
      :tab-position="tabPosition"
      v-model="activeTab"
      class="tabs"
    >
      <el-tab-pane
        v-for="tab in tabs"
        :label="tab.label"
        :key="tab.index"
        :name="tab.index"
      >
        <div class="tab-content">
          <component :is="currentComponent" />
        </div>
      </el-tab-pane>
    </el-tabs>
  </div>
</template>

<script>
// 引入页面组件
import Test1 from './Test1.vue';

export default {
  data() {
    return {
      tabPosition: 'left',
      activeTab: 'Test1', 
      tabs: [
        { label: '推荐', index: 'Test1' },
        { label: '风味小吃', index: 'Test1' },
        { label: '特色小炒', index: 'Test1' },
        { label: '饭后甜点', index: 'Test1' },
        { label: '主食专区', index: 'Test1' },
        { label: '冰爽饮品', index: 'Test1' },
      ]
    };
  },
  computed: {
    currentComponent() {
      switch (this.activeTab) {
        case 'Test1':
          return Test1;
        default:
          return Test1; 
      }
    }
  },
  components: {
    Test1,
  }
};
</script>

<style scoped>
.tabs-wrapper {
  display: flex;
  height: 100vh;
}

.tabs {
  flex: 1;
  overflow: hidden;
}

.tab-content {
  padding: 20px;
  height: calc(100vh - 60px);
  overflow-y: auto;
}
</style>