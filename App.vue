<template>
  <view></view>
</template>

<script>
export default {
  onLaunch: function() {
    console.log('App Launch')
  }
}
</script>

<style lang="scss">
/* 设计Tokens */
page {
  /* 主色调 */
  --primary: #1A73E8;
  --primary-light: #4A90E2;
  --primary-dark: #1557B0;
  --accent: #00BFA5;
  --accent-light: #33CCBB;

  /* 状态色 */
  --success: #34C759;
  --warning: #FF9500;
  --error: #FF3B30;
  --info: #5AC8FA;

  /* 背景色 */
  --bg-page: #F8FAFC;
  --bg-card: #FFFFFF;

  /* 文字色 */
  --text-primary: #1A1A1A;
  --text-secondary: #5A5A5A;
  --text-tertiary: #9E9E9E;
  --text-white: #FFFFFF;

  /* 边框 */
  --border-light: #F0F0F0;
  --border: #E5E5E5;

  /* 尺寸 */
  --radius-sm: 8px;
  --radius-md: 12px;
  --radius-lg: 16px;
  --radius-xl: 24px;

  /* 阴影 */
  --shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.04);
  --shadow-md: 0 4px 16px rgba(0, 0, 0, 0.08);

  background-color: var(--bg-page);
  font-family: -apple-system, BlinkMacSystemFont, "PingFang SC", "Helvetica Neue", Arial, sans-serif;
  font-size: 14px;
  color: var(--text-primary);
  line-height: 1.5;
}

/* 全局工具类 */
.container { padding: 16px; }

.card {
  background: var(--bg-card);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-sm);
  padding: 16px;
  margin-bottom: 16px;
}

.flex { display: flex; }
.flex-center { display: flex; align-items: center; justify-content: center; }
.flex-between { display: flex; align-items: center; justify-content: space-between; }

.text-primary { color: var(--text-primary); }
.text-secondary { color: var(--text-secondary); }
.text-tertiary { color: var(--text-tertiary); }
.text-white { color: var(--text-white); }

.font-bold { font-weight: 600; }
.font-medium { font-weight: 500; }

.mt-sm { margin-top: 8px; }
.mt-md { margin-top: 16px; }
.mb-sm { margin-bottom: 8px; }
.mb-md { margin-bottom: 16px; }

/* 按钮 */
.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  height: 48px;
  padding: 0 24px;
  border-radius: var(--radius-md);
  font-size: 15px;
  font-weight: 500;
  border: none;
}

.btn-primary {
  background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
  color: var(--text-white);
}

.btn-block { width: 100%; }

/* 标签 */
.tag {
  display: inline-flex;
  align-items: center;
  padding: 4px 12px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 500;
}

.tag-primary { background: rgba(26, 115, 232, 0.1); color: var(--primary); }
.tag-success { background: rgba(52, 199, 89, 0.1); color: var(--success); }
.tag-warning { background: rgba(255, 149, 0, 0.1); color: var(--warning); }
</style>
