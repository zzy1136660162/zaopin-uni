<template>
  <view class="page">
    <view class="dashboard">
      <view class="stat-card">
        <text class="num">0</text>
        <text class="label">企业总数</text>
      </view>
      <view class="stat-card">
        <text class="num">0</text>
        <text class="label">岗位总数</text>
      </view>
      <view class="stat-card">
        <text class="num">0</text>
        <text class="label">学生总数</text>
      </view>
      <view class="stat-card">
        <text class="num">0%</text>
        <text class="label">反馈率</text>
      </view>
    </view>
  </view>
</template>
<style scoped>
.page { min-height: 100vh; background: #f5f5f5; }
.dashboard { display: flex; flex-wrap: wrap; padding: 10px; }
.stat-card {
  width: 45%;
  margin: 10px;
  background: #fff;
  padding: 20px;
  border-radius: 12px;
  text-align: center;
}
.num { font-size: 28px; font-weight: 600; color: #1a73e8; display: block; }
.label { font-size: 13px; color: #9e9e9e; }
</style>
