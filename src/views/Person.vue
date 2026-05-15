<!--
 * 个人信息修改页面
-->
<template>
  <!-- 外层容器-->
  <div class="person-container">
    <el-card class="card">
      <!-- 标题-->
      <div class="title"><b>修改个人信息</b></div>

      <el-form label-width="60px">
        <el-form-item label="头像">
          <el-upload class="avatar-uploader" :action="'/avatar'" :headers="headers" :show-file-list="false"
                     :on-success="handleAvatarSuccess" :on-error="handleAvatarError">
            <img v-if="form.avatarUrl" :src="form.avatarUrl" class="avatar">
            <i v-else class="el-icon-plus avatar-uploader-icon"></i>
          </el-upload>
        </el-form-item>

        <el-form-item label="用户名">
          <el-input v-model="form.username" autocomplete="off" :disabled="!editable"></el-input>
        </el-form-item>
        <el-form-item label="性别">
          <el-select v-model="form.gender" placeholder="请选择性别" :disabled="!editable">
            <el-option label="男" value="male"></el-option>
            <el-option label="女" value="female"></el-option>
            <el-option label="其他" value="other"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="电话">
          <el-input v-model="form.phone" autocomplete="off" :disabled="!editable"></el-input>
        </el-form-item>
        <el-form-item label="地址">
          <el-input v-model="form.address" autocomplete="off" :disabled="!editable"></el-input>
        </el-form-item>
        
        <el-divider content-position="left">修改密码</el-divider>

        <el-form-item label="原密码">
          <el-input v-model="pwdForm.oldPwd" type="password" placeholder="请输入原密码" :disabled="!editable"></el-input>
        </el-form-item>
        <el-form-item label="新密码">
          <el-input v-model="pwdForm.newPwd" type="password" placeholder="请输入新密码" :disabled="!editable"></el-input>
        </el-form-item>
        <el-form-item label="确认新密码">
          <el-input v-model="pwdForm.confirmPwd" type="password" placeholder="再次输入新密码" :disabled="!editable"></el-input>
        </el-form-item>
        
        <!-- 按钮-->
        <div class="btn-group">
          <el-button type="primary" @click="save">确 定</el-button>
          <el-button type="primary" @click="edit">编辑</el-button>
          <el-button type="primary" @click="goback">回到上一页</el-button>
        </div>
      </el-form>
    </el-card>
  </div>
</template>

<script>
export default {
  name: "Person",
  data() {
    return {
      form: {
        username: '',
        avatarUrl: '',
        gender: '',
        phone: '',
        address: ''
      },
      pwdForm: {
        oldPwd: '',
        newPwd: '',
        confirmPwd: ''
      },
      headers: {
        'Authorization': 'Bearer ' + localStorage.getItem('token') 
      },
      editable: true 
    };
  },
  methods: {
    goback() {
      this.$router.go(-1)
    },
    handleAvatarSuccess(response) {
      this.form.avatarUrl = response.data.avatarUrl || response.data.avatar;
      this.$message.success('头像上传成功');
    },
    handleAvatarError() {
      this.$message.error('头像上传失败');
    },
    edit() {
      this.editable = !this.editable;
      this.$message.info(this.editable ? '已进入编辑模式' : '已退出编辑模式');
    },
    save() {
      if (!this.editable) {
        return this.$message.warning('请先点击编辑按钮修改信息');
      }

      if (this.pwdForm.newPwd) {
        if (this.pwdForm.newPwd !== this.pwdForm.confirmPwd) {
          return this.$message.error("两次密码不一致");
        }
        if (this.pwdForm.newPwd.length < 6) {
          return this.$message.warning("密码不能少于6位");
        }
      }

      this.$message.success("信息保存成功");
      this.editable = false;
    },
    async begin() {
      try {
        let res = await this.$http.get('/user/token')
        if (res.code === 200) {
          this.form = res.data
          this.form.username = res.data.username;
          this.form.avatarUrl = res.data.avatar;
          this.form.gender = res.data.sex;
          this.form.phone = res.data.phone;
          this.form.address = res.data.address;
          this.editable = false;
        }
      } catch (error) {
        this.$message.error('获取个人信息失败，请重试');
      }
    }
  },
  created() {
    this.begin();
  }
};
</script>

<style scoped>
/* 全局统一*/
.person-container {
  background: #f6f2a8;
  min-height: 100vh;
  padding: 20px 0;
}

/* 卡片样式 */
.card {
  width: 500px;
  margin: 80px auto;
  padding: 30px;
  border-radius: 8px;
  box-shadow: 0 2px 12px rgba(0,0,0,0.08);
  background: #fdfac4;
  border: none;
}

/* 标题主题色 */
.title {
  text-align: center;
  margin-bottom: 30px;
  font-size: 18px;
  color: #e75c09;
}

/* 头像上传 */
.avatar-uploader {
  padding-bottom: 10px;
}
.avatar-uploader .el-upload {
  border: 1px dashed #d9d9d9;
  border-radius: 6px;
  cursor: pointer;
  position: relative;
  overflow: hidden;
}
.avatar-uploader .el-upload:hover {
  border-color: #e75c09;
}
.avatar-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  width: 138px;
  height: 138px;
  line-height: 138px;
  text-align: center;
}
.avatar {
  width: 138px;
  height: 138px;
  display: block;
  border-radius: 8px;
}

/* 按钮组统一主题 */
.btn-group {
  text-align: center;
  margin-top: 20px;
}
.btn-group .el-button {
  margin: 0 10px;
  background-color: #e75c09;
  border-color: #e75c09;
}
.btn-group .el-button:hover {
  background-color: #d15008;
  border-color: #d15008;
}
</style>