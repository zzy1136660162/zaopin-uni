<template>
  <view class="job-page">
    <view class="page-header">
      <text class="page-title">岗位管理</text>
      <view class="add-btn" @click="handleAdd">
        <text class="add-icon">+</text>
      </view>
    </view>

    <view class="filter-tabs">
      <view class="filter-tab" :class="{ active: filter === 'all' }" @click="filter = 'all'">全部</view>
      <view class="filter-tab" :class="{ active: filter === 'open' }" @click="filter = 'open'">开放</view>
      <view class="filter-tab" :class="{ active: filter === 'pending' }" @click="filter = 'pending'">待审核</view>
      <view class="filter-tab" :class="{ active: filter === 'closed' }" @click="filter = 'closed'">已关闭</view>
    </view>

    <view class="job-list">
      <view class="job-item" v-for="item in filteredList" :key="item.id">
        <view class="job-header">
          <view class="job-info">
            <text class="job-title">{{ item.title }}</text>
            <text class="job-company">{{ item.companyName }}</text>
          </view>
          <view class="status-tag" :class="item.status">{{ item.statusText }}</view>
        </view>
        <view class="job-content">
          <view class="content-row">
            <view class="content-item">
              <text class="label">薪资范围</text>
              <text class="value salary">{{ item.salary }}</text>
            </view>
            <view class="content-item">
              <text class="label">招聘人数</text>
              <text class="value">{{ item.count }}人</text>
            </view>
          </view>
          <view class="content-row">
            <view class="content-item">
              <text class="label">工作地点</text>
              <text class="value">{{ item.location }}</text>
            </view>
            <view class="content-item">
              <text class="label">岗位类别</text>
              <text class="value">{{ item.category }}</text>
            </view>
          </view>
        </view>
        <view class="job-tags" v-if="item.tags && item.tags.length">
          <view class="tag" v-for="tag in item.tags" :key="tag">{{ tag }}</view>
        </view>
        <view class="job-footer">
          <text class="update-time">更新于 {{ item.updateTime }}</text>
          <view class="action-btns">
            <view class="action-btn" @click="goToDetail(item.id)">详情</view>
            <view class="action-btn primary" v-if="item.status === 'open'" @click="handleClose(item.id)">关闭</view>
          </view>
        </view>
      </view>
    </view>

    <view class="empty-state" v-if="filteredList.length === 0">
      <text class="empty-icon">💼</text>
      <text class="empty-text">暂无岗位</text>
    </view>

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
      jobs: [
        { id: 1, title: 'Java开发工程师', companyName: '腾讯科技有限公司', status: 'open', statusText: '开放', salary: '15K-30K', count: 5, location: '深圳市', category: '技术类', tags: ['Java', 'Spring Boot', 'MySQL'], updateTime: '2小时前' },
        { id: 2, title: '前端开发工程师', companyName: '阿里云计算有限公司', status: 'open', statusText: '开放', salary: '20K-35K', count: 3, location: '杭州市', category: '技术类', tags: ['Vue', 'React', 'TypeScript'], updateTime: '1天前' },
        { id: 3, title: '产品经理', companyName: '字节跳动科技有限公司', status: 'pending', statusText: '待审核', salary: '25K-40K', count: 2, location: '北京市', category: '产品类', tags: ['产品设计', '需求分析', 'Axure'], updateTime: '3天前' },
        { id: 4, title: 'UI设计师', companyName: '京东科技集团', status: 'open', statusText: '开放', salary: '15K-25K', count: 2, location: '北京市', category: '设计类', tags: ['UI设计', 'Figma', 'Sketch'], updateTime: '5天前' },
        { id: 5, title: '运营专员', companyName: '美团网络科技', status: 'closed', statusText: '已关闭', salary: '8K-15K', count: 3, location: '北京市', category: '运营类', tags: ['用户运营', '数据分析'], updateTime: '1周前' },
        { id: 6, title: '测试工程师', companyName: '网易游戏公司', status: 'open', statusText: '开放', salary: '12K-22K', count: 4, location: '广州市', category: '技术类', tags: ['功能测试', '自动化测试'], updateTime: '2周前' },
      ]
    }
  },
  computed: {
    filteredList() {
      if (this.filter === 'all') return this.jobs
      return this.jobs.filter(j => j.status === this.filter)
    }
  },
  methods: {
    handleAdd() { uni.showToast({ title: '新增岗位功能', icon: 'none' }) },
    handleClose(id) {
      uni.showModal({ title: '关闭岗位', content: '确定要关闭该岗位吗？', success: (res) => {
        if (res.confirm) {
          const job = this.jobs.find(j => j.id === id)
          if (job) { job.status = 'closed'; job.statusText = '已关闭' }
          uni.showToast({ title: '已关闭', icon: 'success' })
        }
      }})
    },
    goToDetail(id) { uni.navigateTo({ url: `/src/pages/teacher/job-detail/job-detail?id=${id}` }) },
    goHome() { uni.navigateTo({ url: '/src/pages/teacher/workbench/workbench' }) },
    goVisit() { uni.navigateTo({ url: '/src/pages/teacher/visit/visit' }) },
    goEnterprise() { uni.navigateTo({ url: '/src/pages/teacher/enterprise/enterprise' }) },
    goProfile() { uni.navigateTo({ url: '/src/pages/teacher/profile/profile' }) }
  }
}
</script>

