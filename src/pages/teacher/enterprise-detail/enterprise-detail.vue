<template>
  <view class="detail-page">
    <!-- 顶部 -->
    <view class="page-header">
      <view class="status-bar" :style="{ height: statusBarHeight + 'px' }"></view>
      <view class="header-left" @click="goBack">
        <uni-icons type="left" size="20" color="#fff"></uni-icons>
      </view>
      <text class="page-title">企业详情</text>
      <view class="header-right" @click="showActionMenu">
        <uni-icons type="more" size="20" color="#fff"></uni-icons>
      </view>
    </view>

    <!-- 企业基本信息 -->
    <view class="company-card">
      <view class="company-header">
        <view class="company-logo">{{ company.name.slice(0, 2) }}</view>
        <view class="company-info">
          <text class="company-name">{{ company.name }}</text>
          <text class="company-industry">{{ company.industry }}</text>
        </view>
        <view class="company-status" :class="company.status">{{ company.statusText }}</view>
      </view>

      <view class="company-desc">
        <text class="desc-text">{{ company.description }}</text>
      </view>

      <view class="info-list">
        <view class="info-item">
          <uni-icons type="location" size="16" color="#9E9E9E"></uni-icons>
          <text class="info-text">{{ company.address }}</text>
        </view>
        <view class="info-item">
          <uni-icons type="phone" size="16" color="#9E9E9E"></uni-icons>
          <text class="info-text">{{ company.contact }} · {{ company.phone }}</text>
        </view>
        <view class="info-item">
          <uni-icons type="person" size="16" color="#9E9E9E"></uni-icons>
          <text class="info-text">规模 {{ company.scale }}人</text>
        </view>
      </view>
    </view>

    <!-- 数据统计 -->
    <view class="stats-section">
      <view class="stat-item">
        <text class="stat-value">{{ company.visitCount }}</text>
        <text class="stat-label">走访次数</text>
      </view>
      <view class="stat-item">
        <text class="stat-value">{{ company.jobCount }}</text>
        <text class="stat-label">岗位数</text>
      </view>
      <view class="stat-item">
        <text class="stat-value">{{ company.hiredCount }}</text>
        <text class="stat-label">入职人数</text>
      </view>
    </view>

    <!-- 岗位列表 -->
    <view class="section">
      <view class="section-header">
        <text class="section-title">在招岗位</text>
        <text class="section-more" @click="goJobList">全部 {{ company.jobCount }} 个 ›</text>
      </view>

      <view class="job-list">
        <view class="job-card" v-for="job in company.jobs" :key="job.id" @click="goJobDetail(job.id)">
          <view class="job-header">
            <text class="job-title">{{ job.title }}</text>
            <text class="job-salary">{{ job.salary }}</text>
          </view>
          <view class="job-tags">
            <text class="tag" v-for="tag in job.tags" :key="tag">{{ tag }}</text>
          </view>
          <view class="job-footer">
            <text class="resume-count">{{ job.resumeCount }}份简历</text>
            <text class="update-time">{{ job.updateTime }}</text>
          </view>
        </view>
      </view>
    </view>

    <!-- 走访记录 -->
    <view class="section">
      <view class="section-header">
        <text class="section-title">走访记录</text>
        <text class="section-more" @click="goVisitList">全部 ›</text>
      </view>

      <view class="visit-list" v-if="company.visits && company.visits.length > 0">
        <view class="visit-card" v-for="visit in company.visits" :key="visit.id">
          <view class="visit-dot" :class="{ active: visit.status === 'completed' }"></view>
          <view class="visit-content">
            <text class="visit-title">{{ visit.title }}</text>
            <text class="visit-time">{{ visit.time }}</text>
            <text class="visit-result" v-if="visit.result">{{ visit.result }}</text>
          </view>
        </view>
      </view>
      <view class="empty-state" v-else>
        <text class="empty-text">暂无走访记录</text>
      </view>
    </view>

    <!-- 底部操作 -->
    <view class="bottom-bar">
      <view class="bar-btn secondary" @click="makeCall">
        <uni-icons type="phone" size="18" color="#1A73E8"></uni-icons>
        <text class="text-primary">联系企业</text>
      </view>
      <view class="bar-btn primary" @click="goVisit">
        <uni-icons type="location" size="18" color="#fff"></uni-icons>
        <text>发起走访</text>
      </view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      statusBarHeight: 20,
      companyId: null,
      company: {
        id: 1,
        name: '腾讯科技',
        industry: '互联网',
        status: 'active',
        statusText: '合作中',
        description: '腾讯科技是一家专注于互联网服务的科技公司，提供云服务、游戏、社交等多种产品和服务。',
        address: '深圳市南山区科技园',
        contact: '张经理',
        phone: '138****8888',
        scale: 10000,
        visitCount: 5,
        jobCount: 8,
        hiredCount: 12,
        jobs: [
          { id: 1, title: '前端开发工程师', salary: '20K-35K', tags: ['Vue', 'React'], resumeCount: 28, updateTime: '2小时前' },
          { id: 2, title: 'Java开发工程师', salary: '25K-40K', tags: ['Java', 'Spring'], resumeCount: 15, updateTime: '1天前' }
        ],
        visits: [
          { id: 1, title: '走访完成 - 洽谈合作', time: '2024-01-15', status: 'completed', result: '达成合作意向' },
          { id: 2, title: '岗位需求对接', time: '2024-01-10', status: 'completed', result: '新增3个岗位' }
        ]
      }
    }
  },
  onLoad(options) {
    const systemInfo = uni.getSystemInfoSync()
    this.statusBarHeight = systemInfo.statusBarHeight || 20

    if (options.id) {
      this.companyId = options.id
      this.loadCompanyDetail()
    }
  },
  methods: {
    goBack() {
      uni.navigateBack()
    },
    showActionMenu() {
      uni.showActionSheet({
        itemList: ['编辑企业', '删除企业', '取消关注'],
        success: (res) => {
          uni.showToast({ title: '操作成功', icon: 'success' })
        }
      })
    },
    loadCompanyDetail() {
      // 模拟加载企业详情
    },
    goJobList() {
      uni.navigateTo({ url: '/src/pages/teacher/job/job' })
    },
    goJobDetail(id) {
      uni.navigateTo({ url: `/src/pages/teacher/job-detail/job-detail?id=${id}` })
    },
    goVisitList() {
      uni.navigateTo({ url: '/src/pages/teacher/visit/visit' })
    },
    makeCall() {
      uni.makePhoneCall({
        phoneNumber: this.company.phone
      })
    },
    goVisit() {
      uni.navigateTo({ url: '/src/pages/teacher/visit-form/visit-form' })
    }
  }
}
</script>

