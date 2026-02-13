<template>
  <view class="home-page">
    <!-- 顶部 -->
    <view class="page-header">
      <view class="header-content">
        <view class="user-info">
          <image class="avatar" src="/static/logo.png" mode="aspectFill" />
          <view class="user-text">
            <text class="greeting">你好，</text>
            <text class="username">李明同学</text>
          </view>
        </view>
        <view class="header-action" @click="goProfile">
          <text class="icon">⚙️</text>
        </view>
      </view>
    </view>

    <!-- 简历状态 -->
    <view class="resume-status-card">
      <view class="status-header">
        <text class="status-title">简历完善度</text>
        <text class="status-value">85%</text>
      </view>
      <view class="progress-bar">
        <view class="progress-fill" style="width: 85%"></view>
      </view>
      <view class="status-tips" @click="goResumeEdit">
        <text>完善简历获得更多面试机会</text>
        <text class="arrow">›</text>
      </view>
    </view>

    <!-- 数据统计 -->
    <view class="stats-section">
      <view class="stat-item" @click="goRecommend">
        <text class="stat-icon">🎯</text>
        <text class="stat-value">{{ stats.recommendCount }}</text>
        <text class="stat-label">推荐</text>
      </view>
      <view class="stat-item" @click="goInterview">
        <text class="stat-icon">📋</text>
        <text class="stat-value">{{ stats.interviewCount }}</text>
        <text class="stat-label">面试</text>
      </view>
      <view class="stat-item">
        <text class="stat-icon">📮</text>
        <text class="stat-value">{{ stats.deliveryCount }}</text>
        <text class="stat-label">投递</text>
      </view>
      <view class="stat-item">
        <text class="stat-icon">❤️</text>
        <text class="stat-value">{{ stats.likeCount }}</text>
        <text class="stat-label">收藏</text>
      </view>
    </view>

    <!-- 快捷功能 -->
    <view class="quick-actions">
      <view class="action-item" v-for="action in quickActions" :key="action.id" @click="handleAction(action)">
        <view class="action-icon" :style="{ background: action.bgColor }">{{ action.icon }}</view>
        <text class="action-name">{{ action.name }}</text>
      </view>
    </view>

    <!-- 推荐岗位 -->
    <view class="recommend-section">
      <view class="section-header">
        <text class="section-title">为你推荐</text>
        <text class="section-more" @click="goJobList">更多 ›</text>
      </view>
      <view class="job-list">
        <view class="job-card" v-for="job in recommendJobs" :key="job.id" @click="goJobDetail(job.id)">
          <view class="job-header">
            <text class="job-title">{{ job.title }}</text>
            <text class="job-salary">{{ job.salary }}</text>
          </view>
          <view class="job-company">{{ job.companyName }}</view>
          <view class="job-tags">
            <text class="tag" v-for="tag in job.tags" :key="tag">{{ tag }}</text>
          </view>
          <view class="job-footer">
            <text class="job-location">📍 {{ job.location }}</text>
            <text class="job-time">{{ job.updateTime }}</text>
          </view>
        </view>
      </view>
    </view>

    <!-- 底部Tabbar -->
    <view class="tabbar">
      <view class="tabbar-item active"><text class="icon">🏠</text><text>首页</text></view>
      <view class="tabbar-item" @click="goJobList"><text class="icon">💼</text><text>岗位</text></view>
      <view class="tabbar-item" @click="goRecommend"><text class="icon">🎯</text><text>推荐</text></view>
      <view class="tabbar-item" @click="goProfile"><text class="icon">👤</text><text>我的</text></view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      stats: {
        recommendCount: 5,
        interviewCount: 3,
        deliveryCount: 12,
        likeCount: 8
      },
      quickActions: [
        { id: 1, icon: '📄', name: '我的简历', bgColor: 'linear-gradient(135deg, #667eea, #764ba2)' },
        { id: 2, icon: '🔍', name: '岗位搜索', bgColor: 'linear-gradient(135deg, #f093fb, #f5576c)' },
        { id: 3, icon: '📋', name: '面试安排', bgColor: 'linear-gradient(135deg, #4facfe, #00f2fe)' },
        { id: 4, icon: '💬', name: '消息', bgColor: 'linear-gradient(135deg, #43e97b, #38f9d7)' }
      ],
      recommendJobs: [
        { id: 1, title: '前端开发工程师', companyName: '字节跳动', salary: '20K-35K', location: '北京', tags: ['Vue', 'React'], updateTime: '刚刚发布' },
        { id: 2, title: 'Java开发工程师', companyName: '阿里云', salary: '25K-40K', location: '杭州', tags: ['Java', 'Spring'], updateTime: '2小时前' },
        { id: 3, title: '测试工程师', companyName: '京东科技', salary: '15K-25K', location: '北京', tags: ['功能测试', '自动化'], updateTime: '5小时前' }
      ]
    }
  },
  methods: {
    handleAction(action) {
      if (action.id === 1) {
        this.goResumeEdit()
      } else if (action.id === 2) {
        this.goJobList()
      } else {
        uni.showToast({ title: action.name, icon: 'none' })
      }
    },
    goProfile() { uni.navigateTo({ url: '/src/pages/student/profile/profile' }) },
    goResumeEdit() { uni.navigateTo({ url: '/src/pages/student/resume-edit/resume-edit' }) },
    goJobList() { uni.navigateTo({ url: '/src/pages/student/job/job' }) },
    goJobDetail(id) { uni.navigateTo({ url: `/src/pages/student/job-detail/job-detail?id=${id}` }) },
    goRecommend() { uni.navigateTo({ url: '/src/pages/student/recommendation/recommendation' }) },
    goInterview() { uni.showToast({ title: '面试记录', icon: 'none' }) }
  }
}
</script>

