<template>
  <!-- 外层容器-->
  <div class="pay-container">
    <!-- 支付卡片-->
    <div class="pay-card">
      <h3 class="pay-title">订单支付</h3>
      
      <!-- 订单信息表格 -->
      <table class="order-table">
        <tr>
          <th>订单号</th>
          <td>{{ orderNo }}</td>
        </tr>
        <tr>
          <th>支付金额</th>
          <td class="price-text">¥{{ money }}</td>
        </tr>
      </table>

      <hr class="divider" />

      <div class="pay-type">
        <span>选择支付方式：</span>
      </div>
      <br />

      <!-- 微信支付图标 -->
      <img
        src="@/assets/img/微信支付.png"
        class="pay-icon"
        @click="showQr = true"
        title="微信支付"
      />

      <!-- 二维码弹窗 -->
      <div
        v-if="showQr"
        class="mask"
        @click.self="showQr = false"
      >
        <div class="qr-card">
          <h4>微信扫码支付</h4>
          <p>订单号：{{ orderNo }}</p>
          <p>金额：¥{{ money }} 元</p>
          <img
            src="@/assets/img/qr-code.jpg"
            class="qr-img"
          />
          <el-button
            type="primary"
            class="confirm-btn"
            @click="paySuccess"
          >
            我已扫码付款
          </el-button>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: "Pay",
  data() {
    return {
      money: "",
      orderNo: "",
      showQr: false
    };
  },
  created() {
    this.money = this.$route.query.money 
      ? parseFloat(this.$route.query.money).toFixed(2) 
      : "0.00";
    this.orderNo = this.$route.query.orderNo || "暂无订单号";
  },
  methods: {
    paySuccess() {
      this.showQr = false;
      this.$message.success(`支付成功！金额：¥${this.money} 元`);
      // 延迟跳转，提升体验
      setTimeout(() => {
        this.$router.replace("/orderlist");
      }, 1500);
    }
  }
};
</script>

<style scoped>
/* 全局背景：暖黄色 */
.pay-container {
  background: #f6f2a8;
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
}

/* 支付卡片：统一圆角+白色背景+阴影 */
.pay-card {
  width: 50%;
  min-width: 400px;
  background-color: white;
  text-align: center;
  padding: 30px;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

/* 标题：橙黄色 */
.pay-title {
  color: #e75c09;
  margin: 0 0 20px;
  font-size: 20px;
}

/* 订单表格 */
.order-table {
  margin: 20px auto;
}
.order-table tr {
  line-height: 40px;
}
.order-table th {
  text-align: right;
  padding-right: 10px;
}
.order-table td {
  text-align: left;
  padding-left: 10px;
}

/* 金额文字：优化配色 */
.price-text {
  color: #e75c09;
  font-weight: bold;
}

/* 分隔线 */
.divider {
  width: 80%;
  margin: 20px auto;
  border: none;
  border-top: 1px solid #eee;
}

/* 支付方式文字 */
.pay-type {
  color: #333;
  font-size: 14px;
}

/* 支付图标 */
.pay-icon {
  width: 50px;
  height: 50px;
  cursor: pointer;
  transition: all 0.2s;
}
.pay-icon:hover {
  transform: scale(1.1);
}

/* 遮罩层 */
.mask {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0,0,0,0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 999;
}

/* 二维码卡片 */
.qr-card {
  background: white;
  padding: 20px;
  border-radius: 10px;
  text-align: center;
  min-width: 300px;
}
.qr-card h4 {
  color: #e75c09;
  margin: 0 0 10px;
}
.qr-card p {
  margin: 5px 0;
  color: #666;
}

/* 二维码图片 */
.qr-img {
  width: 200px;
  height: 200px;
  margin: 10px 0;
  border-radius: 8px;
}

/* 确认按钮 */
.confirm-btn {
  margin-top: 10px;
  background-color: #e75c09;
  border-color: #e75c09;
}
</style>