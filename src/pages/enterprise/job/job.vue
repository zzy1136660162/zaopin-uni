<template>
  <view class="job-page">
    <!-- 顶部 -->
    <view class="page-header">
      <text class="page-title">岗位管理</text>
      <view class="add-btn" @click="goAddJob">
        <text class="add-icon">+</text>
      </view>
    </view>

    <!-- 统计 -->
    <view class="stats-row">
      <view class="stat-item">
        <text class="stat-value">{{ totalJobs }}</text>
        <text class="stat-label">全部岗位</text>
      </view>
      <view class="stat-item">
        <text class="stat-value">{{ onlineJobs }}</text>
        <text class="stat-label">招聘中</text>
      </view>
      <view class="stat-item">
        <text class="stat-value">{{ totalResumes }}</text>
        <text class="stat-label">收到简历</text>
      </view>
    </view>

    <!-- 列表 -->
    <view class="job-list">
      <view class="job-card" v-for="job in jobs" :key="job.id">
        <view class="job-header">
          <view class="job-info">
            <text class="job-title">{{ job.title }}</text>
            <text class="job-salary">{{ job.salary }}</text>
          </view>
          <view class="status-tag" :class="job.status">{{ job.statusText }}</view>
        </view>

        <view class="job-content">
          <view class="info-row">
            <text class="label">招聘人数</text>
            <text class="value">{{ job.count }}人</text>
          </view>
          <view class="info-row">
            <text class="label">收到简历</text>
            <text class="value highlight">{{ job.resumeCount }}份</text>
          </view>
          <view class="info-row">
            <text class="label">更新日期</text>
            <text class="value">{{ job.updateTime }}</text>
          </view>
        </view>

        <view class="job-tags" v-if="job.tags && job.tags.length">
          <text class="tag" v-for="tag in job.tags" :key="tag">{{ tag }}</text>
        </view>

        <view class="job-actions">
          <view class="action-btn" @click="goDetail(job.id)">查看</view>
          <view class="action-btn" @click="goResumeList(job.id)">简历</view>
          <view class="action-btn primary" v-if="job.status === 'online'" @click="handleOffline(job.id)">下架</view>
          <view class="action-btn primary" v-else @click="handleOnline(job.id)">发布</view>
        </view>
      </view>
    </view>

    <!-- 空状态 -->
    <view class="empty-state" v-if="jobs.length === 0">
      <text class="empty-icon">💼</text>
      <text class="empty-text">暂无岗位</text>
      <view class="empty-btn" @click="goAddJob">发布岗位</view>
    </view>

    <!-- 底部Tabbar -->
    <view class="tabbar">
      <view class="tabbar-item active"><text class="icon">🏠</text><text>首页</text></view>
      <view class="tabbar-item"><text class="icon">💼</text><text>岗位</text></view>
      <view class="tabbar-item"><text class="icon">🎯</text><text>推荐</text></view>
      <view class="tabbar-item"><text class="icon">👤</text><text>我的</text></view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      jobs: [
        { id: 1, title: '前端开发工程师', salary: '20K-35K', count: 5, resumeCount: 28, status: 'online', statusText: '招聘中', tags: ['Vue', 'React', 'TypeScript'], updateTime: '2小时前' },
        { id: 2, title: 'Java开发工程师', salary: '25K-40K', count: 3, resumeCount: 15, status: 'online', statusText: '招聘中', tags: ['Java', 'Spring Boot'], updateTime: '1天前' },
        { id: 3, title: '产品经理', salary: '25K-45K', count: 2, resumeCount: 8, status: 'offline', statusText: '已下架', tags: ['产品设计', '需求分析'], updateTime: '3天前' },
        { id: 4, title: '测试工程师', salary: '15K-25K', count: 4, resumeCount: 12, status: 'online', statusText: '招聘中', tags: ['功能测试', '自动化'], updateTime: '5天前' }
      ]
    }
  },
  computed: {
    totalJobs() { return this.jobs.length },
    onlineJobs() { return this.jobs.filter(j => j.status === 'online').length },
    totalResumes() { return this.jobs.reduce((sum, j) => sum + j.resumeCount, 0) }
  },
  methods: {
    goAddJob() {
      uni.navigateTo({ url: '/src/pages/enterprise/job-edit/job-edit' })
    },
    goDetail(id) {
      uni.navigateTo({ url: `/src/pages/enterprise/job-edit/job-edit?id=${id}` })
    },
    goResumeList(id) {
      uni.showToast({ title: '简历列表', icon: 'none' })
    },
    handleOnline(id) {
      const job = this.jobs.find(j => j.id === id)
      if (job) {
        job.status = 'online'
        job.statusText = '招聘中'
        uni.showToast({ title: '已发布', icon: 'success' })
      }
    },
    handleOffline(id) {
      uni.showModal({
        title: '确认下架',
        content: '确定要下架该岗位吗？',
        success: (res) => {
          if (res.confirm) {
            const job = this.jobs.find(j => j.id === id)
            if (job) {
              job.status = 'offline'
              job.statusText = '已下架'
            }
            uni.showToast({ title: '已下架', icon: 'success' })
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

.job-page {
  min-height: 100vh;
  background: $bg-page;
  padding-bottom: 160rpx;
}

.page-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 40rpx 32rpx;
  background: linear-gradient(135deg, $primary, #4A90E2);
}
.page-title {
  font-size: 40rpx;
  font-weight: 600;
  color: #fff;
}
.add-btn {
  width: 72rpx;
  height: 72rpx;
  background: rgba(255,255,255,0.2);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
}
.add-icon {
  font-size: 48rpx;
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
  color: $primary;
  margin-bottom: 8rpx;
}
.stat-label {
  font-size: 24rpx;
  color: $text-tertiary;
}

.job-list {
  padding: 24rpx 32rpx;
}
.job-card {
  background: $bg-card;
  border-radius: 32rpx;
  padding: 32rpx;
  margin-bottom: 24rpx;
  box-shadow: 0 4rpx 16rpx rgba(0,0,0,0.04);
}

.job-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 24rpx;
}
.job-info {
  flex: 1;
}
.job-title {
  display: block;
  font-size: 32rpx;
  font-weight: 600;
  color: $text-primary;
  margin-bottom: 12rpx;
}
.job-salary {
  font-size: 32rpx;
  font-weight: 700;
  color: $warning;
}

.status-tag {
  padding: 8rpx 24rpx;
  font-size: 24rpx;
  border-radius: 24rpx;
  &.online { background: rgba(52,199,89,0.1); color: $success; }
  &.offline { background: rgba(158,158,158,0.1); color: $text-tertiary; }
}

.job-content {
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
  &.highlight { color: $primary; font-weight: 600; }
}

.job-tags {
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

.job-actions {
  display: flex;
  justify-content: flex-end;
  gap: 20rpx;
  margin-top: 24rpx;
}
.action-btn {
  padding: 16rpx 32rpx;
  font-size: 26rpx;
  color: $text-secondary;
  background: #F5F5F5;
  border-radius: 16rpx;
  &.primary {
    background: linear-gradient(135deg, $primary, #4A90E2);
    color: #fff;
  }
}

.empty-state {
  padding: 120rpx;
  text-align: center;
}
.empty-icon {
  font-size: 96rpx;
  display: block;
  margin-bottom: 32rpx;
}
.empty-text {
  font-size: 28rpx;
  color: $text-tertiary;
  display: block;
  margin-bottom: 40rpx;
}
.empty-btn {
  display: inline-block;
  padding: 24rpx 64rpx;
  background: linear-gradient(135deg, $primary, #4A90E2);
  color: #fff;
  border-radius: 48rpx;
  font-size: 28rpx;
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
