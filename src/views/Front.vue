<template>
  <div class="container">
    <!-- 顶部 -->
    <div class="header">
      <h2>校园点餐系统</h2>
      <div class="header-right">
        <span class="welcome-text">欢迎，{{ username }}</span>
        <el-button type="primary" size="mini" @click="$router.push('/manage')">后台管理</el-button>
        <el-button type="danger" size="mini" @click="logout">退出登录</el-button>
      </div>
    </div>

    <div class="main-box">
      <!-- 左侧分类 -->
      <div class="left-nav">
        <el-menu mode="vertical" @select="handleMenuClick">
          <el-menu-item index="recommend">推荐</el-menu-item>
          <el-menu-item index="snack">风味小吃</el-menu-item>
          <el-menu-item index="meal">特色小炒</el-menu-item>
          <el-menu-item index="dessert">饭后甜点</el-menu-item>
          <el-menu-item index="rice">主食专区</el-menu-item>
          <el-menu-item index="drink">冰爽饮品</el-menu-item>
        </el-menu>
      </div>

      <!-- 右侧菜品 -->
      <div class="right-content">
        <div class="search-box">
          <el-input placeholder="搜索菜品" style="width:300px" v-model="searchText" @input="doSearch"></el-input>
          <el-button type="success" @click="openCart">购物车 ({{cart.length > 0 ? cart.reduce((t,v)=>t+v.num,0) : 0}})</el-button>
        </div>

        <div class="food-list">
          <div class="food-item" v-for="(item,idx) in showList" :key="idx">
            <div class="img-box">
              <img :src="item.img" alt="菜品">
            </div>
            <div class="name">{{item.dishesName}}</div>
            <div class="price">¥{{item.price}}</div>
            <div class="count-control">
              <el-button size="mini" type="default" @click="decreaseCount(item)" :disabled="item.count <= 1">-</el-button>
              <span>{{item.count || 1}}</span>
              <el-button size="mini" type="default" @click="increaseCount(item)">+</el-button>
            </div>
            <el-button size="small" type="success" @click="addCart(item)">加入购物车</el-button>
          </div>
        </div>
      </div>
    </div>

    <!-- 购物车抽屉 -->
    <el-drawer title="我的购物车" :visible.sync="showCart" direction="rtl" size="350">
      <div v-if="cart.length === 0">购物车为空</div>
      <div v-else>
        <div class="cart-item" v-for="(item,idx) in cart" :key="idx">
          <span>{{item.dishesName}}</span>
          <div class="cart-count">
            <el-button type="text" size="mini" @click="changeCartCount(idx, -1)" :disabled="item.num <= 1">-</el-button>
            <span>x{{item.num}}</span>
            <el-button type="text" size="mini" @click="changeCartCount(idx, 1)">+</el-button>
          </div>
          <span>¥{{item.price * item.num}}</span>
          <el-button type="text" danger size="mini" @click="delCart(idx)">删除</el-button>
        </div>
        <div style="margin-top:20px;font-weight:bold">总计：¥{{totalPrice}}</div>
        <el-button type="primary" style="width:100%;margin-top:15px" @click="goToPayPage">去结算支付</el-button>
      </div>
    </el-drawer>

    <!-- 底部版权 -->
    <div class="footer">
      © 2026 校园点餐系统 · Campus Food Ordering System By Group 27
    </div>
  </div>
</template>

