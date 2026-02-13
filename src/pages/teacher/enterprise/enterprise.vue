<template>
  <view class="enterprise-page">
    <!-- 搜索栏 -->
    <view class="search-section">
      <view class="search-bar">
        <text class="search-icon">🔍</text>
        <input class="search-input" placeholder="搜索企业名称" />
      </view>
      <view class="filter-btn">
        <text>筛选</text>
      </view>
    </view>

    <!-- 标签筛选 -->
    <view class="filter-tabs">
      <view class="filter-tab active">全部</view>
      <view class="filter-tab">潜在客户</view>
      <view class="filter-tab">已联系</view>
      <view class="filter-tab">已走访</view>
      <view class="filter-tab">合作中</view>
    </view>

    <!-- 企业列表 -->
    <view class="enterprise-list">
      <view class="enterprise-item" v-for="(item, index) in enterprises" :key="index" @click="goToDetail(item.id)">
        <view class="enterprise-logo">
          <text class="logo-text">{{ item.name.slice(0, 2) }}</text>
        </view>
        <view class="enterprise-info">
          <view class="enterprise-header">
            <text class="enterprise-name">{{ item.name }}</text>
            <view class="status-tag" :class="item.status">{{ item.statusText }}</view>
          </view>
          <view class="enterprise-meta">
            <text class="meta-item">{{ item.industry }}</text>
            <text class="meta-dot">·</text>
            <text class="meta-item">{{ item.scale }}</text>
            <text class="meta-dot">·</text>
            <text class="meta-item">{{ item.city }}</text>
          </view>
          <view class="enterprise-contact">
            <text class="contact-name">{{ item.contact }}</text>
            <text class="contact-phone">{{ item.phone }}</text>
          </view>
        </view>
        <view class="enterprise-action">
          <text class="action-arrow">›</text>
        </view>
      </view>
    </view>

    <!-- 底部Tabbar -->
    <view class="tabbar">
      <view class="tabbar-item" @click="goHome">
        <text class="tabbar-icon">🏠</text>
        <text class="tabbar-text">工作台</text>
      </view>
      <view class="tabbar-item active">
        <text class="tabbar-icon">🏢</text>
        <text class="tabbar-text">企业</text>
      </view>
      <view class="tabbar-item">
        <text class="tabbar-icon">📋</text>
        <text class="tabbar-text">岗位</text>
      </view>
      <view class="tabbar-item" @click="goProfile">
        <text class="tabbar-icon">👤</text>
        <text class="tabbar-text">我的</text>
      </view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      enterprises: [
        { id: 1, name: '腾讯科技有限公司', industry: 'IT/互联网', scale: '大型企业', city: '深圳市', status: 'cooperating', statusText: '合作中', contact: '张经理', phone: '138****8888' },
        { id: 2, name: '阿里云计算有限公司', industry: 'IT/互联网', scale: '大型企业', city: '杭州市', status: 'cooperating', statusText: '合作中', contact: '李经理', phone: '139****9999' },
        { id: 3, name: '字节跳动科技有限公司', industry: 'IT/互联网', scale: '大型企业', city: '北京市', status: 'visited', statusText: '已走访', contact: '王经理', phone: '137****7777' },
        { id: 4, name: '京东科技集团', industry: '电商', scale: '大型企业', city: '北京市', status: 'contacted', statusText: '已联系', contact: '赵经理', phone: '136****6666' },
        { id: 5, name: '美团网络科技', industry: 'IT/互联网', scale: '中型企业', city: '北京市', status: 'potential', statusText: '潜在客户', contact: '钱经理', phone: '135****5555' },
        { id: 6, name: '网易游戏公司', industry: '游戏', scale: '大型企业', city: '广州市', status: 'visited', statusText: '已走访', contact: '孙经理', phone: '134****4444' },
      ]
    }
  },
  methods: {
    goToDetail(id) {
      uni.navigateTo({ url: `/src/pages/teacher/enterprise-detail/enterprise-detail?id=${id}` })
    },
    goHome() { uni.navigateTo({ url: '/src/pages/teacher/workbench/workbench' }) },
    goProfile() { uni.navigateTo({ url: '/src/pages/teacher/profile/profile' }) }
  }
}
</script>

