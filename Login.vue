<!--
 * 用户登录页
-->
<template>
  <div class="login-index" :style="backgroundDiv">

    <div class="login-window-index">

      <div class="title">
        <b><img src="../assets/logo.png" style="width: 40px;position: relative; top: 13px;right: 6px">
          <span style="color: #e75c09">请登录校园点餐系统</span>
        </b>
        <p style="font-size:14px;color:#999;margin:5px 0 0 0;">Campus Food Ordering System</p>
        <p style="font-size:13px;color:#e75c09;margin:3px 0 0 0;">便捷点餐 · 美味直达 · 用心服务</p>
      </div>

      <div style="margin-top: 20px">
        <el-form label-width="70px" @submit.native.prevent="onSubmit">
          <!-- 角色选择 -->
          <el-form-item label="角色">
            <el-select v-model="user.role" placeholder="请选择角色" style="width:100%">
              <el-option label="学生" value="student"></el-option>
              <el-option label="教师" value="teacher"></el-option>
              <el-option label="管理员" value="admin"></el-option>
              <el-option label="食堂员工" value="staff"></el-option>
            </el-select>
          </el-form-item>

          <!-- 用户名 -->
          <el-form-item label="用户名">
            <el-input v-model.trim="user.username" placeholder="请输入用户名"></el-input>
          </el-form-item>

          <!-- 密码 -->
          <el-form-item label="密码" style="margin-top:20px">
            <el-input v-model.trim="user.password" show-password placeholder="请输入密码"></el-input>
          </el-form-item>

          <!-- 验证码 -->
          <el-form-item label="验证码">
            <div style="display:flex;gap:10px;">
              <el-input v-model.trim="captchaInput" placeholder="请输入验证码" style="flex:1"></el-input>
              <div style="width:120px;height:40px;border:1px solid #ddd;display:flex;align-items:center;justify-content:center;background:#fef9e7;cursor:pointer" @click="refreshCaptcha">
                <span>{{ captchaCode }}</span>
              </div>
            </div>
          </el-form-item>

          <!-- 记住密码 + 忘记密码 -->
          <el-form-item style="padding:0;margin:0 0 15px 75px;">
            <div class="flex-row">
              <el-checkbox v-model="rememberMe">记住密码</el-checkbox>
              <el-button type="text" style="color:#e75c09;padding:0" @click="handleForgotPassword">忘记密码?</el-button>
            </div>
          </el-form-item>

          <!-- 按钮 -->
          <el-form-item style="display:flex; justify-content: center; gap: 12px; margin-top:10px">
            <el-button type="success" @click="onSubmit">登录</el-button>
            <el-button @click="$router.push('/register')">注册</el-button>
          </el-form-item>
        </el-form>
      </div>
    </div>
    <!-- 底部版权信息 -->
    <div class="footer-copyright">
      <span>© 2026 校园点餐系统 · Campus Food Ordering System By Group 27</span>
    </div>
  </div>
</template>

<script>
export default {
  name: "Login",
  data() {
    return {
      to: "/",
      user: { username: "", password: "", role: "student" },
      captchaInput: "",
      captchaCode: "",
      rememberMe: false,
      backgroundDiv: {
        backgroundImage: "url(" + require("../assets/img/login_back.png") + ")",
        backgroundRepeat: "no-repeat",
        backgroundSize: "100% 100%",
      },
    };
  },
  created() {
    this.createCaptcha();
    this.loadUser();
  },
  methods: {
    // 生成验证码
    createCaptcha() {
      let arr = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ";
      let code = "";
      for (let i = 0; i < 4; i++) {
        code += arr.charAt(Math.floor(Math.random() * arr.length));
      }
      this.captchaCode = code;
    },
    // 刷新验证码
    refreshCaptcha() {
      this.captchaInput = "";
      this.createCaptcha();
    },
    // 记住密码加载
    loadUser() {
      let user = localStorage.getItem("user");
      if (user) {
        this.user = JSON.parse(user);
        this.rememberMe = true;
      }
    },
    // 忘记密码
    handleForgotPassword() {
      this.$message.info("忘记密码请联系管理员重置！");
    },
    // 登录
    async onSubmit() {
      if (!this.user.username) {
        this.$message.warning("请输入用户名");
        return false;
      }
      if (!this.user.password) {
        this.$message.warning("请输入密码");
        return false;
      }
      if (this.user.password.length < 4) {
        this.$message.warning("密码长度不能少于6位");
        return false;
      }
      if (!this.captchaInput) {
        this.$message.warning("请输入验证码");
        return false;
      }
      if (this.captchaInput.toUpperCase() !== this.captchaCode.toUpperCase()) {
        this.$message.error("验证码错误，请重新输入");
        this.refreshCaptcha();
        return false;
      }

      try {
        let res = await this.$http.post("/login", this.user);
        if (res.code === 200) {
          this.$message.success("登录成功");
          localStorage.setItem("token", res.data);
          if (this.rememberMe) {
            localStorage.setItem("user", JSON.stringify(this.user));
          } else {
            localStorage.removeItem("user");
          }
          this.$router.push("/");
        } else {
          this.$message.error("登录失败，账号或密码错误");
          this.refreshCaptcha();
        }
      } catch (e) {
        this.$message.error("网络异常，请稍后重试");
      }
    },
  },
};
</script>

<style scoped>
.login-index {
  background: #f6f2a8;
  background-image: url("@/assets/img/login_back.png");
  height: 100vh;
  position: relative;
}

.login-window-index {
  padding: 20px;
  width: 580px;
  height: 480px;
  background: #fdfac4;
  position: absolute;
  left: 50%;
  top: 50%;
  transform: translate(-50%, -50%);
  border-radius: 10px;
  box-shadow: 0 0 15px rgba(0,0,0,0.1);
}

.title {
  text-align: center;
  margin: 10px auto 20px;
  font-size: 25px;
}

.el-button--success {
  background-color: #f6f2a8;
  border-color: #f6f2a8;
  color: #333;
}
.el-button--success:hover {
  background-color: #f0ec95;
  border-color: #f0ec95;
}

.flex-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  width: 100%;
}

.footer-copyright {
  position: absolute;
  bottom: 15px;
  width: 100%;
  text-align: center;
  font-size: 12px;
  color: #666;
}
</style>