<script>
export default {
  name: "Front",
  data() {
    return {
      username: "点餐用户",
      searchText: "",
      showCart: false,
      cart: [],
      allFoods: [],
      foodList: {
        recommend: [
          { dishesName: "咖喱鱼蛋", price: 12, img: require("@/assets/img/菜品1.jpg"), count: 1 },
          { dishesName: "菠萝咕咾肉", price: 18, img: require("@/assets/img/菜品2.jpg"), count: 1 },
          { dishesName: "汉堡", price: 15, img: require("@/assets/img/菜品3.jpg"), count: 1 }
        ],
        snack: [
          { dishesName: "烤肠", price: 4, img: require("@/assets/img/菜品4.jpg"), count: 1 },
          { dishesName: "炸鸡", price: 13, img: require("@/assets/img/菜品5.jpg"), count: 1 },
          { dishesName: "薯条", price: 8, img: require("@/assets/img/菜品6.jpg"), count: 1 }
        ],
        meal: [
          { dishesName: "番茄炒蛋", price: 9, img: require("@/assets/img/菜品7.jpg"), count: 1 },
          { dishesName: "青椒肉丝", price: 14, img: require("@/assets/img/菜品8.jpg"), count: 1 },
          { dishesName: "麻婆豆腐", price: 10, img: require("@/assets/img/菜品9.jpg"), count: 1 }
        ],
        dessert: [
          { dishesName: "冰豆花", price: 6, img: require("@/assets/img/菜品10.jpg"), count: 1 },
          { dishesName: "圣代", price: 8, img: require("@/assets/img/菜品11.jpg"), count: 1 },
          { dishesName: "布丁", price: 7, img: require("@/assets/img/菜品12.jpg"), count: 1 }
        ],
        rice: [
          { dishesName: "炒刀削", price: 13, img:require("@/assets/img/菜品13.jpg"), count: 1 },
          { dishesName: "炒米粉", price: 12, img: require("@/assets/img/菜品14.jpg"), count: 1 },
          { dishesName: "煲仔饭", price: 16, img: require("@/assets/img/菜品15.jpg"), count: 1 }
        ],
        drink: [
          { dishesName: "可乐", price: 3, img: require("@/assets/img/菜品16.jpg"), count: 1 },
          { dishesName: "矿泉水", price: 2, img: require("@/assets/img/菜品17.jpg"), count: 1 },
          { dishesName: "奶茶", price: 10,  img: require("@/assets/img/菜品18.jpg"), count: 1 }
        ]
      },
      showList: []
    };
  },
  mounted() {
    this.showList = this.foodList.recommend;
    this.allFoods = [
      ...this.foodList.recommend,
      ...this.foodList.snack,
      ...this.foodList.meal,
      ...this.foodList.dessert,
      ...this.foodList.rice,
      ...this.foodList.drink
    ];
  },
  computed: {
    totalPrice() {
      return this.cart.reduce((t, v) => t + v.price * v.num, 0);
    }
  },
  methods: {
    handleMenuClick(index) {
      this.searchText = "";
      this.showList = this.foodList[index];
    },
    logout() {
      localStorage.clear();
      this.$router.push("/login");
    },
    doSearch() {
      if (!this.searchText) {
        this.showList = this.foodList.recommend;
        return;
      }
      this.showList = this.allFoods.filter(item =>
          item.dishesName.includes(this.searchText)
      );
    },
    decreaseCount(item) {
      if (item.count > 1) {
        item.count--;
      }
    },
    increaseCount(item) {
      item.count++;
    },
    addCart(item) {
      let has = this.cart.find(v => v.dishesName === item.dishesName);
      if (has) {
        has.num += item.count;
      } else {
        this.cart.push({ ...item, num: item.count });
      }
      item.count = 1;
      this.$message.success("加入购物车成功");
    },
    openCart() {
      this.showCart = true;
    },
    changeCartCount(idx, num) {
      let item = this.cart[idx];
      item.num += num;
      if (item.num < 1) {
        this.delCart(idx);
      }
    },
    delCart(idx) {
      this.cart.splice(idx, 1);
    },
    goToPayPage() {
      let orderNo = "DD" + new Date().getTime();
      this.$router.push({ path: "/pay", query: { money: this.totalPrice, orderNo } });
      this.cart = [];
      this.showCart = false;
    }
  }
};
</script>

<style scoped>
.container { background: #f6f2a8; min-height: 100vh; }
.header { display: flex; justify-content: space-between; align-items: center; padding: 18px 30px; background: #fdfac4; margin: 10px; border-radius: 8px; }
.header h2 { color: #e75c09; margin: 0; }
.header-right { display: flex; align-items: center; gap: 15px; }
.welcome-text { font-size: 16px; color: #333; }
.main-box { display: flex; padding: 10px; }
.left-nav { width: 140px; background: #fff; border-radius: 8px; margin-right: 20px; }
.right-content { flex: 1; background: #fdfac4; border-radius: 8px; padding: 20px; }
.search-box { display: flex; gap: 15px; margin-bottom: 20px; }
.food-list { display: flex; flex-wrap: wrap; gap: 20px; }

/* 卡片基础样式 + 悬浮动画 */
.food-item {
  width: 220px;
  background: #fff;
  border-radius: 8px;
  text-align: center;
  overflow: hidden;
  padding-bottom: 10px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}
.food-item:hover {
  transform: translateY(-6px);
  box-shadow: 0 12px 24px rgba(0,0,0,0.15);
}

/* 图片动画 */
.img-box img {
  width: 100%;
  height: 140px;
  object-fit: cover;
  transition: transform 0.4s ease;
}
.food-item:hover .img-box img {
  transform: scale(1.08);
}

.name { margin: 8px 0; font-weight: bold; }
.price { color: #e75c09; font-weight: bold; margin-bottom: 8px; }
.count-control { display: flex; justify-content: center; align-items: center; gap: 8px; margin-bottom: 8px; }
.cart-item { display:flex;justify-content:space-between;padding:10px;border-bottom:1px solid #eee; align-items: center; }
.cart-count { display: flex; align-items: center; gap: 5px; }
.footer { text-align: center; padding: 20px; background: #fdfac4; margin-top: 20px; font-size: 14px; color: #666; border-radius: 8px; }
</style>