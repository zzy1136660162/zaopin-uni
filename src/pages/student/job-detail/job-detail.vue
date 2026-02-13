<template>
  <view class="detail-page">
    <!-- 顶部 -->
    <view class="page-header">
      <view class="status-bar" :style="{ height: statusBarHeight + 'px' }"></view>
      <view class="header-left" @click="goBack">
        <uni-icons type="left" size="20" color="#fff"></uni-icons>
      </view>
      <view class="header-right" @click="toggleFavorite">
        <uni-icons :type="isFavorite ? 'star-filled' : 'star'" size="20" color="#fff"></uni-icons>
      </view>
    </view>

    <!-- 封面图 -->
    <view class="cover-section">
      <view class="company-banner">
        <view class="company-logo">{{ job.companyName.slice(0, 2) }}</view>
        <view class="cover-content">
          <text class="job-title">{{ job.title }}</text>
          <text class="job-salary">{{ job.salary }}</text>
        </view>
      </view>
    </view>

    <!-- 企业信息 -->
    <view class="company-card" @click="goCompanyDetail">
      <view class="company-info">
        <view class="company-logo">{{ job.companyName.slice(0, 2) }}</view>
        <view class="company-detail">
          <text class="company-name">{{ job.companyName }}</text>
          <text class="company-meta">{{ job.companyIndustry }} · {{ job.companyScale }}人</text>
        </view>
      </view>
      <uni-icons type="arrowright" size="16" color="#9E9E9E"></uni-icons>
    </view>

    <!-- 职位信息 -->
    <view class="section">
      <view class="section-title">职位信息</view>
      <view class="info-grid">
        <view class="info-item">
          <uni-icons type="location" size="18" color="#1A73E8"></uni-icons>
          <text class="info-label">工作地点</text>
          <text class="info-value">{{ job.location }}</text>
        </view>
        <view class="info-item">
          <uni-icons type="flag" size="18" color="#1A73E8"></uni-icons>
          <text class="info-label">职位类型</text>
          <text class="info-value">{{ job.type }}</text>
        </view>
        <view class="info-item">
          <uni-icons type="calendar" size="18" color="#1A73E8"></uni-icons>
          <text class="info-label">发布日期</text>
          <text class="info-value">{{ job.publishTime }}</text>
        </view>
        <view class="info-item">
          <uni-icons type="person" size="18" color="#1A73E8"></uni-icons>
          <text class="info-label">招聘人数</text>
          <text class="info-value">{{ job.hiringCount }}人</text>
        </view>
      </view>
    </view>

    <!-- 岗位要求 -->
    <view class="section">
      <view class="section-title">岗位要求</view>
      <view class="requirement-list">
        <view class="req-item" v-for="(req, index) in job.requirements" :key="index">
          <text class="req-bullet">·</text>
          <text class="req-text">{{ req }}</text>
        </view>
      </view>
    </view>

    <!-- 技能标签 -->
    <view class="section">
      <view class="section-title">技能要求</view>
      <view class="skill-tags">
        <text class="skill-tag" v-for="skill in job.skills" :key="skill">{{ skill }}</text>
      </view>
    </view>

    <!-- 薪资福利 -->
    <view class="section">
      <view class="section-title">薪资福利</view>
      <view class="benefit-list">
        <view class="benefit-item" v-for="benefit in job.benefits" :key="benefit">
          <uni-icons type="checkmark" size="14" color="#34C759"></uni-icons>
          <text class="benefit-text">{{ benefit }}</text>
        </view>
      </view>
    </view>

    <!-- 底部操作 -->
    <view class="bottom-bar">
      <view class="bar-btn chat" @click="handleChat">
        <uni-icons type="chat" size="18" color="#1A73E8"></uni-icons>
        <text class="text-primary">咨询</text>
      </view>
      <view class="bar-btn primary" @click="handleApply">
        <text>立即投递</text>
      </view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      statusBarHeight: 20,
      jobId: null,
      isFavorite: false,
      job: {
        id: 1,
        title: '前端开发工程师',
        salary: '20K-35K',
        companyName: '腾讯科技',
        companyIndustry: '互联网',
        companyScale: 10000,
        location: '深圳市南山区',
        type: '全职',
        publishTime: '2024-01-18',
        hiringCount: 5,
        requirements: [
          '本科及以上学历，计算机相关专业',
          '3年以上前端开发经验',
          '熟悉Vue、React框架，有大型项目经验',
          '具备良好的代码规范和文档能力',
          '有移动端和小程序开发经验优先'
        ],
        skills: ['Vue', 'React', 'TypeScript', '小程序', 'Node.js'],
        benefits: ['六险一金', '带薪年假', '弹性工作', '定期体检', '餐补', '房补', '股票期权']
      }
    }
  },
  onLoad(options) {
    const systemInfo = uni.getSystemInfoSync()
    this.statusBarHeight = systemInfo.statusBarHeight || 20

    if (options.id) {
      this.jobId = options.id
    }
  },
  methods: {
    goBack() {
      uni.navigateBack()
    },
    toggleFavorite() {
      this.isFavorite = !this.isFavorite
      uni.showToast({
        title: this.isFavorite ? '已收藏' : '已取消收藏',
        icon: 'none'
      })
    },
    goCompanyDetail() {
      uni.navigateTo({ url: '/src/pages/student/company/company' })
    },
    handleChat() {
      uni.showToast({ title: '正在连接HR...', icon: 'none' })
    },
    handleApply() {
      uni.showModal({
        title: '确认投递',
        content: '确定要投递该岗位吗？',
        success: (res) => {
          if (res.confirm) {
            uni.showToast({ title: '投递成功', icon: 'success' })
          }
        }
      })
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
  padding-bottom: 48rpx;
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

/* 封面 */
.cover-section {
  margin-top: -80rpx;
  padding: 0 32rpx;
  position: relative;
  z-index: 2;
}

.company-banner {
  background: linear-gradient(135deg, #1A73E8, #4A90E2);
  border-radius: 24rpx;
  padding: 40rpx;
  display: flex;
  align-items: center;
  box-shadow: 0 8rpx 32rpx rgba(26, 115, 232, 0.3);
}

.company-logo {
  width: 120rpx;
  height: 120rpx;
  background: rgba(255,255,255,0.2);
  border-radius: 24rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 36rpx;
  font-weight: 600;
  color: #fff;
  margin-right: 24rpx;
}

.cover-content {
  flex: 1;
}

.job-title {
  display: block;
  font-size: 36rpx;
  font-weight: 600;
  color: #fff;
  margin-bottom: 12rpx;
}

.job-salary {
  font-size: 32rpx;
  font-weight: 700;
  color: #FFD700;
}

/* 企业卡片 */
.company-card {
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: $bg-card;
  margin: 32rpx;
  padding: 24rpx;
  border-radius: 20rpx;
  box-shadow: 0 4rpx 16rpx rgba(0,0,0,0.04);
}

.company-info {
  display: flex;
  align-items: center;
  flex: 1;
}

.company-detail {
  flex: 1;
}

.company-name {
  display: block;
  font-size: 30rpx;
  font-weight: 600;
  color: $text-primary;
  margin-bottom: 8rpx;
}

.company-meta {
  font-size: 24rpx;
  color: $text-tertiary;
}

/* 通用区块 */
.section {
  background: $bg-card;
  margin: 0 32rpx;
  padding: 32rpx;
  border-radius: 20rpx;
  box-shadow: 0 4rpx 16rpx rgba(0,0,0,0.04);
}

.section-title {
  font-size: 30rpx;
  font-weight: 600;
  color: $text-primary;
  margin-bottom: 24rpx;
}

/* 信息网格 */
.info-grid {
  display: flex;
  flex-wrap: wrap;
}

.info-item {
  width: 50%;
  display: flex;
  align-items: center;
  margin-bottom: 24rpx;
}

.info-label {
  margin-left: 12rpx;
  font-size: 24rpx;
  color: $text-tertiary;
  width: 120rpx;
}

.info-value {
  flex: 1;
  font-size: 26rpx;
  color: $text-primary;
  font-weight: 500;
}

/* 要求列表 */
.requirement-list {
  display: flex;
  flex-direction: column;
}

.req-item {
  display: flex;
  margin-bottom: 16rpx;
}

.req-bullet {
  color: $primary;
  margin-right: 12rpx;
  font-weight: 600;
}

.req-text {
  flex: 1;
  font-size: 28rpx;
  color: $text-secondary;
  line-height: 1.6;
}

/* 技能标签 */
.skill-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 16rpx;
}

.skill-tag {
  padding: 12rpx 24rpx;
  background: rgba(26,115,232,0.1);
  color: $primary;
  font-size: 26rpx;
  border-radius: 16rpx;
}

/* 福利列表 */
.benefit-list {
  display: flex;
  flex-wrap: wrap;
  gap: 16rpx;
}

.benefit-item {
  display: flex;
  align-items: center;
  width: 48%;
  margin-bottom: 16rpx;
}

.benefit-text {
  margin-left: 8rpx;
  font-size: 26rpx;
  color: $text-secondary;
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

  &.chat {
    background: $bg-page;
    margin-right: 16rpx;
  }

  &.primary {
    background: linear-gradient(135deg, $primary, #4A90E2);
    color: #fff;
  }

  .text-primary { color: $primary; }
}
</style>
