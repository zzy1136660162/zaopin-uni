<template>
  <view class="home-page">
    <!-- 顶部 -->
    <view class="page-header">
      <!-- 状态栏占位 -->
      <view class="status-bar"></view>
      <view class="header-bg"></view>
      <view class="header-content">
        <view class="user-info">
          <image class="avatar" src="/static/logo.png" mode="aspectFill" />
          <view class="user-text">
            <text class="greeting">你好，</text>
            <text class="username">企业HR</text>
          </view>
        </view>
        <view class="header-action" @click="goProfile">
          <uni-icons type="gear" size="20" color="#fff"></uni-icons>
        </view>
      </view>
    </view>

    <!-- 数据统计 -->
    <view class="stats-section">
      <view class="stat-card" @click="goJob">
        <text class="stat-value">{{ stats.onlineJobs }}</text>
        <text class="stat-label">招聘中</text>
      </view>
      <view class="stat-card" @click="goResume">
        <text class="stat-value">{{ stats.resumes }}</text>
        <text class="stat-label">收到简历</text>
      </view>
      <view class="stat-card">
        <text class="stat-value">{{ stats.interviews }}</text>
        <text class="stat-label">面试中</text>
      </view>
      <view class="stat-card">
        <text class="stat-value">{{ stats.hired }}</text>
        <text class="stat-label">已入职</text>
      </view>
    </view>

    <!-- 待办事项 -->
    <view class="todo-section">
      <view class="section-header">
        <text class="section-title">待办事项</text>
      </view>
      <view class="todo-list">
        <view class="todo-item" v-for="item in todoList" :key="item.id" @click="handleTodo(item)">
          <view class="todo-icon" :style="{ background: item.bgColor }">
            <uni-icons :type="item.icon" size="18" color="#fff"></uni-icons>
          </view>
          <view class="todo-content">
            <text class="todo-title">{{ item.title }}</text>
            <text class="todo-desc">{{ item.desc }}</text>
          </view>
          <view class="todo-badge" v-if="item.count">{{ item.count }}</view>
          <uni-icons type="arrowright" size="14" color="#C7C7CC"></uni-icons>
        </view>
      </view>
    </view>

    <!-- 快捷功能 -->
    <view class="quick-section">
      <view class="section-header">
        <text class="section-title">快捷功能</text>
      </view>
      <view class="quick-grid">
        <view class="quick-item" v-for="item in quickList" :key="item.id" @click="handleQuick(item)">
          <view class="quick-icon" :style="{ background: item.bgColor }">
            <uni-icons :type="item.icon" size="22" color="#fff"></uni-icons>
          </view>
          <text class="quick-label">{{ item.label }}</text>
        </view>
      </view>
    </view>

    <!-- 最近动态 -->
    <view class="activity-section">
      <view class="section-header">
        <text class="section-title">最近动态</text>
      </view>
      <view class="activity-list">
        <view class="activity-item" v-for="(item, index) in activityList" :key="index">
          <view class="activity-dot" :class="{ active: index === 0 }"></view>
          <view class="activity-content">
            <text class="activity-title">{{ item.title }}</text>
            <text class="activity-time">{{ item.time }}</text>
          </view>
        </view>
      </view>
    </view>

    <!-- 底部Tabbar -->
    <view class="tabbar">
      <view class="tabbar-item active">
        <view class="tabbar-icon">
          <uni-icons type="home" size="22" color="#1A73E8"></uni-icons>
        </view>
        <text class="tabbar-text">首页</text>
      </view>
      <view class="tabbar-item" @click="goJob">
        <view class="tabbar-icon">
          <uni-icons type="shop" size="22" color="#9E9E9E"></uni-icons>
        </view>
        <text class="tabbar-text">岗位</text>
      </view>
      <view class="tabbar-item" @click="goRecommend">
        <view class="tabbar-icon">
          <uni-icons type="star" size="22" color="#9E9E9E"></uni-icons>
        </view>
        <text class="tabbar-text">推荐</text>
      </view>
      <view class="tabbar-item" @click="goProfile">
        <view class="tabbar-icon">
          <uni-icons type="person" size="22" color="#9E9E9E"></uni-icons>
        </view>
        <text class="tabbar-text">我的</text>
      </view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      stats: {
        onlineJobs: 4,
        resumes: 28,
        interviews: 5,
        hired: 2
      },
      todoList: [
        { id: 1, title: '待处理简历', desc: '5份简历待查看', count: 5, icon: 'folder', bgColor: 'linear-gradient(135deg, #5B9BD5, #7AB5E8)', page: 'resume' },
        { id: 2, title: '待面试安排', desc: '3人待安排面试', count: 3, icon: 'calendar', bgColor: 'linear-gradient(135deg, #F4B084, #F9C9A8)', page: 'interview' },
        { id: 3, title: '待反馈评价', desc: '2条待评价', count: 2, icon: 'chat', bgColor: 'linear-gradient(135deg, #7ED0C0, #A5E0D4)', page: 'feedback' }
      ],
      quickList: [
        { id: 1, label: '发布岗位', icon: 'plus', bgColor: 'linear-gradient(135deg, #5B9BD5, #7AB5E8)', page: 'addJob' },
        { id: 2, label: '岗位管理', icon: 'shop', bgColor: 'linear-gradient(135deg, #7ED0C0, #A5E0D4)', page: 'job' },
        { id: 3, label: '简历管理', icon: 'folder', bgColor: 'linear-gradient(135deg, #B19CD9, #C7B6E2)', page: 'resume' },
        { id: 4, label: '我的收藏', icon: 'star', bgColor: 'linear-gradient(135deg, #F4B084, #F9C9A8)', page: 'favorite' }
      ],
      activityList: [
        { title: '收到新简历 - 前端开发工程师', time: '今天 14:30' },
        { title: '面试通过 - 张三同学', time: '今天 10:15' },
        { title: '新增收藏 - 李四同学', time: '昨天 16:45' }
      ]
    }
  },
  methods: {
    handleTodo(item) {
      if (item.page === 'resume') this.goResume()
      else if (item.page === 'feedback') this.goFeedback()
    },
    handleQuick(item) {
      if (item.page === 'addJob') this.goAddJob()
      else if (item.page === 'job') this.goJob()
      else if (item.page === 'resume') this.goResume()
    },
    goJob() { uni.navigateTo({ url: '/src/pages/enterprise/job/job' }) },
    goResume() { uni.navigateTo({ url: '/src/pages/enterprise/recommendation/recommendation' }) },
    goRecommend() { uni.navigateTo({ url: '/src/pages/enterprise/recommendation/recommendation' }) },
    goProfile() { uni.navigateTo({ url: '/src/pages/enterprise/profile/profile' }) },
    goFeedback() { uni.navigateTo({ url: '/src/pages/enterprise/feedback/feedback' }) },
    goAddJob() { uni.navigateTo({ url: '/src/pages/enterprise/job-edit/job-edit' }) }
  }
}
</script>

