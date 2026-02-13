<template>
  <view class="workbench-page">
    <!-- 顶部渐变背景 -->
    <view class="header-bg">
      <!-- 状态栏占位 -->
      <view class="status-bar" :style="{ height: statusBarHeight + 'px' }"></view>
      <!-- 装饰性圆形 -->
      <view class="header-decor header-decor-1"></view>
      <view class="header-decor header-decor-2"></view>

      <view class="header-content">
        <!-- 用户信息 -->
        <view class="user-info">
          <view class="user-avatar">
            <image class="avatar-img" src="/static/logo.png" />
            <view class="avatar-ring"></view>
          </view>
          <view class="user-detail">
            <text class="user-greeting">早上好</text>
            <text class="user-name">张老师</text>
          </view>
        </view>

        <!-- 统计卡片 -->
        <view class="stats-container">
          <view class="stat-card" v-for="(item, index) in statList" :key="index">
            <view class="stat-icon" :style="{ background: item.bgColor }">
              <uni-icons :type="item.icon" size="16" color="#fff"></uni-icons>
            </view>
            <text class="stat-value">{{ item.value }}</text>
            <text class="stat-label">{{ item.label }}</text>
          </view>
        </view>
      </view>
    </view>

    <!-- 主要内容区 -->
    <view class="main-content">
      <!-- 待办事项 -->
      <view class="section">
        <view class="section-header">
          <text class="section-title">待办事项</text>
          <text class="section-more">全部待办</text>
        </view>
        <view class="todo-list">
          <view class="todo-item" v-for="(item, index) in todoList" :key="index" @click="handleTodoClick(item)">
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
      <view class="section">
        <view class="section-header">
          <text class="section-title">快捷功能</text>
        </view>
        <view class="quick-grid">
          <view class="quick-item" v-for="(item, index) in quickList" :key="index" @click="handleQuickClick(item)">
            <view class="quick-icon" :style="{ background: item.bgColor }">
              <uni-icons :type="item.icon" size="22" color="#fff"></uni-icons>
            </view>
            <text class="quick-label">{{ item.label }}</text>
          </view>
        </view>
      </view>

      <!-- 近期动态 -->
      <view class="section">
        <view class="section-header">
          <text class="section-title">近期动态</text>
          <text class="section-more">查看全部</text>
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
    </view>

    <!-- 底部Tabbar -->
    <view class="tabbar">
      <view class="tabbar-item active">
        <view class="tabbar-icon">
          <uni-icons type="home" size="22" color="#1A73E8"></uni-icons>
        </view>
        <text class="tabbar-text">工作台</text>
      </view>
      <view class="tabbar-item" @click="goToVisit">
        <view class="tabbar-icon">
          <uni-icons type="location" size="22" color="#9E9E9E"></uni-icons>
        </view>
        <text class="tabbar-text">走访</text>
      </view>
      <view class="tabbar-item" @click="goToEnterprise">
        <view class="tabbar-icon">
          <uni-icons type="shop" size="22" color="#9E9E9E"></uni-icons>
        </view>
        <text class="tabbar-text">企业</text>
      </view>
      <view class="tabbar-item" @click="goToProfile">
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
      statusBarHeight: 20,
      // 使用更低饱和度的精致配色
      statList: [
        { icon: 'location', value: '12', label: '本月走访', bgColor: 'linear-gradient(135deg, #5B9BD5, #7AB5E8)' },
        { icon: 'shop', value: '8', label: '本月岗位', bgColor: 'linear-gradient(135deg, #F4B084, #F9C9A8)' },
        { icon: 'personadd', value: '45', label: '推荐学生', bgColor: 'linear-gradient(135deg, #9ACD9A, #B8E2B2)' },
        { icon: 'chatbubble', value: '92%', label: '反馈率', bgColor: 'linear-gradient(135deg, #7ED0C0, #A5E0D4)' }
      ],
      todoList: [
        { title: '待走访企业', desc: '3家企业待走访', count: 3, icon: 'location', bgColor: 'linear-gradient(135deg, #5B9BD5, #7AB5E8)', page: 'visit' },
        { title: '待审核岗位', desc: '5个岗位待审核', count: 5, icon: 'shop', bgColor: 'linear-gradient(135deg, #F4B084, #F9C9A8)', page: 'job' },
        { title: '待处理反馈', desc: '2条反馈待查看', count: 2, icon: 'chatbubble', bgColor: 'linear-gradient(135deg, #7ED0C0, #A5E0D4)', page: 'feedback' }
      ],
      quickList: [
        { label: '走访签到', icon: 'location', bgColor: 'linear-gradient(135deg, #5B9BD5, #7AB5E8)', page: 'visit' },
        { label: '企业列表', icon: 'shop', bgColor: 'linear-gradient(135deg, #7ED0C0, #A5E0D4)', page: 'enterprise' },
        { label: '岗位管理', icon: 'flag', bgColor: 'linear-gradient(135deg, #F4B084, #F9C9A8)', page: 'job' },
        { label: '推荐学生', icon: 'personadd', bgColor: 'linear-gradient(135deg, #B19CD9, #C7B6E2)', page: 'recommend' },
        { label: '查看反馈', icon: 'chatbubble', bgColor: 'linear-gradient(135deg, #E89A9A, #F2B8B8)', page: 'feedback' },
        { label: '个人中心', icon: 'person', bgColor: 'linear-gradient(135deg, #A8D8EA, #C5E4ED)', page: 'profile' }
      ],
      activityList: [
        { title: '完成企业走访 - 腾讯科技', time: '今天 14:30' },
        { title: '新增岗位 - Java开发工程师', time: '今天 10:15' },
        { title: '收到企业反馈 - 阿里云计算', time: '昨天 16:45' }
      ]
    }
  },
  onLoad() {
    // 获取系统信息，设置状态栏高度
    const systemInfo = uni.getSystemInfoSync()
    this.statusBarHeight = systemInfo.statusBarHeight || 20
  },
  methods: {
    handleTodoClick(item) {
      if (item.page === 'visit') this.goToVisit()
      else if (item.page === 'job') this.goToJob()
      else if (item.page === 'feedback') this.goToFeedback()
    },
    handleQuickClick(item) {
      if (item.page === 'visit') this.goToVisit()
      else if (item.page === 'enterprise') this.goToEnterprise()
      else if (item.page === 'job') this.goToJob()
      else if (item.page === 'recommend') this.goToRecommend()
      else if (item.page === 'feedback') this.goToFeedback()
      else if (item.page === 'profile') this.goToProfile()
    },
    goToVisit() { uni.navigateTo({ url: '/src/pages/teacher/visit/visit' }) },
    goToEnterprise() { uni.navigateTo({ url: '/src/pages/teacher/enterprise/enterprise' }) },
    goToJob() { uni.navigateTo({ url: '/src/pages/teacher/job/job' }) },
    goToRecommend() { uni.navigateTo({ url: '/src/pages/teacher/recommend/recommend' }) },
    goToFeedback() { uni.navigateTo({ url: '/src/pages/teacher/feedback/feedback' }) },
    goToProfile() { uni.navigateTo({ url: '/src/pages/teacher/profile/profile' }) }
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

.workbench-page {
  min-height: 100vh;
  background: $bg-page;
  padding-bottom: calc(140rpx + env(safe-area-inset-bottom));
}

/* 头部渐变背景 */
.header-bg {
  position: relative;
  background: linear-gradient(135deg, #2C3E50 0%, #3498DB 50%, #1ABC9C 100%);
  padding-bottom: 160rpx;
}

/* 状态栏占位 - 防止被小程序胶囊按钮遮挡 */
.status-bar {
  width: 100%;
  flex-shrink: 0;
}

/* 装饰性元素 - 极简奢华感 */
.header-decor {
  position: absolute;
  border-radius: 50%;
  opacity: 0.15;
}

.header-decor-1 {
  width: 360rpx;
  height: 360rpx;
  background: radial-gradient(circle, #fff 0%, transparent 70%);
  top: -80rpx;
  right: -80rpx;
}

.header-decor-2 {
  width: 200rpx;
  height: 200rpx;
  background: radial-gradient(circle, #1ABC9C 0%, transparent 70%);
  bottom: 30rpx;
  left: -50rpx;
}

.header-content {
  position: relative;
  z-index: 1;
  padding: 20rpx 40rpx 40rpx;
}

/* 用户信息 */
.user-info {
  display: flex;
  align-items: center;
  margin-bottom: 48rpx;
}

.user-avatar {
  position: relative;
  width: 104rpx;
  height: 104rpx;
  margin-right: 24rpx;
}

.avatar-img {
  width: 104rpx;
  height: 104rpx;
  border-radius: 28rpx;
}

.avatar-ring {
  position: absolute;
  top: -4rpx;
  left: -4rpx;
  right: -4rpx;
  bottom: -4rpx;
  border-radius: 32rpx;
  border: 4rpx solid rgba(255, 255, 255, 0.25);
}

.user-detail {
  flex: 1;
}

.user-greeting {
  display: block;
  font-size: 24rpx;
  color: rgba(255, 255, 255, 0.6);
  margin-bottom: 4rpx;
}

.user-name {
  font-size: 40rpx;
  font-weight: 600;
  color: #fff;
}

/* 统计卡片 */
.stats-container {
  display: flex;
  background: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(40rpx);
  border-radius: 36rpx;
  padding: 32rpx 24rpx;
  border: 1px solid rgba(255, 255, 255, 0.08);
}

.stat-card {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  border-right: 1px solid rgba(255, 255, 255, 0.06);

  &:last-child {
    border-right: none;
  }
}

.stat-icon {
  width: 72rpx;
  height: 72rpx;
  border-radius: 20rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 16rpx;
}

.stat-value {
  display: block;
  font-size: 40rpx;
  font-weight: 700;
  color: #fff;
  margin-bottom: 4rpx;
}

.stat-label {
  font-size: 20rpx;
  color: rgba(255, 255, 255, 0.5);
}

/* 主要内容 */
.main-content {
  margin-top: -80rpx;
  padding: 0 32rpx;
  padding-bottom: calc(140rpx + env(safe-area-inset-bottom));
  position: relative;
  z-index: 2;
}

.section {
  margin-bottom: 32rpx;
}

.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24rpx;
  padding: 0 8rpx;
}

.section-title {
  font-size: 32rpx;
  font-weight: 600;
  color: $text-primary;
}

.section-more {
  font-size: 24rpx;
  color: $text-tertiary;
}

/* 待办事项 */
.todo-list {
  background: $bg-card;
  border-radius: 36rpx;
  box-shadow: 0 4rpx 32rpx rgba(0, 0, 0, 0.04);
  overflow: hidden;
}

.todo-item {
  display: flex;
  align-items: center;
  padding: 32rpx 28rpx;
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
  box-shadow: 0 6rpx 20rpx rgba(0, 0, 0, 0.08);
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
.quick-grid {
  display: flex;
  flex-wrap: wrap;
  background: $bg-card;
  border-radius: 36rpx;
  box-shadow: 0 4rpx 32rpx rgba(0, 0, 0, 0.04);
  padding: 20rpx;
}

.quick-item {
  width: 25%;
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 20rpx 12rpx;
}

.quick-icon {
  width: 100rpx;
  height: 100rpx;
  border-radius: 32rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 16rpx;
  box-shadow: 0 8rpx 24rpx rgba(0, 0, 0, 0.08);
}

.quick-label {
  font-size: 22rpx;
  color: $text-secondary;
  font-weight: 500;
}

/* 近期动态 */
.activity-list {
  background: $bg-card;
  border-radius: 36rpx;
  box-shadow: 0 4rpx 32rpx rgba(0, 0, 0, 0.04);
  padding: 12rpx 0;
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
  color: #BDBDBD;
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
  font-size: 20rpx;
  color: $text-tertiary;
}
</style>
