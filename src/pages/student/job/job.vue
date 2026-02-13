<template>
  <view class="job-page">
    <!-- 搜索栏 -->
    <view class="search-section">
      <view class="search-bar">
        <text class="search-icon">🔍</text>
        <input class="search-input" placeholder="搜索岗位/企业" v-model="keyword" />
      </view>
    </view>

    <!-- 筛选 -->
    <view class="filter-section">
      <view class="filter-tabs">
        <view class="filter-tab" :class="{ active: filter === 'all' }" @click="filter = 'all'">全部</view>
        <view class="filter-tab" :class="{ active: filter === 'tech' }" @click="filter = 'tech'">技术</view>
        <view class="filter-tab" :class="{ active: filter === 'product' }" @click="filter = 'product'">产品</view>
        <view class="filter-tab" :class="{ active: filter === 'design' }" @click="filter = 'design'">设计</view>
      </view>
      <view class="sort-tabs">
        <view class="sort-tab" :class="{ active: sort === 'default' }" @click="sort = 'default'">默认</view>
        <view class="sort-tab" :class="{ active: sort === 'salary' }" @click="sort = 'salary'">薪资</view>
        <view class="sort-tab" :class="{ active: sort === 'time' }" @click="sort = 'time'">最新</view>
      </view>
    </view>

    <!-- 岗位列表 -->
    <view class="job-list">
      <view class="job-card" v-for="job in filteredList" :key="job.id" @click="goToDetail(job.id)">
        <view class="job-header">
          <view class="job-info">
            <text class="job-title">{{ job.title }}</text>
            <text class="job-salary">{{ job.salary }}</text>
          </view>
          <image class="company-logo" :src="job.logo" mode="aspectFill" />
        </view>
        <view class="job-company">{{ job.companyName }}</view>
        <view class="job-tags">
          <text class="tag" v-for="tag in job.tags" :key="tag">{{ tag }}</text>
        </view>
        <view class="job-footer">
          <view class="job-meta">
            <text class="meta-item">📍 {{ job.location }}</text>
            <text class="meta-item">👥 {{ job.count }}人</text>
          </view>
          <view class="action-btns">
            <view class="action-btn" :class="{ liked: job.liked }" @click.stop="toggleLike(job.id)">{{ job.liked ? '❤️' : '🤍' }}</view>
            <view class="action-btn primary" @click.stop="handleDeliver(job.id)">投递</view>
          </view>
        </view>
      </view>
    </view>

    <!-- 空状态 -->
    <view class="empty-state" v-if="filteredList.length === 0">
      <text class="empty-icon">💼</text>
      <text class="empty-text">暂无岗位</text>
    </view>

    <!-- 底部Tabbar -->
    <view class="tabbar">
      <view class="tabbar-item" @click="goHome"><text class="icon">🏠</text><text>首页</text></view>
      <view class="tabbar-item active"><text class="icon">💼</text><text>岗位</text></view>
      <view class="tabbar-item" @click="goRecommend"><text class="icon">🎯</text><text>推荐</text></view>
      <view class="tabbar-item" @click="goProfile"><text class="icon">👤</text><text>我的</text></view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      keyword: '',
      filter: 'all',
      sort: 'default',
      jobs: [
        { id: 1, title: '前端开发工程师', companyName: '字节跳动', salary: '20K-35K', location: '北京', tags: ['Vue', 'React', '前端'], count: 5, logo: '/static/logo.png', liked: false, category: 'tech', updateTime: '2024-01-15' },
        { id: 2, title: 'Java开发工程师', companyName: '阿里云', salary: '25K-40K', location: '杭州', tags: ['Java', 'Spring', '后端'], count: 3, logo: '/static/logo.png', liked: true, category: 'tech', updateTime: '2024-01-14' },
        { id: 3, title: '产品经理', companyName: '腾讯', salary: '25K-45K', location: '深圳', tags: ['产品设计', '需求分析'], count: 2, logo: '/static/logo.png', liked: false, category: 'product', updateTime: '2024-01-13' },
        { id: 4, title: 'UI设计师', companyName: '京东科技', salary: '15K-28K', location: '北京', tags: ['UI设计', 'Figma'], count: 4, logo: '/static/logo.png', liked: false, category: 'design', updateTime: '2024-01-12' },
        { id: 5, title: '测试工程师', companyName: '网易', salary: '15K-25K', location: '广州', tags: ['功能测试', '自动化'], count: 3, logo: '/static/logo.png', liked: true, category: 'tech', updateTime: '2024-01-11' },
        { id: 6, title: '数据分析师', companyName: '美团', salary: '18K-30K', location: '北京', tags: ['数据分析', 'Python'], count: 2, logo: '/static/logo.png', liked: false, category: 'tech', updateTime: '2024-01-10' }
      ]
    }
  },
  computed: {
    filteredList() {
      let list = this.jobs
      if (this.filter !== 'all') {
        list = list.filter(j => j.category === this.filter)
      }
      if (this.keyword) {
        const kw = this.keyword.toLowerCase()
        list = list.filter(j => j.title.toLowerCase().includes(kw) || j.companyName.toLowerCase().includes(kw))
      }
      return list
    }
  },
  methods: {
    toggleLike(id) {
      const job = this.jobs.find(j => j.id === id)
      if (job) {
        job.liked = !job.liked
        uni.showToast({ title: job.liked ? '已收藏' : '已取消', icon: 'none' })
      }
    },
    handleDeliver(id) {
      uni.showModal({
        title: '投递简历',
        content: '确认投递简历到该岗位？',
        success: (res) => {
          if (res.confirm) {
            uni.showToast({ title: '投递成功', icon: 'success' })
          }
        }
      })
    },
    goToDetail(id) {
      uni.navigateTo({ url: `/src/pages/student/job-detail/job-detail?id=${id}` })
    },
    goHome() { uni.navigateTo({ url: '/src/pages/student/home/home' }) },
    goRecommend() { uni.navigateTo({ url: '/src/pages/student/recommendation/recommendation' }) },
    goProfile() { uni.navigateTo({ url: '/src/pages/student/profile/profile' }) }
  }
}
</script>

