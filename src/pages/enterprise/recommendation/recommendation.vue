<template>
  <view class="recommend-page">
    <!-- 顶部 -->
    <view class="page-header">
      <text class="page-title">推荐简历</text>
    </view>

    <!-- 统计 -->
    <view class="stats-row">
      <view class="stat-item">
        <text class="stat-value">{{ pendingCount }}</text>
        <text class="stat-label">待处理</text>
      </view>
      <view class="stat-item">
        <text class="stat-value">{{ interviewCount }}</text>
        <text class="stat-label">面试中</text>
      </view>
      <view class="stat-item">
        <text class="stat-value">{{ hiredCount }}</text>
        <text class="stat-label">已入职</text>
      </view>
    </view>

    <!-- 列表 -->
    <view class="resume-list">
      <view class="resume-card" v-for="item in resumes" :key="item.id">
        <view class="resume-header">
          <image class="resume-avatar" :src="item.avatar" mode="aspectFill" />
          <view class="resume-info">
            <text class="resume-name">{{ item.name }}</text>
            <text class="resume-school">{{ item.school }} · {{ item.major }}</text>
          </view>
          <view class="status-tag" :class="item.status">{{ item.statusText }}</view>
        </view>

        <view class="resume-content">
          <view class="info-row">
            <text class="label">应聘岗位</text>
            <text class="value">{{ item.jobTitle }}</text>
          </view>
          <view class="info-row">
            <text class="label">期望薪资</text>
            <text class="value salary">{{ item.expectedSalary }}</text>
          </view>
        </view>

        <view class="resume-tags">
          <text class="tag" v-for="tag in item.tags" :key="tag">{{ tag }}</text>
        </view>

        <view class="resume-actions" v-if="item.status === 'pending'">
          <view class="action-btn" @click="handleReject(item.id)">不合适</view>
          <view class="action-btn primary" @click="handleInterview(item.id)">邀请面试</view>
        </view>
        <view class="resume-actions" v-if="item.status === 'interview'">
          <view class="action-btn primary" @click="handleHired(item.id)">确认入职</view>
        </view>
      </view>
    </view>

    <!-- 空状态 -->
    <view class="empty-state" v-if="resumes.length === 0">
      <text class="empty-icon">📋</text>
      <text class="empty-text">暂无推荐简历</text>
    </view>

    <!-- 底部Tabbar -->
    <view class="tabbar">
      <view class="tabbar-item"><text class="icon">🏠</text><text>首页</text></view>
      <view class="tabbar-item"><text class="icon">💼</text><text>岗位</text></view>
      <view class="tabbar-item active"><text class="icon">🎯</text><text>推荐</text></view>
      <view class="tabbar-item"><text class="icon">👤</text><text>我的</text></view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      resumes: [
        { id: 1, name: '李明', avatar: '/static/logo.png', school: '北京软件学院', major: '软件工程', jobTitle: '前端开发工程师', expectedSalary: '15K-25K', status: 'interview', statusText: '面试中', tags: ['Vue', 'React', '本科'] },
        { id: 2, name: '王芳', avatar: '/static/logo.png', school: '信息学院', major: '计算机科学', jobTitle: 'Java开发工程师', expectedSalary: '18K-28K', status: 'pending', statusText: '待处理', tags: ['Java', 'Spring', '本科'] },
        { id: 3, name: '张伟', avatar: '/static/logo.png', school: '软件学院', major: '软件工程', jobTitle: '测试工程师', expectedSalary: '12K-20K', status: 'hired', statusText: '已入职', tags: ['测试', '自动化', '本科'] },
        { id: 4, name: '刘洋', avatar: '/static/logo.png', school: '计算机学院', major: '物联网工程', jobTitle: '前端工程师', expectedSalary: '13K-22K', status: 'pending', statusText: '待处理', tags: ['Vue', '小程序', '本科'] }
      ]
    }
  },
  computed: {
    pendingCount() { return this.resumes.filter(r => r.status === 'pending').length },
    interviewCount() { return this.resumes.filter(r => r.status === 'interview').length },
    hiredCount() { return this.resumes.filter(r => r.status === 'hired').length }
  },
  methods: {
    handleInterview(id) {
      uni.showModal({
        title: '邀请面试',
        content: '确认邀请该同学参加面试？',
        success: (res) => {
          if (res.confirm) {
            const item = this.resumes.find(r => r.id === id)
            if (item) {
              item.status = 'interview'
              item.statusText = '面试中'
            }
            uni.showToast({ title: '已发送面试邀请', icon: 'success' })
          }
        }
      })
    },
    handleReject(id) {
      uni.showToast({ title: '已标记为不合适', icon: 'none' })
    },
    handleHired(id) {
      uni.showModal({
        title: '确认入职',
        content: '确认该同学已入职？',
        success: (res) => {
          if (res.confirm) {
            const item = this.resumes.find(r => r.id === id)
            if (item) {
              item.status = 'hired'
              item.statusText = '已入职'
            }
            uni.showToast({ title: '已确认入职', icon: 'success' })
          }
        }
      })
    }
  }
}
</script>

