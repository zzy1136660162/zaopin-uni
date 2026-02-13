<template>
  <view class="feedback-page">
    <!-- 顶部 -->
    <view class="page-header">
      <text class="page-title">反馈查看</text>
      <view class="refresh-btn" @click="handleRefresh">
        <text class="refresh-icon">↻</text>
      </view>
    </view>

    <!-- 统计 -->
    <view class="stats-row">
      <view class="stat-item">
        <text class="stat-value">{{ pendingCount }}</text>
        <text class="stat-label">待处理</text>
      </view>
      <view class="stat-item">
        <text class="stat-value">{{ processingCount }}</text>
        <text class="stat-label">处理中</text>
      </view>
      <view class="stat-item">
        <text class="stat-value">{{ resolvedCount }}</text>
        <text class="stat-label">已解决</text>
      </view>
    </view>

    <!-- 筛选 -->
    <view class="filter-tabs">
      <view class="filter-tab" :class="{ active: filter === 'all' }" @click="filter = 'all'">全部</view>
      <view class="filter-tab" :class="{ active: filter === 'pending' }" @click="filter = 'pending'">待处理</view>
      <view class="filter-tab" :class="{ active: filter === 'processing' }" @click="filter = 'processing'">处理中</view>
      <view class="filter-tab" :class="{ active: filter === 'resolved' }" @click="filter = 'resolved'">已解决</view>
    </view>

    <!-- 列表 -->
    <view class="feedback-list">
      <view class="feedback-item" v-for="item in filteredList" :key="item.id">
        <view class="item-header">
          <view class="feedback-type" :class="item.type">{{ item.typeText }}</view>
          <view class="status-tag" :class="item.status">{{ item.statusText }}</view>
        </view>

        <view class="item-content">
          <text class="content-title">{{ item.title }}</text>
          <text class="content-text">{{ item.content }}</text>
        </view>

        <view class="item-meta">
          <text class="meta-company">{{ item.companyName }}</text>
          <text class="meta-time">{{ item.createTime }}</text>
        </view>

        <view class="item-actions" v-if="item.status !== 'resolved'">
          <view class="action-btn" @click="handleReply(item.id)">回复</view>
          <view class="action-btn primary" v-if="item.status === 'pending'" @click="handleProcess(item.id)">开始处理</view>
          <view class="action-btn success" v-if="item.status === 'processing'" @click="handleResolve(item.id)">标记解决</view>
        </view>
      </view>
    </view>

    <!-- 空状态 -->
    <view class="empty-state" v-if="filteredList.length === 0">
      <text class="empty-icon">💬</text>
      <text class="empty-text">暂无反馈</text>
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
      feedbacks: [
        { id: 1, type: 'interview', typeText: '面试反馈', title: '面试结果反馈', content: '学生李明参加贵公司前端开发工程师岗位面试，结果为：通过初试，等待二面。', companyName: '字节跳动', status: 'pending', statusText: '待处理', createTime: '2小时前' },
        { id: 2, type: 'job', typeText: '岗位反馈', title: '岗位需求变更', content: '贵公司发布的Java开发工程师岗位，因业务调整，薪资范围调整为15K-25K。', companyName: '阿里云', status: 'processing', statusText: '处理中', createTime: '5小时前' },
        { id: 3, type: 'cooperate', typeText: '合作反馈', title: '校企合作洽谈', content: '关于开展2024届毕业生实习合作事宜，需要进一步沟通具体岗位需求。', companyName: '京东科技', status: 'resolved', statusText: '已解决', createTime: '1天前' },
        { id: 4, type: 'interview', typeText: '面试反馈', title: '面试结果反馈', content: '学生王芳参加贵公司测试工程师岗位面试，结果为：面试通过，已收到录用通知。', companyName: '网易', status: 'resolved', statusText: '已解决', createTime: '2天前' },
        { id: 5, type: 'job', typeText: '岗位反馈', title: '岗位下架申请', content: '由于岗位已招满，申请下架前端开发工程师岗位。', companyName: '美团', status: 'pending', statusText: '待处理', createTime: '3天前' }
      ]
    }
  },
  computed: {
    filteredList() {
      if (this.filter === 'all') return this.feedbacks
      return this.feedbacks.filter(f => f.status === this.filter)
    },
    pendingCount() {
      return this.feedbacks.filter(f => f.status === 'pending').length
    },
    processingCount() {
      return this.feedbacks.filter(f => f.status === 'processing').length
    },
    resolvedCount() {
      return this.feedbacks.filter(f => f.status === 'resolved').length
    }
  },
  methods: {
    handleRefresh() {
      uni.showToast({ title: '刷新成功', icon: 'success' })
    },
    handleReply(id) {
      uni.showModal({
        title: '回复反馈',
        content: '请输入回复内容',
        editable: true,
        success: (res) => {
          if (res.confirm && res.content) {
            uni.showToast({ title: '回复成功', icon: 'success' })
          }
        }
      })
    },
    handleProcess(id) {
      const item = this.feedbacks.find(f => f.id === id)
      if (item) {
        item.status = 'processing'
        item.statusText = '处理中'
      }
      uni.showToast({ title: '已开始处理', icon: 'success' })
    },
    handleResolve(id) {
      uni.showModal({
        title: '确认解决',
        content: '确定该反馈已解决？',
        success: (res) => {
          if (res.confirm) {
            const item = this.feedbacks.find(f => f.id === id)
            if (item) {
              item.status = 'resolved'
              item.statusText = '已解决'
            }
            uni.showToast({ title: '已标记解决', icon: 'success' })
          }
        }
      })
    },
    goHome() { uni.navigateTo({ url: '/src/pages/teacher/workbench/workbench' }) },
    goVisit() { uni.navigateTo({ url: '/src/pages/teacher/visit/visit' }) },
    goEnterprise() { uni.navigateTo({ url: '/src/pages/teacher/enterprise/enterprise' }) },
    goProfile() { uni.navigateTo({ url: '/src/pages/teacher/profile/profile' }) }
  }
}
</script>