<style lang="scss" scoped>
/* 设计Tokens - 使用rpx响应式单位 */
$primary: #1A73E8;
$text-primary: #1A1A1A;
$text-secondary: #5A5A5A;
$text-tertiary: #9E9E9E;
$bg-page: #F5F5F7;
$bg-card: #FFFFFF;

.home-page {
  min-height: 100vh;
  background: $bg-page;
  padding-bottom: 160rpx;
}

.page-header {
  position: relative;
  background: linear-gradient(135deg, #1A73E8 0%, #4A90E2 100%);
  padding-bottom: 120rpx;
}

/* 状态栏占位 - 防止被小程序胶囊按钮遮挡 */
.status-bar {
  height: env(safe-area-inset-top);
  width: 100%;
}

.header-bg {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="80" cy="20" r="25" fill="rgba(255,255,255,0.1)"/><circle cx="15" cy="70" r="18" fill="rgba(255,255,255,0.08)"/></svg>');
  background-size: cover;
}

.header-content {
  position: relative;
  z-index: 1;
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 32rpx;
}

.user-info {
  display: flex;
  align-items: center;
}

.avatar {
  width: 96rpx;
  height: 96rpx;
  border-radius: 48rpx;
  margin-right: 24rpx;
  border: 4rpx solid rgba(255,255,255,0.3);
}

.user-text {
  display: flex;
  flex-direction: column;
}

.greeting {
  font-size: 26rpx;
  color: rgba(255,255,255,0.8);
}

.username {
  font-size: 36rpx;
  font-weight: 600;
  color: #fff;
}

.header-action {
  width: 72rpx;
  height: 72rpx;
  background: rgba(255,255,255,0.2);
  border-radius: 36rpx;
  display: flex;
  align-items: center;
  justify-content: center;
}

/* 统计卡片 */
.stats-section {
  display: flex;
  margin: -80rpx 32rpx 32rpx;
  background: $bg-card;
  border-radius: 32rpx;
  padding: 32rpx;
  box-shadow: 0 8rpx 32rpx rgba(0,0,0,0.08);
  position: relative;
  z-index: 2;
}

.stat-card {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  border-right: 1px solid #F0F0F0;

  &:last-child {
    border-right: none;
  }
}

.stat-value {
  font-size: 44rpx;
  font-weight: 700;
  color: $primary;
  margin-bottom: 8rpx;
}

.stat-label {
  font-size: 24rpx;
  color: $text-tertiary;
}

/* 通用区块 */
.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0 32rpx;
  margin-bottom: 24rpx;
}

