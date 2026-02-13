<template>
  <view class="profile-page">
    <!-- 顶部 -->
    <view class="profile-header">
      <view class="header-bg"></view>
      <view class="user-info">
        <image class="avatar" src="/static/logo.png" mode="aspectFill" />
        <view class="user-detail">
          <text class="user-name">李明</text>
          <text class="user-school">北京软件学院 · 软件工程</text>
          <view class="user-tags">
            <text class="tag">2024届</text>
            <text class="tag">本科</text>
          </view>
        </view>
      </view>
    </view>

    <!-- 数据统计 -->
    <view class="stats-section">
      <view class="stat-item" @click="goDelivery">
        <text class="stat-value">{{ stats.delivery }}</text>
        <text class="stat-label">投递</text>
      </view>
      <view class="stat-item" @click="goInterview">
        <text class="stat-value">{{ stats.interview }}</text>
        <text class="stat-label">面试</text>
      </view>
      <view class="stat-item">
        <text class="stat-value">{{ stats.recommend }}</text>
        <text class="stat-label">推荐</text>
      </view>
      <view class="stat-item">
        <text class="stat-value">{{ stats.like }}</text>
        <text class="stat-label">收藏</text>
      </view>
    </view>

    <!-- 功能菜单 -->
    <view class="menu-section">
      <view class="menu-item" v-for="menu in menus" :key="menu.id" @click="handleMenuClick(menu)">
        <view class="menu-left">
          <text class="menu-icon">{{ menu.icon }}</text>
          <text class="menu-name">{{ menu.name }}</text>
        </view>
        <text class="menu-arrow">›</text>
      </view>
    </view>

    <!-- 底部Tabbar -->
    <view class="tabbar">
      <view class="tabbar-item" @click="goHome"><text class="icon">🏠</text><text>首页</text></view>
      <view class="tabbar-item" @click="goJobList"><text class="icon">💼</text><text>岗位</text></view>
      <view class="tabbar-item" @click="goRecommend"><text class="icon">🎯</text><text>推荐</text></view>
      <view class="tabbar-item active"><text class="icon">👤</text><text>我的</text></view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      stats: {
        delivery: 12,
        interview: 3,
        recommend: 5,
        like: 8
      },
      menus: [
        { id: 1, icon: '📄', name: '我的简历' },
        { id: 2, icon: '📋', name: '投递记录' },
        { id: 3, icon: '❤️', name: '我的收藏' },
        { id: 4, icon: '🔔', name: '消息通知' },
        { id: 5, icon: '⚙️', name: '设置' },
        { id: 6, icon: '❓', name: '帮助与反馈' }
      ]
    }
  },
  methods: {
    handleMenuClick(menu) {
      if (menu.id === 1) {
        uni.navigateTo({ url: '/src/pages/student/resume/resume' })
      } else {
        uni.showToast({ title: menu.name, icon: 'none' })
      }
    },
    goHome() { uni.navigateTo({ url: '/src/pages/student/home/home' }) },
    goJobList() { uni.navigateTo({ url: '/src/pages/student/job/job' }) },
    goRecommend() { uni.navigateTo({ url: '/src/pages/student/recommendation/recommendation' }) },
    goDelivery() { uni.showToast({ title: '投递记录', icon: 'none' }) },
    goInterview() { uni.showToast({ title: '面试记录', icon: 'none' }) }
  }
}
</script>

<style lang="scss" scoped>
/* 设计Tokens - 使用rpx响应式单位 */
$primary: #667eea;
$text-primary: #1A1A1A;
$text-secondary: #5A5A5A;
$text-tertiary: #9E9E9E;
$bg-page: #F8FAFC;
$bg-card: #FFFFFF;

.profile-page {
  min-height: 100vh;
  background: $bg-page;
  padding-bottom: 160rpx;
}

.profile-header {
  position: relative;
  padding: 80rpx 40rpx 120rpx;
  background: linear-gradient(135deg, #667eea, #764ba2);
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
.user-info {
  position: relative;
  display: flex;
  align-items: center;
}
.avatar {
  width: 144rpx;
  height: 144rpx;
  border-radius: 72rpx;
  margin-right: 32rpx;
  border: 6rpx solid rgba(255,255,255,0.5);
}
.user-detail {
  flex: 1;
}
.user-name {
  display: block;
  font-size: 44rpx;
  font-weight: 700;
  color: #fff;
  margin-bottom: 8rpx;
}
.user-school {
  display: block;
  font-size: 26rpx;
  color: rgba(255,255,255,0.8);
  margin-bottom: 20rpx;
}
.user-tags {
  display: flex;
  gap: 16rpx;
}
.tag {
  padding: 8rpx 20rpx;
  background: rgba(255,255,255,0.2);
  border-radius: 24rpx;
  font-size: 22rpx;
  color: #fff;
}

.stats-section {
  display: flex;
  margin: -80rpx 32rpx 0;
  background: $bg-card;
  border-radius: 32rpx;
  padding: 40rpx;
  box-shadow: 0 8rpx 40rpx rgba(0,0,0,0.08);
}
.stat-item {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  border-right: 1px solid #F0F0F0;
  &:last-child { border-right: none; }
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

.menu-section {
  margin: 32rpx;
  background: $bg-card;
  border-radius: 32rpx;
  padding: 0 32rpx;
  box-shadow: 0 4rpx 24rpx rgba(0,0,0,0.04);
}
.menu-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 32rpx 0;
  border-bottom: 1px solid #F5F5F5;
  &:last-child { border-bottom: none; }
}
.menu-left {
  display: flex;
  align-items: center;
}
.menu-icon {
  font-size: 36rpx;
  margin-right: 24rpx;
}
.menu-name {
  font-size: 30rpx;
  color: $text-primary;
}
.menu-arrow {
  font-size: 36rpx;
  color: #E0E0E0;
}

.tabbar {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 140rpx;
  background: $bg-card;
  display: flex;
  box-shadow: 0 -4rpx 24rpx rgba(0,0,0,0.06);
  padding-bottom: env(safe-area-inset-bottom);
}
.tabbar-item {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  .icon {
    font-size: 44rpx;
    margin-bottom: 8rpx;
  }
  text {
    font-size: 22rpx;
    color: $text-tertiary;
  }
  &.active text {
    color: $primary;
  }
}
</style>