<style lang="scss" scoped>
.home-page { min-height: 100vh; background: #F8FAFC; padding-bottom: 80px; }

.page-header {
  background: linear-gradient(135deg, #1A73E8 0%, #4A90E2 100%);
  padding: 50px 20px 30px;
}

.header-content { display: flex; justify-content: space-between; align-items: center; }
.user-info { display: flex; align-items: center; }
.avatar { width: 52px; height: 52px; border-radius: 26px; margin-right: 12px; border: 2px solid rgba(255,255,255,0.3); }
.user-text { display: flex; flex-direction: column; }
.greeting { font-size: 14px; color: rgba(255,255,255,0.8); }
.username { font-size: 20px; font-weight: 600; color: #fff; }
.header-action { width: 40px; height: 40px; background: rgba(255,255,255,0.2); border-radius: 20px; display: flex; align-items: center; justify-content: center;
  .icon { font-size: 18px; }
}

.resume-status-card {
  background: #fff; border-radius: 16px; margin: -20px 16px 16px; padding: 16px;
  box-shadow: 0 4px 20px rgba(0,0,0,0.08);
}

.status-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
.status-title { font-size: 14px; color: #5A5A5A; }
.status-value { font-size: 20px; font-weight: 700; color: #1A73E8; }

.progress-bar { height: 8px; background: #F0F0F0; border-radius: 4px; overflow: hidden; margin-bottom: 12px; }
.progress-fill { height: 100%; background: linear-gradient(90deg, #1A73E8, #4A90E2); border-radius: 4px; }

.status-tips { display: flex; justify-content: space-between; align-items: center; font-size: 12px; color: #9E9E9E;
  .arrow { font-size: 16px; color: #1A73E8; }
}

.stats-section { display: flex; padding: 16px; gap: 12px; }
.stat-item {
  flex: 1; background: #fff; border-radius: 12px; padding: 16px 8px;
  display: flex; flex-direction: column; align-items: center;
  box-shadow: 0 2px 8px rgba(0,0,0,0.04);
}

.stat-icon { font-size: 24px; margin-bottom: 8px; }
.stat-value { font-size: 20px; font-weight: 700; color: #1A1A1A; margin-bottom: 4px; }
.stat-label { font-size: 11px; color: #9E9E9E; }

.quick-actions { display: flex; padding: 0 16px 16px; gap: 12px; }
.action-item {
  flex: 1; display: flex; flex-direction: column; align-items: center;
}
.action-icon { width: 48px; height: 48px; border-radius: 14px; display: flex; align-items: center; justify-content: center; font-size: 20px; margin-bottom: 8px; }
.action-name { font-size: 12px; color: #5A5A5A; }

.recommend-section { padding: 0 16px; }
.section-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
.section-title { font-size: 16px; font-weight: 600; color: #1A1A1A; }
.section-more { font-size: 13px; color: #9E9E9E; }

.job-list { display: flex; flex-direction: column; gap: 12px; padding-bottom: 16px; }
.job-card {
  background: #fff; border-radius: 16px; padding: 16px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.04);
}

.job-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 8px; }
.job-title { font-size: 16px; font-weight: 600; color: #1A1A1A; }
.job-salary { font-size: 16px; font-weight: 700; color: #FF9500; }

.job-company { font-size: 13px; color: #5A5A5A; margin-bottom: 10px; }

.job-tags { display: flex; gap: 8px; margin-bottom: 12px; }
.tag { padding: 4px 10px; font-size: 11px; background: #F0F0F0; color: #5A5A5A; border-radius: 10px; }

.job-footer { display: flex; justify-content: space-between; font-size: 12px; color: #9E9E9E; }

.tabbar { position: fixed; bottom: 0; left: 0; right: 0; height: 70px; background: #fff; display: flex; box-shadow: 0 -2px 12px rgba(0,0,0,0.06); padding-bottom: env(safe-area-inset-bottom); }
.tabbar-item { flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: center; .icon { font-size: 22px; margin-bottom: 4px; } text { font-size: 11px; color: #9E9E9E; } &.active text { color: #1A73E8; } }
</style>
