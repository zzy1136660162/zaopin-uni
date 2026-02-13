<template>
  <view class="teacher-home">
    <!-- 工作台内容 -->
    <view class="page-content">
      <router-view />
    </view>
    <!-- 自定义Tabbar -->
    <view class="custom-tabbar">
      <view
        v-for="item in tabs"
        :key="item.key"
        class="tabbar-item"
        :class="{ active: current === item.key }"
        @click="switchTab(item)"
      >
        <view class="tabbar-icon">
          <u-icon :name="item.icon" :size="22" />
        </view>
        <text class="tabbar-text">{{ item.title }}</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref } from 'vue'

const current = ref('workbench')

const tabs = [
  { key: 'workbench', title: '工作台', icon: 'home', path: '/src/pages/teacher/workbench/workbench' },
  { key: 'visit', title: '走访', icon: 'map', path: '/src/pages/teacher/visit/visit' },
  { key: 'enterprise', title: '企业', icon: 'grid', path: '/src/pages/teacher/enterprise/enterprise' },
  { key: 'job', title: '岗位', icon: 'nav', path: '/src/pages/teacher/job/job' },
  { key: 'profile', title: '我的', icon: 'account', path: '/src/pages/teacher/profile/profile' }
]

const switchTab = (item) => {
  current.value = item.key
  uni.switchTab({ url: item.path })
}
</script>

<style lang="scss" scoped>
.teacher-home {
  min-height: 100vh;
  background: #f5f5f5;
}

.custom-tabbar {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  display: flex;
  background: #fff;
  box-shadow: 0 -1px 10px rgba(0, 0, 0, 0.05);
  z-index: 1000;
  padding-bottom: env(safe-area-inset-bottom);
}

.tabbar-item {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 8px 0;
  color: #9e9e9e;

  &.active {
    color: #1a73e8;
  }
}

.tabbar-icon {
  margin-bottom: 4px;
}

.tabbar-text {
  font-size: 11px;
}
</style>
