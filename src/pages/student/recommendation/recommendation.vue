<template>
  <view class="recommend-page">
    <!-- 顶部 -->
    <view class="page-header">
      <text class="page-title">收到的推荐</text>
    </view>

    <!-- 统计 -->
    <view class="stats-row">
      <view class="stat-item">
        <text class="stat-value">{{ pendingCount }}</text>
        <text class="stat-label">待确认</text>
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
    <view class="recommend-list">
      <view class="recommend-item" v-for="item in recommendations" :key="item.id">
        <view class="item-header">
          <view class="company-info">
            <image class="company-logo" :src="item.logo" mode="aspectFill" />
            <view class="company-detail">
              <text class="company-name">{{ item.companyName }}</text>
              <text class="job-title">{{ item.jobTitle }}</text>
            </view>
          </view>
          <view class="status-tag" :class="item.status">{{ item.statusText }}</view>
        </view>

        <view class="item-content">
          <view class="info-row">
            <text class="label">薪资待遇</text>
            <text class="value salary">{{ item.salary }}</text>
          </view>
          <view class="info-row">
            <text class="label">工作地点</text>
            <text class="value">{{ item.location }}</text>
          </view>
          <view class="info-row">
            <text class="label">推荐时间</text>
            <text class="value">{{ item.recommendTime }}</text>
          </view>
        </view>

        <view class="item-actions" v-if="item.status === 'pending'">
          <view class="action-btn" @click="handleReject(item.id)">拒绝</view>
          <view class="action-btn primary" @click="handleAccept(item.id)">接受</view>
        </view>
        <view class="item-actions" v-if="item.status === 'interview'">
          <view class="action-btn primary" @click="handleViewDetail(item.id)">查看详情</view>
        </view>
      </view>
    </view>

    <!-- 空状态 -->
    <view class="empty-state" v-if="recommendations.length === 0">
      <text class="empty-icon">🎯</text>
      <text class="empty-text">暂无推荐</text>
    </view>

    <!-- 底部Tabbar -->
    <view class="tabbar">
      <view class="tabbar-item" @click="goHome"><text class="icon">🏠</text><text>首页</text></view>
      <view class="tabbar-item" @click="goJobList"><text class="icon">💼</text><text>岗位</text></view>
      <view class="tabbar-item active"><text class="icon">🎯</text><text>推荐</text></view>
      <view class="tabbar-item" @click="goProfile"><text class="icon">👤</text><text>我的</text></view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      recommendations: [
        { id: 1, companyName: '字节跳动', jobTitle: '前端开发工程师', salary: '20K-35K', location: '北京', logo: '/static/logo.png', status: 'interview', statusText: '面试中', recommendTime: '2小时前' },
        { id: 2, companyName: '阿里云', jobTitle: 'Java开发工程师', salary: '25K-40K', location: '杭州', logo: '/static/logo.png', status: 'pending', statusText: '待确认', recommendTime: '5小时前' },
        { id: 3, companyName: '京东科技', jobTitle: '测试工程师', salary: '15K-25K', location: '北京', logo: '/static/logo.png', status: 'hired', statusText: '已入职', recommendTime: '1周前' },
        { id: 4, companyName: '网易', jobTitle: '前端工程师', salary: '18K-30K', location: '广州', logo: '/static/logo.png', status: 'pending', statusText: '待确认', recommendTime: '2天前' }
      ]
    }
  },
  computed: {
    pendingCount() {
      return this.recommendations.filter(r => r.status === 'pending').length
    },
    interviewCount() {
      return this.recommendations.filter(r => r.status === 'interview').length
    },
    hiredCount() {
      return this.recommendations.filter(r => r.status === 'hired').length
    }
  },
  methods: {
    handleAccept(id) {
      uni.showModal({
        title: '接受推荐',
        content: '确认接受该推荐？',
        success: (res) => {
          if (res.confirm) {
            const item = this.recommendations.find(r => r.id === id)
            if (item) {
              item.status = 'interview'
              item.statusText = '面试中'
            }
            uni.showToast({ title: '已接受', icon: 'success' })
          }
        }
      })
    },
    handleReject(id) {
      uni.showModal({
        title: '拒绝推荐',
        content: '确定拒绝该推荐？',
        success: (res) => {
          if (res.confirm) {
            uni.showToast({ title: '已拒绝', icon: 'success' })
          }
        }
      })
    },
    handleViewDetail(id) {
      uni.navigateTo({ url: `/src/pages/student/job-detail/job-detail?id=${id}` })
    },
    goHome() { uni.navigateTo({ url: '/src/pages/student/home/home' }) },
    goJobList() { uni.navigateTo({ url: '/src/pages/student/job/job' }) },
    goProfile() { uni.navigateTo({ url: '/src/pages/student/profile/profile' }) }
  }
}
</script>

