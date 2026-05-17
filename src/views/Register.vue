<!--
 * 用户注册页面
-->
<template>
  <div class="register-index">
    <div class="register-window-index">
      <div class="title">
        <b><img src="../assets/logo.png" style="width: 40px; position: relative; top: 13px; right: 6px">
          <span style="color: #e75c09">用户注册</span>
        </b>
        <p style="font-size:14px; color:#999; margin:5px 0 0 0;">Campus Food Ordering System</p>
        <p style="font-size:13px; color:#e75c09; margin:3px 0 0 0;">便捷点餐 · 美味直达 · 用心服务</p>
      </div>

      <div style="margin-top: 20px">
        <el-form label-width="70px" @submit.native.prevent="onSubmit">
          <!-- 角色选择 -->
          <el-form-item label="角色">
            <el-select v-model="user.role" placeholder="请选择角色" style="width:100%">
              <el-option label="学生" value="student"></el-option>
              <el-option label="教师" value="teacher"></el-option>
              <el-option label="食堂员工" value="staff"></el-option>
            </el-select>
          </el-form-item>

          <!-- 用户名 -->
          <el-form-item label="用户名">
            <el-input v-model.trim="user.username" placeholder="请输入用户名"></el-input>
          </el-form-item>

          <!-- 密码 -->
          <el-form-item label="密码">
            <el-input v-model.trim="user.password" show-password placeholder="请输入密码"></el-input>
          </el-form-item>

          <!-- 确认密码 -->
          <el-form-item label="确认密码">
            <el-input v-model.trim="user.confirmPassword" show-password placeholder="请确认密码"></el-input>
          </el-form-item>

          <!-- 按钮 -->
          <el-form-item style="display:flex; justify-content: center; gap: 12px; margin-top:20px">
            <el-button type="success" @click="onSubmit">注册</el-button>
            <el-button @click="$router.push('/login')">返回登录</el-button>
          </el-form-item>
        </el-form>
      </div>
    </div>

    <!-- 底部版权 -->
    <div class="footer-copyright">
      <span>© 2026 校园点餐系统 · Campus Food Ordering System By Group 27</span>
    </div>
  </div>
</template>

<script>
export default {
  name: "Register",
  data() {
    return {
      user: {
        username: "",
        password: "",
        confirmPassword: "",
        role: "student"
      }
    };
  },
  methods: {
    async onSubmit() {
      // 非空校验
      if (!this.user.username || !this.user.password || !this.user.confirmPassword) {
        this.$message.error("信息不能为空");
        return;
      }
      // 密码长度
      if (this.user.password.length < 6) {
        this.$message.warning("密码长度不能少于6位");
        return;
      }
      // 两次密码一致
      if (this.user.password !== this.user.confirmPassword) {
        this.$message.error("两次密码不一致");
        return;
      }

      try {
        let submitData = {
          username: this.user.username,
          password: this.user.password,
          role: this.user.role
        };
        let res = await this.$http.post('http://localhost:8080/register', submitData);

        if (res.data.code === 200) {
          this.$message.success("注册成功！");
          this.$router.push("/login");
        } else {
          this.$message.error(res.data.msg);
        }

      } catch (e) {
        console.error(e)
        this.$message.error("网络异常或服务未启动");
      }
    }
  }
};
</script>

<style scoped>
.register-index {
  width: 100%;
  height: 100vh;
  background-color: #f6f2a8;
  background-image: url("@/assets/img/login_back.png");
  background-repeat: no-repeat;
  background-size: 100% 100%;
  position: relative;
}

.register-window-index {
  padding: 30px;
  width: 580px;
  background: #fdfac4;
  position: absolute;
  left: 50%;
  top: 50%;
  transform: translate(-50%, -50%);
  border-radius: 10px;
  box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
  z-index: 99;
}

.title {
  text-align: center;
  margin: 0 auto 20px;
  font-size: 25px;
}

.footer-copyright {
  position: absolute;
  bottom: 15px;
  width: 100%;
  text-align: center;
  font-size: 12px;
  color: #666;
  z-index: 9;
}

.el-button--success {
  background-color: #f6f2a8 !important;
  border-color: #f6f2a8 !important;
  color: #333 !important;
}
.el-button--success:hover {
  background-color: #f0ec95 !important;
  border-color: #f0ec95 !important;
}
</style>