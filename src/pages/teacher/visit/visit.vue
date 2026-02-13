<template>
  <view class="visit-page">
    <!-- 顶部 -->
    <view class="page-header">
      <text class="page-title">走访记录</text>
      <view class="add-btn" @click="handleAdd">
        <text class="add-icon">+</text>
      </view>
    </view>

    <!-- 筛选 -->
    <view class="filter-tabs">
      <view class="filter-tab" :class="{ active: filter === 'all' }" @click="filter = 'all'">全部</view>
      <view class="filter-tab" :class="{ active: filter === 'completed' }" @click="filter = 'completed'">已完成</view>
      <view class="filter-tab" :class="{ active: filter === 'in_progress' }" @click="filter = 'in_progress'">进行中</view>
    </view>

    <!-- 列表 -->
    <view class="visit-list">
      <view class="visit-item" v-for="item in filteredList" :key="item.id">
        <view class="visit-header">
          <view class="company-logo">{{ item.companyName.slice(0, 2) }}</view>
          <view class="visit-info">
            <text class="company-name">{{ item.companyName }}</text>
            <text class="visit-time">{{ item.checkinTime }}</text>
          </view>
          <view class="status-tag" :class="item.status">{{ item.statusText }}</view>
        </view>
        <view class="visit-content">
          <view class="content-item">
            <text class="label">签到位置</text>
            <text class="value">{{ item.location }}</text>
          </view>
          <view class="content-item">
            <text class="label">签退时间</text>
            <text class="value">{{ item.checkoutTime || '未签退' }}</text>
          </view>
        </view>
        <view class="visit-actions">
          <view class="action-btn" @click="goToDetail(item.id)">查看详情</view>
          <view class="action-btn primary" v-if="item.status === 'in_progress'" @click="handleCheckout(item.id)">签退</view>
        </view>
      </view>
    </view>

    <!-- 空状态 -->
    <view class="empty-state" v-if="filteredList.length === 0">
      <text class="empty-icon">📋</text>
      <text class="empty-text">暂无走访记录</text>
      <view class="empty-btn" @click="handleAdd">开始走访</view>
    </view>

    <!-- 底部Tabbar -->
    <view class="tabbar">
      <view class="tabbar-item" @click="goHome"><text class="icon">🏠</text><text>工作台</text></view>
      <view class="tabbar-item active"><text class="icon">📍</text><text>走访</text></view>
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
      visits: [
        { id: 1, companyName: '腾讯科技有限公司', status: 'completed', statusText: '已完成', checkinTime: '2024-01-15 09:30', checkoutTime: '2024-01-15 11:45', location: '深圳市南山区科技园' },
        { id: 2, companyName: '阿里云计算有限公司', status: 'completed', statusText: '已完成', checkinTime: '2024-01-14 14:00', checkoutTime: '2024-01-14 16:30', location: '杭州市滨江区阿里巴巴园区' },
        { id: 3, companyName: '字节跳动科技有限公司', status: 'in_progress', statusText: '进行中', checkinTime: '2024-01-15 10:00', checkoutTime: '', location: '北京市海淀区知春路' },
        { id: 4, companyName: '京东科技集团', status: 'completed', statusText: '已完成', checkinTime: '2024-01-13 09:00', checkoutTime: '2024-01-13 12:00', location: '北京市亦庄经济开发区' },
        { id: 5, companyName: '美团网络科技', status: 'completed', statusText: '已完成', checkinTime: '2024-01-12 15:00', checkoutTime: '2024-01-12 17:30', location: '北京市朝阳区望京' },
      ]
    }
  },
  computed: {
    filteredList() {
      if (this.filter === 'all') return this.visits
      return this.visits.filter(v => v.status === this.filter)
    }
  },
  methods: {
    handleAdd() {
      uni.showToast({ title: '选择企业开始走访', icon: 'none' })
    },
    handleCheckout(id) {
      uni.showModal({
        title: '确认签退',
        content: '是否确认完成走访签退？',
        success: (res) => {
          if (res.confirm) {
            const visit = this.visits.find(v => v.id === id)
            if (visit) {
              visit.status = 'completed'
              visit.statusText = '已完成'
              visit.checkoutTime = '2024-01-15 ' + new Date().toTimeString().slice(0, 5)
            }
            uni.showToast({ title: '签退成功', icon: 'success' })
          }
        }
      })
    },
    goToDetail(id) { uni.navigateTo({ url: `/src/pages/teacher/enterprise-detail/enterprise-detail?id=${id}` }) },
    goHome() { uni.navigateTo({ url: '/src/pages/teacher/workbench/workbench' }) },
    goEnterprise() { uni.navigateTo({ url: '/src/pages/teacher/enterprise/enterprise' }) },
    goProfile() { uni.navigateTo({ url: '/src/pages/teacher/profile/profile' }) }
  }
}
</script>

