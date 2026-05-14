<template>
  <div class="container">
    <Loading :visible="loading" text="数据加载中..." />

    <div class="header">
      <h2>菜品管理</h2>
      <div class="header-right">
        <el-button type="primary" size="mini" @click="addNew">新增菜品</el-button>
        <el-button type="danger" size="mini" @click="$router.push('/')">返回前台</el-button>
      </div>
    </div>

    <div class="main-box">
      <div class="search-box">
        <el-input
          placeholder="搜索菜品名称"
          style="width: 300px"
          v-model="searchName"
          @keyup.enter="loadData"
        ></el-input>
        <el-button type="success" @click="loadData">搜索</el-button>
        <el-button @click="reset">重置</el-button>
      </div>

      <div class="table-box">
        <el-table :data="list" border stripe>
          <el-table-column label="ID" prop="id" width="80" />
          <el-table-column label="菜品名称" prop="dishesName" />
          <el-table-column label="价格" prop="price" width="100">
            <template slot-scope="scope">¥{{ scope.row.price }}</template>
          </el-table-column>
          <el-table-column label="分类" prop="type" width="120" />
          <el-table-column label="操作" width="180">
            <template slot-scope="scope">
              <el-button size="mini" type="primary" @click="edit(scope.row)">编辑</el-button>
              <el-button size="mini" type="danger" @click="del(scope.row.id)" :loading="delLoading">删除</el-button>
            </template>
          </el-table-column>
        </el-table>

        <el-pagination
          style="margin-top: 15px; text-align: right"
          @size-change="handleSizeChange"
          @current-change="handleCurrentChange"
          :current-page="currentPage"
          :page-size="pageSize"
          layout="total, prev, pager, next, jumper"
          :total="total"
        />
      </div>
    </div>

    <el-dialog :title="isEdit ? '编辑菜品' : '新增菜品'" :visible.sync="dialogVisible" width="500px">
      <el-form :model="form" :rules="rules" ref="formRef" label-width="80px">
        <el-form-item label="菜品名称" prop="dishesName">
          <el-input v-model="form.dishesName" />
        </el-form-item>
        <el-form-item label="价格" prop="price">
          <el-input v-model.number="form.price" />
        </el-form-item>
        <el-form-item label="分类" prop="type">
          <el-select v-model="form.type">
            <el-option label="推荐" value="recommend" />
            <el-option label="风味小吃" value="snack" />
            <el-option label="特色小炒" value="meal" />
            <el-option label="饭后甜点" value="dessert" />
            <el-option label="主食专区" value="rice" />
            <el-option label="冰爽饮品" value="drink" />
          </el-select>
        </el-form-item>
      </el-form>
      <div slot="footer">
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="submit" :loading="btnLoading">确定</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import Loading from '@/components/Loading.vue'

export default {
  name: "Foods",
  components: { Loading },
  data() {
    return {
      loading: false,
      btnLoading: false,
      delLoading: false,
      searchName: "",
      currentPage: 1,
      pageSize: 6,
      total: 0,
      list: [],
      dialogVisible: false,
      isEdit: false,
      form: {
        id: "",
        dishesName: "",
        price: "",
        type: "recommend"
      },
      rules: {
        dishesName: [{ required: true, message: "请输入菜品名称", trigger: "blur" }],
        price: [{ required: true, message: "请输入价格", trigger: "blur" }]
      }
    };
  },
  created() {
    this.loadData();
  },
  methods: {
    async loadData() {
      this.loading = true
      try {
        const res = await this.$http.get("/food/list", {
          params: {
            name: this.searchName,
            current: this.currentPage,
            size: this.pageSize
          }
        });
        this.list = res.data.records || [];
        this.total = res.data.total || 0;
      } finally {
        this.loading = false
      }
    },
    handleSizeChange(val) {
      this.pageSize = val;
      this.loadData();
    },
    handleCurrentChange(val) {
      this.currentPage = val;
      this.loadData();
    },
    reset() {
      this.searchName = "";
      this.currentPage = 1;
      this.loadData();
    },
    addNew() {
      this.isEdit = false;
      this.form = { id: "", dishesName: "", price: "", type: "recommend" };
      this.dialogVisible = true;
      this.$nextTick(() => this.$refs.formRef.clearValidate());
    },
    edit(row) {
      this.isEdit = true;
      this.form = { ...row };
      this.dialogVisible = true;
    },
    async submit() {
      this.$refs.formRef.validate(async valid => {
        if (!valid) return;

        this.btnLoading = true;
        try {
          if (this.isEdit) {
            await this.$http.put("/food/update", this.form);
            this.$message.success("修改成功");
          } else {
            await this.$http.post("/food/add", this.form);
            this.$message.success("新增成功");
          }
          this.dialogVisible = false;
          this.loadData();
        } catch (e) {
          this.$message.error("操作失败");
        } finally {
          this.btnLoading = false;
        }
      });
    },
    async del(id) {
      try {
        await this.$confirm("是否删除该菜品？", "提示");
        this.delLoading = true;
        await this.$http.delete("/food/delete/" + id);
        this.$message.success("删除成功");
        this.loadData();
      } catch (e) {
      } finally {
        this.delLoading = false;
      }
    }
  }
};
</script>

<style scoped>
.container {
  background: #f6f2a8;
  min-height: 100vh;
}
.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 18px 30px;
  background: #fdfac4;
  margin: 10px;
  border-radius: 8px;
}
.header h2 {
  color: #e75c09;
  margin: 0;
}
.main-box {
  padding: 20px;
}
.search-box {
  background: #fdfac4;
  padding: 15px;
  border-radius: 8px;
  margin-bottom: 15px;
}
.table-box {
  background: #fff;
  padding: 15px;
  border-radius: 8px;
}
</style>