<style lang="scss" scoped>
.job-page { min-height: 100vh; background: #F8FAFC; padding-bottom: 80px; }
.page-header { display: flex; justify-content: space-between; align-items: center; padding: 20px 16px; background: linear-gradient(135deg, #FF9500, #FFB340); }
.page-title { font-size: 20px; font-weight: 600; color: #fff; }
.add-btn { width: 36px; height: 36px; background: rgba(255,255,255,0.2); border-radius: 50%; display: flex; align-items: center; justify-content: center; }
.add-icon { font-size: 24px; color: #fff; }

.filter-tabs { display: flex; padding: 12px 16px; background: #fff; border-bottom: 1px solid #F0F0F0; overflow-x: auto; }
.filter-tab { flex-shrink: 0; padding: 8px 16px; font-size: 13px; color: #5A5A5A; background: #F5F5F5; border-radius: 20px; margin-right: 10px; &.active { background: linear-gradient(135deg, #FF9500, #FFB340); color: #fff; } }

.job-list { padding: 12px 16px; }
.job-item { background: #fff; border-radius: 16px; padding: 16px; margin-bottom: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.04); }
.job-header { display: flex; justify-content: space-between; margin-bottom: 12px; }
.job-info { flex: 1; }
.job-title { display: block; font-size: 16px; font-weight: 600; color: #1A1A1A; margin-bottom: 4px; }
.job-company { font-size: 13px; color: #9E9E9E; }
.status-tag { padding: 4px 12px; font-size: 12px; border-radius: 12px; &.open { background: rgba(52,199,89,0.1); color: #34C759; } &.pending { background: rgba(255,149,0,0.1); color: #FF9500; } &.closed { background: rgba(158,158,158,0.1); color: #9E9E9E; } }

.job-content { padding: 12px 0; border-top: 1px solid #F5F5F5; border-bottom: 1px solid #F5F5F5; }
.content-row { display: flex; margin-bottom: 8px; &:last-child { margin-bottom: 0; } }
.content-item { flex: 1; }
.label { display: block; font-size: 12px; color: #9E9E9E; margin-bottom: 4px; }
.value { font-size: 13px; color: #1A1A1A; &.salary { color: #FF9500; font-weight: 600; } }

.job-tags { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 12px; }
.tag { padding: 4px 10px; font-size: 12px; background: #F0F0F0; color: #5A5A5A; border-radius: 12px; }

.job-footer { display: flex; justify-content: space-between; align-items: center; margin-top: 12px; }
.update-time { font-size: 12px; color: #9E9E9E; }
.action-btns { display: flex; gap: 10px; }
.action-btn { padding: 8px 16px; font-size: 13px; color: #5A5A5A; background: #F5F5F5; border-radius: 8px; &.primary { background: linear-gradient(135deg, #FF9500, #FFB340); color: #fff; } }

.empty-state { padding: 60px 20px; text-align: center; }
.empty-icon { font-size: 48px; display: block; margin-bottom: 16px; }
.empty-text { font-size: 14px; color: #9E9E9E; }

.tabbar { position: fixed; bottom: 0; left: 0; right: 0; height: 70px; background: #fff; display: flex; box-shadow: 0 -2px 12px rgba(0,0,0,0.06); padding-bottom: env(safe-area-inset-bottom); }
.tabbar-item { flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: center; .icon { font-size: 22px; margin-bottom: 4px; } text { font-size: 11px; color: #9E9E9E; } &.active text { color: #FF9500; } }
</style>