<style lang="scss" scoped>
.visit-page { min-height: 100vh; background: #F8FAFC; padding-bottom: 80px; }

.page-header {
  display: flex; justify-content: space-between; align-items: center;
  padding: 20px 16px; background: linear-gradient(135deg, #1A73E8, #4A90E2);
}
.page-title { font-size: 20px; font-weight: 600; color: #fff; }
.add-btn {
  width: 36px; height: 36px; background: rgba(255,255,255,0.2);
  border-radius: 50%; display: flex; align-items: center; justify-content: center;
}
.add-icon { font-size: 24px; color: #fff; }

.filter-tabs {
  display: flex; padding: 12px 16px; background: #fff; border-bottom: 1px solid #F0F0F0;
}
.filter-tab {
  padding: 8px 16px; font-size: 13px; color: #5A5A5A; background: #F5F5F5;
  border-radius: 20px; margin-right: 10px;
  &.active { background: linear-gradient(135deg, #1A73E8, #4A90E2); color: #fff; }
}

.visit-list { padding: 12px 16px; }
.visit-item {
  background: #fff; border-radius: 16px; padding: 16px; margin-bottom: 12px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.04);
}

.visit-header { display: flex; align-items: center; margin-bottom: 12px; }
.company-logo {
  width: 44px; height: 44px; background: linear-gradient(135deg, #1A73E8, #4A90E2);
  border-radius: 12px; display: flex; align-items: center; justify-content: center;
  margin-right: 12px; font-size: 14px; font-weight: 600; color: #fff;
}
.visit-info { flex: 1; }
.company-name { display: block; font-size: 15px; font-weight: 600; color: #1A1A1A; margin-bottom: 4px; }
.visit-time { font-size: 12px; color: #9E9E9E; }
.status-tag {
  padding: 4px 12px; font-size: 12px; border-radius: 12px;
  &.completed { background: rgba(52,199,89,0.1); color: #34C759; }
  &.in_progress { background: rgba(255,149,0,0.1); color: #FF9500; }
}

.visit-content {
  display: flex; padding: 12px 0; border-top: 1px solid #F5F5F5; border-bottom: 1px solid #F5F5F5;
}
.content-item { flex: 1; }
.label { display: block; font-size: 12px; color: #9E9E9E; margin-bottom: 4px; }
.value { font-size: 13px; color: #1A1A1A; }

.visit-actions { display: flex; justify-content: flex-end; margin-top: 12px; gap: 10px; }
.action-btn {
  padding: 8px 16px; font-size: 13px; color: #5A5A5A; background: #F5F5F5;
  border-radius: 8px;
  &.primary { background: linear-gradient(135deg, #1A73E8, #4A90E2); color: #fff; }
}

.empty-state { padding: 60px 20px; text-align: center; }
.empty-icon { font-size: 48px; display: block; margin-bottom: 16px; }
.empty-text { font-size: 14px; color: #9E9E9E; display: block; margin-bottom: 20px; }
.empty-btn {
  display: inline-block; padding: 12px 32px; background: linear-gradient(135deg, #1A73E8, #4A90E2);
  color: #fff; border-radius: 24px; font-size: 14px;
}

.tabbar {
  position: fixed; bottom: 0; left: 0; right: 0; height: 70px; background: #fff;
  display: flex; box-shadow: 0 -2px 12px rgba(0,0,0,0.06); padding-bottom: env(safe-area-inset-bottom);
}
.tabbar-item {
  flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: center;
  .icon { font-size: 22px; margin-bottom: 4px; }
  text { font-size: 11px; color: #9E9E9E; }
  &.active text { color: #1A73E8; }
}
</style>