<style lang="scss" scoped>
.recommend-page { min-height: 100vh; background: #F8FAFC; padding-bottom: 80px; }

.page-header { display: flex; justify-content: space-between; align-items: center; padding: 20px 16px; background: linear-gradient(135deg, #43e97b, #38f9d7); }
.page-title { font-size: 20px; font-weight: 600; color: #fff; }

.stats-row { display: flex; background: #fff; padding: 16px; border-bottom: 1px solid #F0F0F0; }
.stat-item { flex: 1; display: flex; flex-direction: column; align-items: center; border-right: 1px solid #F0F0F0;
  &:last-child { border-right: none; }
}
.stat-value { font-size: 24px; font-weight: 700; color: #43e97b; margin-bottom: 4px; }
.stat-label { font-size: 12px; color: #9E9E9E; }

.recommend-list { padding: 12px 16px; }
.recommend-item { background: #fff; border-radius: 16px; padding: 16px; margin-bottom: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.04); }

.item-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
.company-info { display: flex; align-items: center; }
.company-logo { width: 48px; height: 48px; border-radius: 12px; margin-right: 12px; }
.company-detail { flex: 1; }
.company-name { display: block; font-size: 15px; font-weight: 600; color: #1A1A1A; margin-bottom: 4px; }
.job-title { font-size: 13px; color: #5A5A5A; }

.status-tag { padding: 4px 12px; font-size: 12px; border-radius: 12px;
  &.pending { background: rgba(255,149,0,0.1); color: #FF9500; }
  &.interview { background: rgba(26,115,232,0.1); color: #1A73E8; }
  &.hired { background: rgba(52,199,89,0.1); color: #34C759; }
}

.item-content { padding: 12px 0; border-top: 1px solid #F5F5F5; border-bottom: 1px solid #F5F5F5; }
.info-row { display: flex; justify-content: space-between; padding: 6px 0; }
.label { font-size: 13px; color: #9E9E9E; }
.value { font-size: 13px; color: #1A1A1A;
  &.salary { color: #FF9500; font-weight: 600; }
}

.item-actions { display: flex; justify-content: flex-end; gap: 10px; margin-top: 12px; }
.action-btn { padding: 8px 20px; font-size: 13px; color: #5A5A5A; background: #F5F5F5; border-radius: 8px;
  &.primary { background: linear-gradient(135deg, #43e97b, #38f9d7); color: #fff; }
}

.empty-state { padding: 60px 20px; text-align: center; }
.empty-icon { font-size: 48px; display: block; margin-bottom: 16px; }
.empty-text { font-size: 14px; color: #9E9E9E; }

.tabbar { position: fixed; bottom: 0; left: 0; right: 0; height: 70px; background: #fff; display: flex; box-shadow: 0 -2px 12px rgba(0,0,0,0.06); padding-bottom: env(safe-area-inset-bottom); }
.tabbar-item { flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: center; .icon { font-size: 22px; margin-bottom: 4px; } text { font-size: 11px; color: #9E9E9E; } &.active text { color: #43e97b; } }
</style>