<style lang="scss" scoped>
/* 设计Tokens */
$primary: #1A73E8;
$text-primary: #1A1A1A;
$text-secondary: #5A5A5A;
$text-tertiary: #9E9E9E;
$bg-page: #F5F5F7;
$bg-card: #FFFFFF;
$success: #34C759;

.detail-page {
  min-height: 100vh;
  background: $bg-page;
  padding-bottom: 160rpx;
}

/* 顶部 */
.page-header {
  position: relative;
  background: linear-gradient(135deg, #1A73E8, #4A90E2);
  padding-bottom: 32rpx;
}

.status-bar {
  width: 100%;
}

.header-left, .header-right {
  position: absolute;
  top: calc(env(safe-area-inset-top) + 16rpx);
  width: 80rpx;
  height: 80rpx;
  display: flex;
  align-items: center;
  justify-content: center;
}

.header-left { left: 16rpx; }
.header-right { right: 16rpx; }

.page-title {
  display: block;
  text-align: center;
  font-size: 36rpx;
  font-weight: 600;
  color: #fff;
  padding-top: calc(env(safe-area-inset-top) + 16rpx);
}

/* 企业卡片 */
.company-card {
  background: $bg-card;
  margin: 32rpx;
  padding: 32rpx;
  border-radius: 24rpx;
  box-shadow: 0 4rpx 16rpx rgba(0,0,0,0.04);
}

.company-header {
  display: flex;
  align-items: center;
  margin-bottom: 24rpx;
}

.company-logo {
  width: 96rpx;
  height: 96rpx;
  background: linear-gradient(135deg, #1A73E8, #4A90E2);
  border-radius: 20rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 32rpx;
  font-weight: 600;
  color: #fff;
  margin-right: 24rpx;
}

.company-info {
  flex: 1;
}

.company-name {
  display: block;
  font-size: 32rpx;
  font-weight: 600;
  color: $text-primary;
  margin-bottom: 8rpx;
}

.company-industry {
  font-size: 26rpx;
  color: $text-tertiary;
}

.company-status {
  padding: 8rpx 20rpx;
  font-size: 24rpx;
  border-radius: 20rpx;

  &.active { background: rgba(52,199,89,0.1); color: $success; }
  &.inactive { background: rgba(158,158,158,0.1); color: $text-tertiary; }
}

.company-desc {
  padding: 24rpx 0;
  border-top: 1px solid #F5F5F5;
  border-bottom: 1px solid #F5F5F5;
  margin-bottom: 24rpx;
}

.desc-text {
  font-size: 28rpx;
  color: $text-secondary;
  line-height: 1.6;
}

.info-list {
  display: flex;
  flex-direction: column;
  gap: 16rpx;
}

.info-item {
  display: flex;
  align-items: center;
}

.info-text {
  margin-left: 16rpx;
  font-size: 26rpx;
  color: $text-secondary;
}

/* 统计 */
.stats-section {
  display: flex;
  background: $bg-card;
  margin: 0 32rpx 32rpx;
  padding: 32rpx;
  border-radius: 24rpx;
  box-shadow: 0 4rpx 16rpx rgba(0,0,0,0.04);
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
  font-size: 40rpx;
  font-weight: 700;
  color: $primary;
  margin-bottom: 8rpx;
}

.stat-label {
  font-size: 24rpx;
  color: $text-tertiary;
}

/* 通用区块 */
.section {
  margin-bottom: 32rpx;
}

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

.section-more {
  font-size: 26rpx;
  color: $text-tertiary;
}

/* 岗位列表 */
.job-list {
  padding: 0 32rpx;
}

.job-card {
  background: $bg-card;
  border-radius: 20rpx;
  padding: 24rpx;
  margin-bottom: 16rpx;
  box-shadow: 0 4rpx 16rpx rgba(0,0,0,0.04);
}

.job-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16rpx;
}

.job-title {
  font-size: 30rpx;
  font-weight: 600;
  color: $text-primary;
}

.job-salary {
  font-size: 28rpx;
  font-weight: 600;
  color: #FF9500;
}

.job-tags {
  display: flex;
  gap: 12rpx;
  margin-bottom: 16rpx;
}

.tag {
  padding: 6rpx 16rpx;
  font-size: 22rpx;
  background: #F0F0F0;
  color: $text-secondary;
  border-radius: 12rpx;
}

.job-footer {
  display: flex;
  justify-content: space-between;
  font-size: 24rpx;
  color: $text-tertiary;
}

/* 走访记录 */
.visit-list {
  padding: 0 32rpx;
}

.visit-card {
  display: flex;
  background: $bg-card;
  border-radius: 20rpx;
  padding: 24rpx;
  margin-bottom: 16rpx;
}

.visit-dot {
  width: 16rpx;
  height: 16rpx;
  background: #E0E0E0;
  border-radius: 50%;
  margin-right: 20rpx;
  margin-top: 8rpx;
  flex-shrink: 0;

  &.active { background: $success; }
}

.visit-content {
  flex: 1;
}

.visit-title {
  display: block;
  font-size: 28rpx;
  font-weight: 500;
  color: $text-primary;
  margin-bottom: 8rpx;
}

.visit-time {
  font-size: 24rpx;
  color: $text-tertiary;
}

.visit-result {
  display: block;
  font-size: 24rpx;
  color: $success;
  margin-top: 8rpx;
}

.empty-state {
  padding: 48rpx;
  text-align: center;
}

.empty-text {
  font-size: 26rpx;
  color: $text-tertiary;
}

/* 底部操作 */
.bottom-bar {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  display: flex;
  background: $bg-card;
  padding: 24rpx 32rpx;
  padding-bottom: calc(24rpx + env(safe-area-inset-bottom));
  box-shadow: 0 -4rpx 24rpx rgba(0,0,0,0.06);
}

.bar-btn {
  flex: 1;
  height: 96rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 48rpx;
  font-size: 30rpx;
  font-weight: 500;

  &.secondary {
    background: $bg-page;
    color: $text-secondary;
    margin-right: 16rpx;
  }

  &.primary {
    background: linear-gradient(135deg, $primary, #4A90E2);
    color: #fff;
  }

  .text-primary { color: $primary; }
}
</style>