<style lang="scss" scoped>
.job-page { min-height: 100vh; background: #F8FAFC; padding-bottom: 80px; }

.search-section { padding: 16px; background: #fff; }
.search-bar { display: flex; align-items: center; height: 44px; background: #F5F5F5; border-radius: 22px; padding: 0 16px; }
.search-icon { font-size: 16px; margin-right: 8px; }
.search-input { flex: 1; font-size: 14px; }

.filter-section { display: flex; justify-content: space-between; padding: 12px 16px; background: #fff; border-bottom: 1px solid #F0F0F0; }
.filter-tabs { display: flex; gap: 8px; }
.filter-tab { padding: 6px 14px; font-size: 13px; color: #5A5A5A; background: #F5F5F5; border-radius: 16px;
  &.active { background: linear-gradient(135deg, #1A73E8, #4A90E2); color: #fff; }
}
.sort-tabs { display: flex; gap: 12px; }
.sort-tab { font-size: 13px; color: #9E9E9E;
  &.active { color: #1A73E8; font-weight: 600; }
}

.job-list { padding: 12px 16px; }
.job-card { background: #fff; border-radius: 16px; padding: 16px; margin-bottom: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.04); }

.job-header { display: flex; justify-content: space-between; margin-bottom: 10px; }
.job-info { flex: 1; }
.job-title { display: block; font-size: 16px; font-weight: 600; color: #1A1A1A; margin-bottom: 6px; }
.job-salary { font-size: 16px; font-weight: 700; color: #FF9500; }
.company-logo { width: 48px; height: 48px; border-radius: 12px; }

.job-company { font-size: 13px; color: #5A5A5A; margin-bottom: 12px; }

.job-tags { display: flex; gap: 8px; margin-bottom: 12px; flex-wrap: wrap; }
.tag { padding: 4px 10px; font-size: 11px; background: #F0F0F0; color: #5A5A5A; border-radius: 10px; }

.job-footer { display: flex; justify-content: space-between; align-items: center; }
.job-meta { display: flex; gap: 16px; }
.meta-item { font-size: 12px; color: #9E9E9E; }

.action-btns { display: flex; gap: 10px; }
.action-btn { padding: 8px 14px; font-size: 13px; color: #5A5A5A; background: #F5F5F5; border-radius: 8px;
  &.primary { background: linear-gradient(135deg, #1A73E8, #4A90E2); color: #fff; }
  &.liked { background: #FFF0F0; }
}

.empty-state { padding: 60px 20px; text-align: center; }
.empty-icon { font-size: 48px; display: block; margin-bottom: 16px; }
.empty-text { font-size: 14px; color: #9E9E9E; }

.tabbar { position: fixed; bottom: 0; left: 0; right: 0; height: 70px; background: #fff; display: flex; box-shadow: 0 -2px 12px rgba(0,0,0,0.06); padding-bottom: env(safe-area-inset-bottom); }
.tabbar-item { flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: center; .icon { font-size: 22px; margin-bottom: 4px; } text { font-size: 11px; color: #9E9E9E; } &.active text { color: #1A73E8; } }
</style>