<style lang="scss" scoped>
/* 设计Tokens - 使用rpx响应式单位 */
$primary: #1A73E8;
$text-primary: #1A1A1A;
$text-secondary: #5A5A5A;
$text-tertiary: #9E9E9E;
$bg-page: #F8FAFC;
$bg-card: #FFFFFF;
$warning: #FF9500;
$success: #34C759;

.recommend-page {
  min-height: 100vh;
  background: $bg-page;
  padding-bottom: 160rpx;
}

.page-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 40rpx 32rpx;
  background: linear-gradient(135deg, #f093fb, #f5576c);
}
.page-title {
  font-size: 40rpx;
  font-weight: 600;
  color: #fff;
}

.stats-row {
  display: flex;
  background: $bg-card;
  padding: 32rpx;
  border-bottom: 1px solid #F0F0F0;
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
  font-size: 48rpx;
  font-weight: 700;
  color: #f093fb;
  margin-bottom: 8rpx;
}
.stat-label {
  font-size: 24rpx;
  color: $text-tertiary;
}

.resume-list {
  padding: 24rpx 32rpx;
}
.resume-card {
  background: $bg-card;
  border-radius: 32rpx;
  padding: 32rpx;
  margin-bottom: 24rpx;
  box-shadow: 0 4rpx 16rpx rgba(0,0,0,0.04);
}

.resume-header {
  display: flex;
  align-items: center;
  margin-bottom: 24rpx;
}
.resume-avatar {
  width: 96rpx;
  height: 96rpx;
  border-radius: 48rpx;
  margin-right: 24rpx;
}
.resume-info {
  flex: 1;
}
.resume-name {
  display: block;
  font-size: 32rpx;
  font-weight: 600;
  color: $text-primary;
  margin-bottom: 8rpx;
}
.resume-school {
  font-size: 24rpx;
  color: $text-tertiary;
}

.status-tag {
  padding: 8rpx 24rpx;
  font-size: 24rpx;
  border-radius: 24rpx;
  &.pending { background: rgba(255,149,0,0.1); color: $warning; }
  &.interview { background: rgba(26,115,232,0.1); color: $primary; }
  &.hired { background: rgba(52,199,89,0.1); color: $success; }
}

.resume-content {
  padding: 24rpx 0;
  border-top: 1px solid #F5F5F5;
  border-bottom: 1px solid #F5F5F5;
}
.info-row {
  display: flex;
  justify-content: space-between;
  padding: 12rpx 0;
}
.label {
  font-size: 26rpx;
  color: $text-tertiary;
}
.value {
  font-size: 26rpx;
  color: $text-primary;
  &.salary { color: $warning; font-weight: 600; }
}

.resume-tags {
  display: flex;
  gap: 16rpx;
  margin-top: 24rpx;
  flex-wrap: wrap;
}
.tag {
  padding: 8rpx 20rpx;
  font-size: 22rpx;
  background: #F0F0F0;
  color: $text-secondary;
  border-radius: 20rpx;
}

.resume-actions {
  display: flex;
  justify-content: flex-end;
  gap: 20rpx;
  margin-top: 24rpx;
}
.action-btn {
  padding: 16rpx 40rpx;
  font-size: 26rpx;
  color: $text-secondary;
  background: #F5F5F5;
  border-radius: 16rpx;
  &.primary {
    background: linear-gradient(135deg, #f093fb, #f5576c);
    color: #fff;
  }
}

.empty-state {
  padding: 120rpx;
  text-align: center;
}
 40rpx.empty-icon {
  font-size: 96rpx;
  display: block;
  margin-bottom: 32rpx;
}
.empty-text {
  font-size: 28rpx;
  color: $text-tertiary;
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
    color: #f093fb;
  }
}
</style>
