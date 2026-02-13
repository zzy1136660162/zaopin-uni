<template>
  <view class="profile-page">
    <!-- 顶部信息 -->
    <view class="profile-header">
      <view class="header-bg"></view>
      <view class="user-info">
        <view class="avatar-wrapper">
          <image class="avatar" src="/static/logo.png" mode="aspectFill" />
          <view class="avatar-badge">师</view>
        </view>
        <view class="user-detail">
          <text class="user-name">张明辉</text>
          <text class="user-title">计算机学院 · 就业指导教师</text>
          <view class="user-tags">
            <text class="tag">已走访 28 家企业</text>
            <text class="tag">发布岗位 56 个</text>
          </view>
        </view>
      </view>
    </view>

    <!-- 统计卡片 -->
    <view class="stats-section">
      <view class="stat-card">
        <text class="stat-value">156</text>
        <text class="stat-label">推荐学生</text>
      </view>
      <view class="stat-card">
        <text class="stat-value">42</text>
        <text class="stat-label">面试邀请</text>
      </view>
      <view class="stat-card">
        <text class="stat-value">28</text>
        <text class="stat-label">入职人数</text>
      </view>
      <view class="stat-card">
        <text class="stat-value">95%</text>
        <text class="stat-label">满意度</text>
      </view>
    </view>

    <!-- 今日任务 -->
    <view class="task-section">
      <view class="section-title">
        <text class="title-text">今日任务</text>
        <text class="title-more">更多 ›</text>
      </view>
      <view class="task-list">
        <view class="task-item" v-for="task in todayTasks" :key="task.id">
          <view class="task-icon" :class="task.type">{{ task.icon }}</view>
          <view class="task-content">
            <text class="task-title">{{ task.title }}</text>
            <text class="task-desc">{{ task.desc }}</text>
          </view>
          <view class="task-status" :class="task.status">{{ task.statusText }}</view>
        </view>
      </view>
    </view>

    <!-- 功能菜单 -->
    <view class="menu-section">
      <view class="section-title">
        <text class="title-text">功能菜单</text>
      </view>
      <view class="menu-grid">
        <view class="menu-item" v-for="menu in menus" :key="menu.id" @click="handleMenuClick(menu)">
          <view class="menu-icon" :style="{ background: menu.bgColor }">{{ menu.icon }}</view>
          <text class="menu-name">{{ menu.name }}</text>
        </view>
      </view>
    </view>

    <!-- 操作菜单 -->
    <view class="action-section">
      <view class="action-item" v-for="action in actions" :key="action.id" @click="handleActionClick(action)">
        <view class="action-left">
          <text class="action-icon">{{ action.icon }}</text>
          <text class="action-name">{{ action.name }}</text>
        </view>
        <text class="action-arrow">›</text>
      </view>
    </view>

    <!-- 底部Tabbar -->
    <view class="tabbar">
      <view class="tabbar-item" @click="goHome"><text class="icon">🏠</text><text>工作台</text></view>
      <view class="tabbar-item" @click="goVisit"><text class="icon">📍</text><text>走访</text></view>
      <view class="tabbar-item" @click="goEnterprise"><text class="icon">🏢</text><text>企业</text></view>
      <view class="tabbar-item active"><text class="icon">👤</text><text>我的</text></view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      todayTasks: [
        { id: 1, icon: '📋', type: 'interview', title: '审核面试反馈', desc: '字节跳动 - 前端工程师', status: 'pending', statusText: '待处理' },
        { id: 2, icon: '📝', type: 'job', title: '审批岗位申请', desc: '京东科技 - Java开发', status: 'pending', statusText: '待处理' },
        { id: 3, icon: '📞', type: 'contact', title: '企业回访', desc: '美团网络科技', status: 'done', statusText: '已完成' }
      ],
      menus: [
        { id: 1, icon: '📊', name: '我的绩效', bgColor: 'linear-gradient(135deg, #667eea, #764ba2)' },
        { id: 2, icon: '🎯', name: '推荐管理', bgColor: 'linear-gradient(135deg, #f093fb, #f5576c)' },
        { id: 3, icon: '💬', name: '反馈查看', bgColor: 'linear-gradient(135deg, #4facfe, #00f2fe)' },
        { id: 4, icon: '📅', name: '日程安排', bgColor: 'linear-gradient(135deg, #43e97b, #38f9d7)' }
      ],
      actions: [
        { id: 1, icon: '👤', name: '个人资料' },
        { id: 2, icon: '🔔', name: '消息通知' },
        { id: 3, icon: '⚙️', name: '设置' },
        { id: 4, icon: '❓', name: '帮助与反馈' }
      ]
    }
  },
  methods: {
    handleMenuClick(menu) {
      if (menu.id === 2) {
        uni.navigateTo({ url: '/src/pages/teacher/recommend/recommend' })
      } else if (menu.id === 3) {
        uni.navigateTo({ url: '/src/pages/teacher/feedback/feedback' })
      } else {
        uni.showToast({ title: menu.name, icon: 'none' })
      }
    },
    handleActionClick(action) {
      if (action.id === 3) {
        uni.showModal({
          title: '提示',
          content: '确定要退出登录吗？',
          success: (res) => {
            if (res.confirm) {
              uni.reLaunch({ url: '/src/pages/login/login' })
            }
          }
        })
      } else {
        uni.showToast({ title: action.name, icon: 'none' })
      }
    },
    goHome() { uni.navigateTo({ url: '/src/pages/teacher/workbench/workbench' }) },
    goVisit() { uni.navigateTo({ url: '/src/pages/teacher/visit/visit' }) },
    goEnterprise() { uni.navigateTo({ url: '/src/pages/teacher/enterprise/enterprise' }) }
  }
}
</script>