.section-title {
  font-size: 32rpx;
  font-weight: 600;
  color: $text-primary;
}

/* 待办事项 */
.todo-section {
  margin-bottom: 32rpx;
}

.todo-list {
  background: $bg-card;
  border-radius: 32rpx;
  margin: 0 32rpx;
  box-shadow: 0 4rpx 16rpx rgba(0,0,0,0.04);
  overflow: hidden;
}

.todo-item {
  display: flex;
  align-items: center;
  padding: 32rpx;
  border-bottom: 1px solid #F8F8F8;

  &:last-child {
    border-bottom: none;
  }
}

.todo-icon {
  width: 80rpx;
  height: 80rpx;
  border-radius: 24rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-right: 24rpx;
}

.todo-content {
  flex: 1;
}

.todo-title {
  display: block;
  font-size: 28rpx;
  font-weight: 600;
  color: $text-primary;
  margin-bottom: 4rpx;
}

.todo-desc {
  font-size: 24rpx;
  color: $text-tertiary;
}

.todo-badge {
  min-width: 40rpx;
  height: 40rpx;
  background: linear-gradient(135deg, #E74C3C, #F57C6E);
  color: #fff;
  font-size: 22rpx;
  font-weight: 600;
  border-radius: 20rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 0 12rpx;
  margin-right: 12rpx;
}

/* 快捷功能 */
.quick-section {
  margin-bottom: 32rpx;
}

.quick-grid {
  display: flex;
  flex-wrap: wrap;
  background: $bg-card;
  border-radius: 32rpx;
  margin: 0 32rpx;
  padding: 24rpx;
  box-shadow: 0 4rpx 16rpx rgba(0,0,0,0.04);
}

.quick-item {
  width: 25%;
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 16rpx;
}

.quick-icon {
  width: 96rpx;
  height: 96rpx;
  border-radius: 28rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 12rpx;
}

.quick-label {
  font-size: 22rpx;
  color: $text-secondary;
}

/* 最近动态 */
.activity-section {
  margin-bottom: 32rpx;
}

.activity-list {
  background: $bg-card;
  border-radius: 32rpx;
  margin: 0 32rpx;
  padding: 12rpx 0;
  box-shadow: 0 4rpx 16rpx rgba(0,0,0,0.04);
}

.activity-item {
  display: flex;
  padding: 28rpx 36rpx;
}

.activity-dot {
  width: 14rpx;
  height: 14rpx;
  background: #E0E0E0;
  border-radius: 50%;
  margin-top: 10rpx;
  margin-right: 24rpx;
  flex-shrink: 0;

  &.active {
    background: linear-gradient(135deg, #5B9BD5, #7AB5E8);
  }
}

.activity-content {
  flex: 1;
}

.activity-title {
  display: block;
  font-size: 26rpx;
  color: $text-primary;
  margin-bottom: 6rpx;
}

.activity-time {
  font-size: 22rpx;
  color: $text-tertiary;
}

/* 底部Tabbar */
.tabbar {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 140rpx;
  background: $bg-card;
  display: flex;
  box-shadow: 0 -8rpx 48rpx rgba(0, 0, 0, 0.06);
  padding-bottom: env(safe-area-inset-bottom);
  z-index: 100;
}

.tabbar-item {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;

  &.active {
    .tabbar-text {
      color: $primary;
      font-weight: 600;
    }
  }
}

.tabbar-icon {
  margin-bottom: 6rpx;
}

.tabbar-text {
  font-size: 22rpx;
  color: $text-tertiary;
}
</style>
