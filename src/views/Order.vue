<template>
  <div class="container">
    <Loading :visible="loading" text="订单数据加载中..." />

    <div class="header">
      <h2>订单管理</h2>
      <div class="header-right">
        <el-button type="primary" size="mini" @click="$router.push('/')">返回前台</el-button>
      </div>
    </div>

    <div class="search-box">
      <el-input
        v-model="searchText"
        placeholder="输入订单号/用户名搜索"
        style="width: 240px"
        @keyup.enter.native="loadData"
      >
        <i slot="prefix" class="el-icon-search"></i>
      </el-input>

      <el-select v-model="payStatus" placeholder="支付状态" style="width: 130px; margin-left: 10px">
        <el-option label="全部" value=""></el-option>
        <el-option label="已支付" value="1"></el-option>
        <el-option label="未支付" value="0"></el-option>
      </el-select>

      <el-date-picker
        v-model="dateRange"
        type="daterange"
        range-separator="至"
        start-placeholder="开始日期"
        end-placeholder="结束日期"
        style="margin-left: 10px; width: 260px"
        value-format="yyyy-MM-dd"
        format="yyyy-MM-dd"
      ></el-date-picker>

      <el-button type="success" @click="loadData">搜索</el-button>
      <el-button @click="reset">重置</el-button>
    </div>

    <div class="table-box">
      <el-table :data="list" border stripe>
        <el-table-column label="订单ID" prop="id" width="100" />
        <el-table-column label="订单号" prop="orderNo" width="200" />
        <el-table-column label="用户名" prop="username" width="120" />
        <el-table-column label="总金额" prop="totalPrice" width="100">
          <template slot-scope="scope">¥{{ scope.row.totalPrice }}</template>
        </el-table-column>
        <el-table-column label="支付状态" width="110">
          <template slot-scope="scope">
            <el-tag :type="scope.row.payStatus === 1 ? 'success' : 'warning'">
              {{ scope.row.payStatus === 1 ? '已支付' : '未支付' }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column label="订单状态" width="120">
          <template slot-scope="scope">
            <el-tag :type="getStatusTag(scope.row.orderStatus).type">
              {{ getStatusTag(scope.row.orderStatus).text }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column label="下单时间" prop="createTime" width="180" />
        <el-table-column label="操作" width="220">
          <template slot-scope="scope">
            <el-button size="mini" type="primary" @click="showDetail(scope.row)">详情</el-button>
            <el-button size="mini" type="success" @click="changeStatus(scope.row)">改状态</el-button>
            <el-button size="mini" type="danger" @click="delOrder(scope.row.id)" :loading="delLoading">删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
        style="margin-top: 15px; text-align: right"
        @size-change="handleSizeChange"
        @current-change="handleCurrentChange"
        :current-page="pageNum"
        :page-size="pageSize"
        layout="total, prev, pager, next, jumper"
        :total="total"
      />
    </div>

    <el-dialog title="订单详情" :visible.sync="detailVisible" width="600px">
      <div v-if="currentOrder">
        <p><b>订单号：</b> {{ currentOrder.orderNo }}</p>
        <p><b>用户：</b> {{ currentOrder.username }}</p>
        <p><b>总金额：</b> ¥{{ currentOrder.totalPrice }}</p>
        <p><b>下单时间：</b> {{ currentOrder.createTime }}</p>
        <p><b>支付状态：</b> {{ currentOrder.payStatus === 1 ? '已支付' : '未支付' }}</p>
        <p><b>订单状态：</b> {{ getStatusTag(currentOrder.orderStatus).text }}</p>

        <el-divider>菜品列表</el-divider>
        <el-table :data="currentOrder.items" border size="mini">
          <el-table-column label="菜品" prop="dishesName" />
          <el-table-column label="单价" prop="price" />
          <el-table-column label="数量" prop="num" />
          <el-table-column label="小计" prop="total" />
        </el-table>
      </div>
    </el-dialog>

    <el-dialog title="修改订单状态" :visible.sync="statusVisible" width="400px">
      <el-form :model="currentOrder">
        <el-form-item label="订单状态">
          <el-select v-model="currentOrder.orderStatus" placeholder="请选择">
            <el-option label="待接单" value="0"></el-option>
            <el-option label="制作中" value="1"></el-option>
            <el-option label="已完成" value="2"></el-option>
            <el-option label="已取消" value="3"></el-option>
          </el-select>
        </el-form-item>
      </el-form>
      <div slot="footer">
        <el-button @click="statusVisible = false">取消</el-button>
        <el-button type="primary" @click="saveStatus" :loading="statusLoading">确定</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import Loading from '@/components/Loading.vue'

export default {
  name: "Order",
  components: { Loading },
  data() {
    return {
      loading: false,
      delLoading: false,
      statusLoading: false,
      searchText: "",
      payStatus: "",
      dateRange: [],
      pageNum: 1,
      pageSize: 8,
      total: 0,
      list: [],
      detailVisible: false,
      statusVisible: false,
      currentOrder: null,
      orderStatusList: [
        { value: 0, text: "待接单", type: "info" },
        { value: 1, text: "制作中", type: "primary" },
        { value: 2, text: "已完成", type: "success" },
        { value: 3, text: "已取消", type: "danger" },
      ]
    };
  },
  created() {
    this.loadData();
  },
  methods: {
    async loadData() {
      this.loading = true
      try {
        let startTime = this.dateRange[0] || '';
        let endTime = this.dateRange[1] || '';
        let res = await this.$http.get("/order/list", {
          params: {
            name: this.searchText,
            payStatus: this.payStatus,
            startTime: startTime,
            endTime: endTime,
            current: this.pageNum,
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
      this.pageNum = val;
      this.loadData();
    },

    reset() {
      this.searchText = "";
      this.payStatus = "";
      this.dateRange = [];
      this.pageNum = 1;
      this.loadData();
    },

    showDetail(row) {
      this.currentOrder = row;
      this.detailVisible = true;
    },

    changeStatus(row) {
      this.currentOrder = { ...row };
      this.statusVisible = true;
    },

    async saveStatus() {
      this.statusLoading = true
      try {
        await this.$http.put("/order/updateStatus", {
          id: this.currentOrder.id,
          orderStatus: this.currentOrder.orderStatus
        });
        this.$message.success("状态修改成功");
        this.statusVisible = false;
        this.loadData();
      } catch (e) {
        this.$message.error("操作失败")
      } finally {
        this.statusLoading = false
      }
    },

    async delOrder(id) {
      try {
        await this.$confirm("确定删除该订单？");
        this.delLoading = true
        await this.$http.delete("/order/" + id);
        this.$message.success("删除成功");
        this.loadData();
      } catch (e) {
      } finally {
        this.delLoading = false
      }
    },

    getStatusTag(val) {
      let obj = this.orderStatusList.find(item => item.value == val);
      return obj || { text: "未知", type: "info" };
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
.search-box {
  background: #fdfac4;
  padding: 15px;
  border-radius: 8px;
  margin: 0 10px 15px;
}
.table-box {
  background: #fff;
  padding: 15px;
  border-radius: 8px;
  margin: 0 10px;
}
</style>