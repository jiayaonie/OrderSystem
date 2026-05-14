<template>
  <div v-if="visible" class="loading-mask">
    <div class="loading-box">
      <i class="el-icon-loading loading-icon"></i>
      <p class="loading-text">{{ text }}</p>
    </div>
  </div>
</template>

<script>
export default {
  name: "Loading",
  props: {
    visible: {
      type: Boolean,
      default: false
    },
    text: {
      type: String,
      default: "加载中..."
    }
  }
};
</script>

<style scoped>
.loading-mask {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 0;
  height: 100%;
  background: rgba(255,255,255,0.6);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 9999;
}
.loading-box {
  text-align: center;
}
.loading-icon {
  font-size: 40px;
  color: #e75c09;
}
.loading-text {
  margin-top: 10px;
  color: #666;
}
</style>