<style lang="scss" scoped>
.profile-page {
  min-height: 100vh;
  background: #F8FAFC;
  padding-bottom: 80px;
}

.profile-header {
  position: relative;
  padding: 30px 20px 40px;
  background: linear-gradient(135deg, #1A73E8 0%, #4A90E2 50%, #00BFA5 100%);
}

.header-bg {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="90" cy="10" r="30" fill="rgba(255,255,255,0.1)"/><circle cx="20" cy="80" r="20" fill="rgba(255,255,255,0.08)"/></svg>');
  background-size: cover;
}

.user-info {
  position: relative;
  display: flex;
  align-items: center;
}

.avatar-wrapper {
  position: relative;
  margin-right: 16px;
}

.avatar {
  width: 72px;
  height: 72px;
  border-radius: 36px;
  border: 3px solid rgba(255, 255, 255, 0.5);
}

.avatar-badge {
  position: absolute;
  bottom: -2px;
  right: -2px;
  width: 22px;
  height: 22px;
  background: #FF9500;
  border-radius: 11px;
  font-size: 12px;
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  border: 2px solid #1A73E8;
}

.user-detail {
  flex: 1;
}

.user-name {
  display: block;
  font-size: 22px;
  font-weight: 700;
  color: #fff;
  margin-bottom: 4px;
}

.user-title {
  display: block;
  font-size: 13px;
  color: rgba(255, 255, 255, 0.85);
  margin-bottom: 10px;
}

.user-tags {
  display: flex;
  gap: 10px;
}

.tag {
  padding: 4px 10px;
  background: rgba(255, 255, 255, 0.2);
  border-radius: 12px;
  font-size: 11px;
  color: #fff;
}

.stats-section {
  display: flex;
  padding: 16px;
  margin: -30px 16px 0;
  background: #fff;
  border-radius: 16px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
}

.stat-card {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 12px 8px;
  border-right: 1px solid #F0F0F0;

  &:last-child {
    border-right: none;
  }
}

.stat-value {
  font-size: 22px;
  font-weight: 700;
  color: #1A73E8;
  margin-bottom: 4px;
}

.stat-label {
  font-size: 11px;
  color: #9E9E9E;
}

.task-section, .menu-section, .action-section {
  margin: 16px;
  background: #fff;
  border-radius: 16px;
  padding: 16px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.04);
}

.section-title {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16px;
}

.title-text {
  font-size: 16px;
  font-weight: 600;
  color: #1A1A1A;
}

.title-more {
  font-size: 13px;
  color: #9E9E9E;
}

.task-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.task-item {
  display: flex;
  align-items: center;
  padding: 12px;
  background: #F8FAFC;
  border-radius: 12px;
}

.task-icon {
  width: 40px;
  height: 40px;
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 18px;
  margin-right: 12px;

  &.interview { background: linear-gradient(135deg, #667eea, #764ba2); }
  &.job { background: linear-gradient(135deg, #f093fb, #f5576c); }
  &.contact { background: linear-gradient(135deg, #43e97b, #38f9d7); }
}

.task-content {
  flex: 1;
}

.task-title {
  display: block;
  font-size: 14px;
  font-weight: 600;
  color: #1A1A1A;
  margin-bottom: 2px;
}

.task-desc {
  font-size: 12px;
  color: #9E9E9E;
}

.task-status {
  padding: 4px 10px;
  font-size: 11px;
  border-radius: 10px;

  &.pending {
    background: rgba(255, 149, 0, 0.1);
    color: #FF9500;
  }

  &.done {
    background: rgba(52, 199, 89, 0.1);
    color: #34C759;
  }
}

.menu-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
}

.menu-item {
  display: flex;
  flex-direction: column;
  align-items: center;
}

.menu-icon {
  width: 48px;
  height: 48px;
  border-radius: 14px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20px;
  margin-bottom: 8px;
}

.menu-name {
  font-size: 12px;
  color: #5A5A5A;
}

.action-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 16px 0;
  border-bottom: 1px solid #F5F5F5;

  &:last-child {
    border-bottom: none;
  }
}

.action-left {
  display: flex;
  align-items: center;
}

.action-icon {
  font-size: 18px;
  margin-right: 12px;
}

.action-name {
  font-size: 15px;
  color: #1A1A1A;
}

.action-arrow {
  font-size: 18px;
  color: #E0E0E0;
}

.tabbar {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 70px;
  background: #fff;
  display: flex;
  box-shadow: 0 -2px 12px rgba(0, 0, 0, 0.06);
  padding-bottom: env(safe-area-inset-bottom);
}

.tabbar-item {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;

  .icon { font-size: 22px; margin-bottom: 4px; }
  text { font-size: 11px; color: #9E9E9E; }

  &.active text { color: #1A73E8; }
}
</style>