<style lang="scss" scoped>
.feedback-page { min-height: 100vh; background: #F8FAFC; padding-bottom: 80px; }

.page-header {
  display: flex; justify-content: space-between; align-items: center;
  padding: 20px 16px; background: linear-gradient(135deg, #4facfe, #00f2fe);
}
.page-title { font-size: 20px; font-weight: 600; color: #fff; }
.refresh-btn { width: 36px; height: 36px; background: rgba(255,255,255,0.2); border-radius: 50%; display: flex; align-items: center; justify-content: center; }
.refresh-icon { font-size: 20px; color: #fff; }

.stats-row { display: flex; background: #fff; padding: 16px; border-bottom: 1px solid #F0F0F0; }
.stat-item { flex: 1; display: flex; flex-direction: column; align-items: center; border-right: 1px solid #F0F0F0;
  &:last-child { border-right: none; }
}
.stat-value { font-size: 24px; font-weight: 700; color: #4facfe; margin-bottom: 4px; }
.stat-label { font-size: 12px; color: #9E9E9E; }

.filter-tabs { display: flex; padding: 12px 16px; background: #fff; border-bottom: 1px solid #F0F0F0; }
.filter-tab {
  padding: 8px 16px; font-size: 13px; color: #5A5A5A; background: #F5F5F5;
  border-radius: 20px; margin-right: 10px;
  &.active { background: linear-gradient(135deg, #4facfe, #00f2fe); color: #fff; }
}

.feedback-list { padding: 12px 16px; }
.feedback-item { background: #fff; border-radius: 16px; padding: 16px; margin-bottom: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.04); }

.item-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
.feedback-type { padding: 4px 12px; font-size: 12px; border-radius: 12px;
  &.interview { background: rgba(102,126,234,0.1); color: #667eea; }
  &.job { background: rgba(240,147,251,0.1); color: #f093fb; }
  &.cooperate { background: rgba(79,172,254,0.1); color: #4facfe; }
}
.status-tag { padding: 4px 12px; font-size: 12px; border-radius: 12px;
  &.pending { background: rgba(255,149,0,0.1); color: #FF9500; }
  &.processing { background: rgba(26,115,232,0.1); color: #1A73E8; }
  &.resolved { background: rgba(52,199,89,0.1); color: #34C759; }
}

.item-content { padding-bottom: 12px; border-bottom: 1px solid #F5F5F5; margin-bottom: 12px; }
.content-title { display: block; font-size: 15px; font-weight: 600; color: #1A1A1A; margin-bottom: 8px; }
.content-text { font-size: 13px; color: #5A5A5A; line-height: 1.6; }

.item-meta { display: flex; justify-content: space-between; margin-bottom: 12px; }
.meta-company { font-size: 12px; color: #1A73E8; }
.meta-time { font-size: 12px; color: #9E9E9E; }

.item-actions { display: flex; justify-content: flex-end; gap: 10px; }
.action-btn { padding: 8px 16px; font-size: 13px; color: #5A5A5A; background: #F5F5F5; border-radius: 8px;
  &.primary { background: linear-gradient(135deg, #4facfe, #00f2fe); color: #fff; }
  &.success { background: linear-gradient(135deg, #34C759, #30D158); color: #fff; }
}

.empty-state { padding: 60px 20px; text-align: center; }
.empty-icon { font-size: 48px; display: block; margin-bottom: 16px; }
.empty-text { font-size: 14px; color: #9E9E9E; }

.tabbar { position: fixed; bottom: 0; left: 0; right: 0; height: 70px; background: #fff; display: flex; box-shadow: 0 -2px 12px rgba(0,0,0,0.06); padding-bottom: env(safe-area-inset-bottom); }
.tabbar-item { flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: center; .icon { font-size: 22px; margin-bottom: 4px; } text { font-size: 11px; color: #9E9E9E; } &.active text { color: #4facfe; } }
</style>
