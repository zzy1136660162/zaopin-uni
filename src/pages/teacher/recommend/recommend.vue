<template>
  <view class="recommend-page">
    <!-- 顶部 -->
    <view class="page-header">
      <text class="page-title">推荐管理</text>
      <view class="add-btn" @click="handleAdd">
        <text class="add-icon">+</text>
      </view>
    </view>

    <!-- 筛选 -->
    <view class="filter-tabs">
      <view class="filter-tab" :class="{ active: filter === 'all' }" @click="filter = 'all'">全部</view>
      <view class="filter-tab" :class="{ active: filter === 'pending' }" @click="filter = 'pending'">待处理</view>
      <view class="filter-tab" :class="{ active: filter === 'interview' }" @click="filter = 'interview'">已推荐</view>
      <view class="filter-tab" :class="{ active: filter === 'hired' }" @click="filter = 'hired'">已入职</view>
    </view>

    <!-- 列表 -->
    <view class="recommend-list">
      <view class="recommend-item" v-for="item in filteredList" :key="item.id">
        <view class="item-header">
          <view class="student-info">
            <image class="student-avatar" :src="item.avatar" mode="aspectFill" />
            <view class="student-detail">
              <text class="student-name">{{ item.studentName }}</text>
              <text class="student-school">{{ item.school }} · {{ item.major }}</text>
            </view>
          </view>
          <view class="status-tag" :class="item.status">{{ item.statusText }}</view>
        </view>

        <view class="job-info">
          <view class="job-row">
            <text class="label">应聘岗位</text>
            <text class="value">{{ item.jobTitle }}</text>
          </view>
          <view class="job-row">
            <text class="label">目标企业</text>
            <text class="value">{{ item.companyName }}</text>
          </view>
        </view>

        <view class="item-footer">
          <text class="recommend-time">推荐于 {{ item.recommendTime }}</text>
          <view class="action-btns">
            <view class="action-btn" @click="goToDetail(item.id)">查看</view>
            <view class="action-btn primary" v-if="item.status === 'pending'" @click="handleProcess(item.id)">处理</view>
            <view class="action-btn success" v-if="item.status === 'interview'" @click="handleHired(item.id)">确认入职</view>
          </view>
        </view>
      </view>
    </view>

    <!-- 空状态 -->
    <view class="empty-state" v-if="filteredList.length === 0">
      <text class="empty-icon">🎯</text>
      <text class="empty-text">暂无推荐记录</text>
    </view>

    <!-- 底部Tabbar -->
    <view class="tabbar">
      <view class="tabbar-item" @click="goHome"><text class="icon">🏠</text><text>工作台</text></view>
      <view class="tabbar-item" @click="goVisit"><text class="icon">📍</text><text>走访</text></view>
      <view class="tabbar-item" @click="goEnterprise"><text class="icon">🏢</text><text>企业</text></view>
      <view class="tabbar-item" @click="goProfile"><text class="icon">👤</text><text>我的</text></view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      filter: 'all',
      recommends: [
        { id: 1, studentName: '李明', avatar: '/static/logo.png', school: '计算机学院', major: '软件工程', jobTitle: '前端开发工程师', companyName: '字节跳动', status: 'interview', statusText: '已推荐', recommendTime: '2小时前' },
        { id: 2, studentName: '王芳', avatar: '/static/logo.png', school: '信息学院', major: '计算机科学', jobTitle: 'Java开发工程师', companyName: '阿里云', status: 'pending', statusText: '待处理', recommendTime: '5小时前' },
        { id: 3, studentName: '张伟', avatar: '/static/logo.png', school: '软件学院', major: '软件工程', jobTitle: '测试工程师', companyName: '京东科技', status: 'hired', statusText: '已入职', recommendTime: '1天前' },
        { id: 4, studentName: '刘洋', avatar: '/static/logo.png', school: '计算机学院', major: '物联网工程', jobTitle: '前端工程师', companyName: '美团', status: 'interview', statusText: '已推荐', recommendTime: '2天前' },
        { id: 5, studentName: '陈静', avatar: '/static/logo.png', school: '数据学院', major: '数据科学', jobTitle: '数据分析师', companyName: '网易', status: 'pending', statusText: '待处理', recommendTime: '3天前' },
        { id: 6, studentName: '赵强', avatar: '/static/logo.png', school: '软件学院', major: '软件工程', jobTitle: '后端开发', companyName: '腾讯', status: 'hired', statusText: '已入职', recommendTime: '1周前' }
      ]
    }
  },
  computed: {
    filteredList() {
      if (this.filter === 'all') return this.recommends
      return this.recommends.filter(r => r.status === this.filter)
    }
  },
  methods: {
    handleAdd() {
      uni.showToast({ title: '新增推荐功能', icon: 'none' })
    },
    handleProcess(id) {
      uni.showModal({
        title: '处理推荐',
        content: '确认将该学生推荐给企业？',
        success: (res) => {
          if (res.confirm) {
            const item = this.recommends.find(r => r.id === id)
            if (item) {
              item.status = 'interview'
              item.statusText = '已推荐'
            }
            uni.showToast({ title: '已推荐', icon: 'success' })
          }
        }
      })
    },
    handleHired(id) {
      uni.showModal({
        title: '确认入职',
        content: '确认该学生已入职？',
        success: (res) => {
          if (res.confirm) {
            const item = this.recommends.find(r => r.id === id)
            if (item) {
              item.status = 'hired'
              item.statusText = '已入职'
            }
            uni.showToast({ title: '已入职', icon: 'success' })
          }
        }
      })
    },
    goToDetail(id) {
      uni.navigateTo({ url: `/src/pages/student/resume/resume?id=${id}` })
    },
    goHome() { uni.navigateTo({ url: '/src/pages/teacher/workbench/workbench' }) },
    goVisit() { uni.navigateTo({ url: '/src/pages/teacher/visit/visit' }) },
    goEnterprise() { uni.navigateTo({ url: '/src/pages/teacher/enterprise/enterprise' }) },
    goProfile() { uni.navigateTo({ url: '/src/pages/teacher/profile/profile' }) }
  }
}
</script>

