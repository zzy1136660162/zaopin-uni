<template>
  <view class="login-page">
    <!-- 背景装饰 -->
    <view class="bg-decoration">
      <view class="circle circle-1"></view>
      <view class="circle circle-2"></view>
      <view class="circle circle-3"></view>
    </view>

    <!-- 主要内容 -->
    <view class="login-content">
      <!-- Logo区域 -->
      <view class="logo-section">
        <view class="logo-wrapper">
          <image class="logo" src="/static/logo.png" mode="aspectFit" />
        </view>
        <text class="app-name">北软·链职通</text>
        <text class="app-tagline">链上辽宁 · 企业服务子平台</text>
      </view>

      <!-- 欢迎文字 -->
      <view class="welcome-section">
        <text class="welcome-title">欢迎回来</text>
        <text class="welcome-subtitle">登录后开启企业服务之旅</text>
      </view>

      <!-- 登录按钮 -->
      <view class="login-actions">
        <button class="btn-wechat" @click="handleLogin">
          <view class="btn-icon">
            <text class="icon-wechat">微</text>
          </view>
          <text class="btn-text">微信授权登录</text>
        </button>

        <view class="divider-section">
          <view class="divider-line"></view>
          <text class="divider-text">其他登录方式</text>
          <view class="divider-line"></view>
        </view>

        <view class="other-methods">
          <view class="method-item">
            <text class="method-icon">账</text>
            <text class="method-text">账号登录</text>
          </view>
        </view>
      </view>

      <!-- 协议 -->
      <view class="agreement-section">
        <view class="checkbox-wrapper" @click="toggleAgreement">
          <view class="checkbox" :class="{ checked: agreed }">
            <text v-if="agreed" class="checkbox-check">✓</text>
          </view>
          <text class="agreement-text">
            我已阅读并同意
            <text class="link">《用户协议》</text>
            和
            <text class="link">《隐私政策》</text>
          </text>
        </view>
      </view>
    </view>

    <!-- 底部 -->
    <view class="login-footer">
      <text class="version">v1.0.0</text>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      agreed: false
    }
  },
  methods: {
    toggleAgreement() {
      this.agreed = !this.agreed
    },
    handleLogin() {
      if (!this.agreed) {
        uni.showToast({ title: '请先阅读并同意用户协议', icon: 'none' })
        return
      }
      uni.navigateTo({ url: '/src/pages/teacher/workbench/workbench' })
    }
  }
}
</script>

<style lang="scss" scoped>
.login-page {
  min-height: 100vh;
  background: linear-gradient(180deg, #0F1E45 0%, #1A3A6E 50%, #F8FAFC 100%);
  position: relative;
  overflow: hidden;
}

/* 背景装饰 */
.bg-decoration {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  overflow: hidden;
}

.circle {
  position: absolute;
  border-radius: 50%;
  opacity: 0.1;
}

.circle-1 {
  width: 300px;
  height: 300px;
  background: #1A73E8;
  top: -100px;
  right: -50px;
}

.circle-2 {
  width: 200px;
  height: 200px;
  background: #00BFA5;
  bottom: 20%;
  left: -80px;
}

.circle-3 {
  width: 150px;
  height: 150px;
  background: #1A73E8;
  top: 30%;
  left: -50px;
}

/* 主要内容 */
.login-content {
  position: relative;
  z-index: 1;
  padding: 60px 32px 40px;
}

/* Logo区域 */
.logo-section {
  display: flex;
  flex-direction: column;
  align-items: center;
  margin-bottom: 48px;
}

.logo-wrapper {
  width: 96px;
  height: 96px;
  background: #fff;
  border-radius: 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.15);
  margin-bottom: 24px;
}

.logo {
  width: 60px;
  height: 60px;
}

.app-name {
  font-size: 28px;
  font-weight: 700;
  color: #fff;
  letter-spacing: 2px;
  margin-bottom: 8px;
}

.app-tagline {
  font-size: 14px;
  color: rgba(255, 255, 255, 0.7);
  letter-spacing: 1px;
}

/* 欢迎文字 */
.welcome-section {
  margin-bottom: 48px;
}

.welcome-title {
  display: block;
  font-size: 24px;
  font-weight: 600;
  color: #1A1A1A;
  margin-bottom: 8px;
}

.welcome-subtitle {
  font-size: 15px;
  color: #5A5A5A;
}

/* 登录按钮 */
.login-actions {
  margin-bottom: 32px;
}

.btn-wechat {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 100%;
  height: 56px;
  background: #07C160;
  border: none;
  border-radius: 16px;
  box-shadow: 0 4px 20px rgba(7, 193, 96, 0.4);
}

.btn-icon {
  width: 28px;
  height: 28px;
  background: #fff;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-right: 12px;
}

.icon-wechat {
  font-size: 14px;
  font-weight: 600;
  color: #07C160;
}

.btn-text {
  font-size: 16px;
  font-weight: 500;
  color: #fff;
}

/* 分割线 */
.divider-section {
  display: flex;
  align-items: center;
  margin: 32px 0;
}

.divider-line {
  flex: 1;
  height: 1px;
  background: linear-gradient(90deg, transparent, #E5E5E5, transparent);
}

.divider-text {
  padding: 0 16px;
  font-size: 13px;
  color: #9E9E9E;
}

/* 其他登录方式 */
.other-methods {
  display: flex;
  justify-content: center;
}

.method-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 16px 32px;
  background: #fff;
  border-radius: 12px;
}

.method-icon {
  width: 48px;
  height: 48px;
  background: linear-gradient(135deg, #1A73E8, #4A90E2);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 18px;
  font-weight: 600;
  color: #fff;
  margin-bottom: 8px;
}

.method-text {
  font-size: 13px;
  color: #5A5A5A;
}

/* 协议 */
.agreement-section {
  margin-bottom: 32px;
}

.checkbox-wrapper {
  display: flex;
  align-items: flex-start;
}

.checkbox {
  width: 20px;
  height: 20px;
  border: 2px solid #D1D5DB;
  border-radius: 4px;
  margin-right: 10px;
  margin-top: 2px;
  display: flex;
  align-items: center;
  justify-content: center;

  &.checked {
    background: #1A73E8;
    border-color: #1A73E8;
  }
}

.checkbox-check {
  font-size: 12px;
  font-weight: 700;
  color: #fff;
}

.agreement-text {
  font-size: 12px;
  color: #9E9E9E;
  line-height: 1.6;
}

.link {
  color: #1A73E8;
}

/* 底部 */
.login-footer {
  position: absolute;
  bottom: 24px;
  left: 0;
  right: 0;
  text-align: center;
}

.version {
  font-size: 12px;
  color: rgba(255, 255, 255, 0.5);
}
</style>
