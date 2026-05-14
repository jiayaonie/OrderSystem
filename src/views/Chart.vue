<template>
  <div class="chart-container">
    <div class="chart-card">
      <h3>📈 日销售额趋势</h3>
      <div id="lineChart" style="width:100%;height:300px;"></div>
    </div>
    <div class="chart-card">
      <h3>🍽️ 菜品销量分布</h3>
      <div id="pieChart" style="width:100%;height:300px;"></div>
    </div>
    <div class="chart-card">
      <h3>📊 日订单量统计</h3>
      <div id="barChart" style="width:100%;height:300px;"></div>
    </div>
  </div>
</template>

<script>
import * as echarts from 'echarts'

export default {
  name: "Chart",
  mounted() {
    this.initLineChart()
    this.initPieChart()
    this.initBarChart()
  },
  methods: {
    // 日销售额折线图
    initLineChart() {
      const lineChart = echarts.init(document.getElementById('lineChart'))
      lineChart.setOption({
        tooltip: { trigger: 'axis' },
        grid: { left: '3%', right: '4%', bottom: '3%', containLabel: true },
        xAxis: {
          type: 'category',
          boundaryGap: false,
          data: ['周一', '周二', '周三', '周四', '周五', '周六', '周日']
        },
        yAxis: { type: 'value' },
        series: [{
          name: '销售额',
          type: 'line',
          smooth: true,
          areaStyle: { opacity: 0.3 },
          data: [320, 410, 380, 450, 520, 610, 700],
          itemStyle: { color: '#e75c09' },
          lineStyle: { color: '#e75c09' }
        }]
      })
    },

    // 菜品销量饼图
    initPieChart() {
      const pieChart = echarts.init(document.getElementById('pieChart'))
      pieChart.setOption({
        tooltip: { trigger: 'item' },
        legend: { top: 'bottom' },
        series: [{
          type: 'pie',
          radius: ['40%', '70%'],
          avoidLabelOverlap: false,
          label: { show: false, position: 'center' },
          emphasis: {
            label: { show: true, fontSize: 16, fontWeight: 'bold' }
          },
          labelLine: { show: false },
          data: [
            { value: 1048, name: '特色小炒', itemStyle: { color: '#e75c09' } },
            { value: 735, name: '风味小吃', itemStyle: { color: '#ffb347' } },
            { value: 580, name: '饭后甜点', itemStyle: { color: '#ffcc80' } },
            { value: 484, name: '主食专区', itemStyle: { color: '#ff9e80' } },
            { value: 300, name: '冰爽饮品', itemStyle: { color: '#ff7043' } }
          ]
        }]
      })
    },

    // 日订单量柱状图
    initBarChart() {
      const barChart = echarts.init(document.getElementById('barChart'))
      barChart.setOption({
        tooltip: { trigger: 'axis' },
        grid: { left: '3%', right: '4%', bottom: '3%', containLabel: true },
        xAxis: {
          type: 'category',
          data: ['周一', '周二', '周三', '周四', '周五', '周六', '周日']
        },
        yAxis: { type: 'value' },
        series: [{
          name: '订单量',
          type: 'bar',
          barWidth: '50%',
          data: [25, 32, 28, 36, 42, 50, 58],
          itemStyle: {
            color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: '#ffb347' },
              { offset: 1, color: '#e75c09' }
            ])
          }
        }]
      })
    }
  }
}
</script>

<style scoped>
.chart-container {
  padding: 20px;
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
}
/* 让第三个图表自动占满一行 */
.chart-card:last-child {
  grid-column: 1 / -1;
}
.chart-card {
  background: #fff;
  border-radius: 8px;
  padding: 20px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}
.chart-card h3 {
  color: #333;
  margin: 0 0 15px;
}
</style>