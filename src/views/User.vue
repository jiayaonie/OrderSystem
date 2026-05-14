<template>
  <!-- 外层容器-->
  <div class="user-container">
    <!-- 全局加载动画 -->
    <Loading :visible="loading" text="用户数据加载中..." />

    <!-- 搜索&按钮栏卡片 -->
    <div class="search-card">
      <!-- 搜索栏 -->
      <div class="demo-input-size">
        <el-input
            placeholder="请输入用户名"
            prefix-icon="el-icon-search"
            style="width: 250px; margin-right: 10px"
            v-model="searchParams.username"
            @keyup.enter.native="search"
        ></el-input>
        <el-button round type="success" @click="search">搜索</el-button>
        <el-button round type="default" @click="reload">重置</el-button>
      </div>

      <!-- 按钮栏 -->
      <div style="padding-top: 10px">
        <el-button style="margin: 5px; width: 100px" round type="primary" @click="handleAdd">
          <i class="el-icon-circle-plus" style="padding-right: 6px"></i>新增
        </el-button>
      </div>
    </div>

    <!-- 新增/编辑用户弹窗 -->
    <el-dialog
        :title="dialogTitle"
        :visible.sync="dialogFormVisible"
        width="500px"
        :close-on-click-modal="false"
    >
      <el-form
          label-width="100px"
          style="padding: 0 20px"
          :model="user"
      >
        <el-form-item label="用户名">
          <el-input v-model="user.username" autocomplete="off" :disabled="dialogTitle === '编辑用户'"></el-input>
        </el-form-item>
        <el-form-item label="管理权限">
          <el-select v-model="user.admin" placeholder="请选择" style="width: 100%">
            <el-option v-for="item in roleOptions" :key="item.value" :label="item.label"
                       :value="item.value"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="性别">
          <el-select v-model="user.sex" placeholder="请选择" style="width: 100%">
            <el-option v-for="item in genderOptions" :key="item.value" :label="item.label"
                       :value="item.value"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="电话">
          <el-input v-model="user.phone" autocomplete="off"></el-input>
        </el-form-item>
        <el-form-item label="地址">
          <el-input v-model="user.address" autocomplete="off"></el-input>
        </el-form-item>
      </el-form>

      <div slot="footer" class="dialog-footer">
        <el-button @click="dialogFormVisible = false">取消</el-button>
        <el-button type="primary" @click="save" :loading="btnLoading">确定</el-button>
      </div>
    </el-dialog>

    <!-- 用户表格列表 -->
    <div class="table-card">
      <el-table
          stripe
          border
          fixed
          size="medium"
          :data="tableData"
          style="width: 100%"
      >
        <el-table-column prop="id" label="ID" width="50"></el-table-column>
        <el-table-column prop="username" label="用户名" width="100"></el-table-column>
        <el-table-column label="管理权限" width="100">
          <template slot-scope="scope">
            <el-tag :type="scope.row.admin === 1 ? 'primary' : 'info'">
              {{ scope.row.admin === 1 ? '管理员' : '普通用户' }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column label="性别" width="100">
          <template slot-scope="scope">
            <el-tag :type="scope.row.sex === 1 ? 'success' : 'warning'">
              {{ scope.row.sex === 1 ? '男' : '女' }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="phone" label="电话" width="180"></el-table-column>
        <el-table-column prop="address" label="地址" min-width="200"></el-table-column>
        <el-table-column label="操作" width="180">
          <template slot-scope="scope">
            <el-button size="mini" type="primary" @click="handleEdit(scope.row)">编辑</el-button>
            <el-button size="mini" type="danger" @click="handleDelete(scope.row.id)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <!-- 分页控件 -->
      <div class="block" style="margin-top:15px; text-align: right">
        <el-pagination
            :current-page="currentPage"
            :page-sizes="[3, 5, 8, 10]"
            :page-size="pageSize"
            layout="total, sizes, prev, pager, next, jumper"
            :total="total"
            @size-change="handleSizeChange"
            @current-change="handleCurrentPage"
        >
        </el-pagination>
      </div>
    </div>
  </div>
</template>

<script>
import Loading from '@/components/Loading.vue'

export default {
  name: "User",
  components: {
    Loading
  },
  data() {
    return {
      btnLoading: false,
      loading: false,
      tableData: [],
      roleOptions: [
        { value: 1, label: '管理员' },
        { value: 0, label: '普通用户' }
      ],
      genderOptions: [
        { value: 1, label: '男' },
        { value: 0, label: '女' }
      ],
      total: 0,
      pageSize: 5,
      currentPage: 1,
      searchParams: { username: '' },
      dialogFormVisible: false,
      dialogTitle: '',
      user: {}
    };
  },
  created() {
    this.load();
  },
  methods: {
    handleSizeChange(pageSize) {
      this.pageSize = pageSize;
      this.currentPage = 1;
      this.load();
    },
    handleCurrentPage(currentPage) {
      this.currentPage = currentPage;
      this.load();
    },
    async load() {
      this.loading = true
      try {
        let res = await this.$http.get(`/users/current/${this.currentPage}/size/${this.pageSize}`);
        if (res.code === 200) {
          this.tableData = res.data.list || [];
          this.total = res.data.total || 0;
        } else {
          this.$message.warning('获取用户列表失败');
          this.tableData = [];
          this.total = 0;
        }
      } catch (error) {
        this.$message.error('网络异常，获取用户列表失败');
        console.error('加载用户列表失败：', error);
      } finally {
        this.loading = false
      }
    },
    async search() {
      this.loading = true
      try {
        let res = await this.$http.post(`/users/current/${this.currentPage}/size/${this.pageSize}`, {
          username: this.searchParams.username
        });
        if (res.code === 200) {
          this.tableData = res.data.list || [];
          this.total = res.data.total || 0;
        } else {
          this.$message.error(res.msg || "查询失败");
        }
      } catch (error) {
        this.$message.error('网络异常，查询失败');
        console.error('搜索用户失败：', error);
      } finally {
        this.loading = false
      }
    },
    reload() {
      this.searchParams.username = '';
      this.currentPage = 1;
      this.load();
      this.$message.info('已重置搜索条件');
    },
   async save() {
  if (!this.user.username) {
    return this.$message.warning('用户名不能为空');
  }
  if (!this.user.phone && this.dialogTitle === '新增用户') {
    return this.$message.warning('电话不能为空');
  }

  // 开启按钮 loading
  this.btnLoading = true;

  try {
    let res;
    if (this.dialogTitle === '新增用户') {
      res = await this.$http.post('/user', this.user);
    } else {
      res = await this.$http.put(`/user/${this.user.id}`, this.user);
    }

    if (res.code === 200) {
      this.$message.success(this.dialogTitle === '新增用户' ? "新增成功" : "编辑成功");
      this.dialogFormVisible = false;
      this.load();
    } else {
      this.$message.error(res.msg || (this.dialogTitle === '新增用户' ? '新增失败' : '编辑失败'));
    }
  } catch (error) {
    this.$message.error('网络异常，操作失败');
    console.error('保存用户失败：', error);
  } finally {
    this.btnLoading = false;
  }
},
    handleAdd() {
      this.dialogTitle = '新增用户';
      this.dialogFormVisible = true;
      this.user = {
        admin: 0,
        sex: 1
      };
    },
    handleEdit(row) {
      this.user = JSON.parse(JSON.stringify(row));
      this.dialogTitle = '编辑用户';
      this.dialogFormVisible = true;
    },
    async handleDelete(id) {
      try {
        await this.$confirm('确认删除该用户吗?', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        });

        let res = await this.$http.delete(`/user/${id}`);
        if (res.code === 200) {
          this.$message.success("删除成功");
          this.load();
        } else {
          this.$message.error(res.msg || '删除失败');
        }
      } catch (error) {
        if (error !== 'cancel') {
          this.$message.error('删除失败');
          console.error('删除用户失败：', error);
        }
      }
    }
  }
};
</script>

<style scoped>
.user-container {
  background: #f6f2a8;
  min-height: 100vh;
  padding: 15px;
}

.search-card {
  background: #fff;
  padding: 15px;
  border-radius: 8px;
  margin-bottom: 15px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

.table-card {
  background: #fff;
  padding: 15px;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

.el-button--primary {
  background-color: #e75c09;
  border-color: #e75c09;
}
.el-button--primary:hover {
  background-color: #d15008;
  border-color: #d15008;
}

.el-tag--primary {
  background-color: #e75c09;
  border-color: #e75c09;
}
</style>