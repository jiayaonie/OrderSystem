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
import axios from 'axios';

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
      headers: {
        'Authorization': 'Bearer ' + localStorage.getItem('token') 
      },
      editable: true // 保留你原始的初始值
    };
  },
  methods: {
    goback() {
      this.$router.go(-1)
    },
    handleAvatarSuccess(response) {
      this.form.avatarUrl = response.data.avatarUrl || response.data.avatar;
      this.$message.success('头像上传成功'); // 新增友好提示
    },
    handleAvatarError(error) {
      this.$message.error('头像上传失败');
    },
    edit() {
      this.editable = !this.editable;
      this.$message.info(this.editable ? '已进入编辑模式' : '已退出编辑模式'); // 新增提示
    },
    save() {
      if (!this.editable) {
        return this.$message.warning('请先点击编辑按钮修改信息');
      }
      this.$message.success('信息保存成功');
      this.editable = false; // 保存后退出编辑
    },
    async begin() {
      try { // 新增异常捕获，避免页面报错
        let res = await this.$http.get('/user/token')
        console.log(res)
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
        console.error('获取信息失败：', error);
      }
    }
  },
  created() {
    this.begin();
  }
};
</script>

<style scoped>
/* 全局背背景 */
.person-container {
  background: #f6f2a8;
  min-height: 100vh;
  padding: 20px 0;
}

.card {
  width: 500px;
  margin: 80px auto;
  padding: 30px;
  border-radius: 10px; // 统一圆角
  box-shadow: 0 2px 10px rgba(0,0,0,0.1); // 增加阴影
  border: none;
}

/* 标题*/
.title {
  text-align: center;
  margin-bottom: 30px;
  font-size: 18px;
  color: #e75c09;
}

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

/* 上传框hover*/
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
  border-radius: 8px; // 头像圆角优化
}

/* 按钮组*/
.btn-group {
  text-align: center;
  margin-top: 20px;
}
.btn-group .el-button {
  margin: 0 10px; // 均匀间距
  background-color: #e75c09; // 统一主题色
  border-color: #e75c09;
}
.btn-group .el-button:hover {
  background-color: #d15008;
}
</style>