<style lang="scss" scoped>
.recommend-page { min-height: 100vh; background: #F8FAFC; padding-bottom: 80px; }

.page-header {
  display: flex; justify-content: space-between; align-items: center;
  padding: 20px 16px; background: linear-gradient(135deg, #f093fb, #f5576c);
}
.page-title { font-size: 20px; font-weight: 600; color: #fff; }
.add-btn { width: 36px; height: 36px; background: rgba(255,255,255,0.2); border-radius: 50%; display: flex; align-items: center; justify-content: center; }
.add-icon { font-size: 24px; color: #fff; }

.filter-tabs { display: flex; padding: 12px 16px; background: #fff; border-bottom: 1px solid #F0F0F0; }
.filter-tab {
  padding: 8px 16px; font-size: 13px; color: #5A5A5A; background: #F5F5F5;
  border-radius: 20px; margin-right: 10px;
  &.active { background: linear-gradient(135deg, #f093fb, #f5576c); color: #fff; }
}

.recommend-list { padding: 12px 16px; }
.recommend-item { background: #fff; border-radius: 16px; padding: 16px; margin-bottom: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.04); }

.item-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
.student-info { display: flex; align-items: center; }
.student-avatar { width: 48px; height: 48px; border-radius: 24px; margin-right: 12px; }
.student-detail { flex: 1; }
.student-name { display: block; font-size: 16px; font-weight: 600; color: #1A1A1A; margin-bottom: 4px; }
.student-school { font-size: 12px; color: #9E9E9E; }

.status-tag { padding: 4px 12px; font-size: 12px; border-radius: 12px;
  &.pending { background: rgba(255,149,0,0.1); color: #FF9500; }
  &.interview { background: rgba(26,115,232,0.1); color: #1A73E8; }
  &.hired { background: rgba(52,199,89,0.1); color: #34C759; }
}

.job-info { padding: 12px 0; border-top: 1px solid #F5F5F5; border-bottom: 1px solid #F5F5F5; }
.job-row { display: flex; justify-content: space-between; margin-bottom: 8px; &:last-child { margin-bottom: 0; } }
.label { font-size: 12px; color: #9E9E9E; }
.value { font-size: 13px; color: #1A1A1A; }

.item-footer { display: flex; justify-content: space-between; align-items: center; margin-top: 12px; }
.recommend-time { font-size: 12px; color: #9E9E9E; }
.action-btns { display: flex; gap: 10px; }
.action-btn { padding: 8px 16px; font-size: 13px; color: #5A5A5A; background: #F5F5F5; border-radius: 8px;
  &.primary { background: linear-gradient(135deg, #f093fb, #f5576c); color: #fff; }
  &.success { background: linear-gradient(135deg, #34C759, #30D158); color: #fff; }
}

.empty-state { padding: 60px 20px; text-align: center; }
.empty-icon { font-size: 48px; display: block; margin-bottom: 16px; }
.empty-text { font-size: 14px; color: #9E9E9E; }

.tabbar { position: fixed; bottom: 0; left: 0; right: 0; height: 70px; background: #fff; display: flex; box-shadow: 0 -2px 12px rgba(0,0,0,0.06); padding-bottom: env(safe-area-inset-bottom); }
.tabbar-item { flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: center; .icon { font-size: 22px; margin-bottom: 4px; } text { font-size: 11px; color: #9E9E9E; } &.active text { color: #f093fb; } }
</style>