<style lang="scss" scoped>
.enterprise-page {
  min-height: 100vh;
  background: #F8FAFC;
  padding-bottom: 80px;
}

/* 搜索栏 */
.search-section {
  display: flex;
  align-items: center;
  padding: 16px;
  background: #fff;
}

.search-bar {
  flex: 1;
  display: flex;
  align-items: center;
  height: 40px;
  background: #F5F5F5;
  border-radius: 20px;
  padding: 0 16px;
  margin-right: 12px;
}

.search-icon {
  font-size: 14px;
  margin-right: 8px;
}

.search-input {
  flex: 1;
  font-size: 14px;
  color: #1A1A1A;
}

.filter-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 56px;
  height: 40px;
  background: #F5F5F5;
  border-radius: 20px;
  font-size: 14px;
  color: #5A5A5A;
}

/* 标签筛选 */
.filter-tabs {
  display: flex;
  padding: 12px 16px;
  background: #fff;
  border-bottom: 1px solid #F0F0F0;
  overflow-x: auto;
}

.filter-tab {
  flex-shrink: 0;
  padding: 8px 16px;
  font-size: 13px;
  color: #5A5A5A;
  background: #F5F5F5;
  border-radius: 20px;
  margin-right: 10px;

  &.active {
    background: linear-gradient(135deg, #1A73E8, #4A90E2);
    color: #fff;
  }
}

/* 企业列表 */
.enterprise-list {
  padding: 12px 16px;
}

.enterprise-item {
  display: flex;
  align-items: center;
  background: #fff;
  border-radius: 16px;
  padding: 16px;
  margin-bottom: 12px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
}

.enterprise-logo {
  width: 52px;
  height: 52px;
  background: linear-gradient(135deg, #1A73E8, #4A90E2);
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-right: 14px;
  flex-shrink: 0;
}

.logo-text {
  font-size: 16px;
  font-weight: 600;
  color: #fff;
}

.enterprise-info {
  flex: 1;
  min-width: 0;
}

.enterprise-header {
  display: flex;
  align-items: center;
  margin-bottom: 6px;
}

.enterprise-name {
  font-size: 16px;
  font-weight: 600;
  color: #1A1A1A;
  flex: 1;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.status-tag {
  flex-shrink: 0;
  padding: 3px 10px;
  font-size: 11px;
  border-radius: 12px;
  margin-left: 8px;

  &.cooperating { background: rgba(52, 199, 89, 0.1); color: #34C759; }
  &.visited { background: rgba(0, 191, 165, 0.1); color: #00BFA5; }
  &.contacted { background: rgba(255, 149, 0, 0.1); color: #FF9500; }
  &.potential { background: rgba(158, 158, 158, 0.1); color: #9E9E9E; }
}

.enterprise-meta {
  display: flex;
  align-items: center;
  margin-bottom: 6px;
}

.meta-item {
  font-size: 13px;
  color: #9E9E9E;
}

.meta-dot {
  margin: 0 6px;
  color: #E0E0E0;
}

.enterprise-contact {
  display: flex;
  align-items: center;
}

.contact-name {
  font-size: 13px;
  color: #5A5A5A;
  margin-right: 12px;
}

.contact-phone {
  font-size: 13px;
  color: #9E9E9E;
}

.enterprise-action {
  flex-shrink: 0;
  padding-left: 12px;
}

.action-arrow {
  font-size: 20px;
  color: #E0E0E0;
}

/* 底部Tabbar */
.tabbar {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 70px;
  background: #fff;
  display: flex;
  box-shadow: 0 -2px 12px rgba(0, 0, 0, 0.06);
  padding-bottom: env(safe-area-inset-bottom);
}

.tabbar-item {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;

  &.active {
    .tabbar-text { color: #1A73E8; }
  }
}

.tabbar-icon {
  font-size: 22px;
  margin-bottom: 4px;
}

.tabbar-text {
  font-size: 11px;
  color: #9E9E9E;
}
</style>
