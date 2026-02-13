<template>
  <view class="visit-form-page">
    <!-- 顶部 -->
    <view class="page-header">
      <!-- 状态栏占位 -->
      <view class="status-bar"></view>
      <view class="header-left" @click="goBack">
        <uni-icons type="left" size="20" color="#fff"></uni-icons>
      </view>
      <text class="page-title">{{ isEdit ? '编辑走访' : '新建走访' }}</text>
      <view class="header-right" @click="showSaveMenu">
        <uni-icons type="more" size="20" color="#fff"></uni-icons>
      </view>
    </view>

    <!-- 企业信息 -->
    <view class="company-card" v-if="formData.companyName">
      <view class="company-info">
        <text class="company-name">{{ formData.companyName }}</text>
        <text class="company-address">{{ formData.companyAddress }}</text>
      </view>
      <view class="company-status" :class="formData.status">{{ formData.statusText }}</view>
    </view>

    <!-- 选择企业 -->
    <view class="select-company" v-else @click="selectCompany">
      <uni-icons type="plus" size="20" color="#1A73E8"></uni-icons>
      <text class="select-text">选择走访企业</text>
    </view>

    <!-- 签到模块 -->
    <view class="form-section">
      <view class="section-title">
        <text class="title-text">签到信息</text>
        <view class="section-tag required">必填</view>
      </view>

      <!-- 签到状态 -->
      <view class="checkin-status">
        <view class="status-item" :class="{ active: formData.checkinTime }">
          <uni-icons type="location" size="24" :color="formData.checkinTime ? '#34C759' : '#9E9E9E'"></uni-icons>
          <text class="status-label">{{ formData.checkinTime || '未签到' }}</text>
        </view>
        <view class="status-divider"></view>
        <view class="status-item" :class="{ active: formData.checkoutTime }">
          <uni-icons type="location-filled" size="24" :color="formData.checkoutTime ? '#34C759' : '#9E9E9E'"></uni-icons>
          <text class="status-label">{{ formData.checkoutTime || '未签退' }}</text>
        </view>
      </view>

      <!-- 签到按钮 -->
      <view class="checkin-actions">
        <view class="action-btn primary" v-if="!formData.checkinTime" @click="handleCheckin">
          <uni-icons type="location" size="18" color="#fff"></uni-icons>
          <text>签到</text>
        </view>
        <view class="action-btn" v-else-if="!formData.checkoutTime" @click="handleCheckout">
          <uni-icons type="location-filled" size="18" color="#1A73E8"></uni-icons>
          <text class="text-primary">签退</text>
        </view>
        <view class="action-btn done" v-else>
          <uni-icons type="checkmark" size="18" color="#34C759"></uni-icons>
          <text class="text-success">已完成</text>
        </view>
      </view>
    </view>

    <!-- 照片上传 -->
    <view class="form-section">
      <view class="section-title">
        <text class="title-text">现场照片</text>
        <view class="section-tag" :class="formData.frontPhoto ? '' : 'required'">{{ formData.frontPhoto ? '已上传' : '必填' }}</view>
      </view>

      <view class="photo-grid">
        <!-- 门头照 -->
        <view class="photo-item">
          <view class="photo-box" @click="uploadPhoto('front')">
            <image v-if="formData.frontPhoto" :src="formData.frontPhoto" mode="aspectFill" class="photo-img" />
            <view v-else class="photo-placeholder">
              <uni-icons type="camera" size="32" color="#9E9E9E"></uni-icons>
              <text class="placeholder-text">门头照</text>
            </view>
          </view>
          <text class="photo-label">门头照 *</text>
        </view>

        <!-- 合影 -->
        <view class="photo-item">
          <view class="photo-box" @click="uploadPhoto('group')">
            <image v-if="formData.groupPhoto" :src="formData.groupPhoto" mode="aspectFill" class="photo-img" />
            <view v-else class="photo-placeholder">
              <uni-icons type="camera" size="32" color="#9E9E9E"></uni-icons>
              <text class="placeholder-text">合影</text>
            </view>
          </view>
          <text class="photo-label">合影</text>
        </view>

        <!-- 环境照 -->
        <view class="photo-item">
          <view class="photo-box" @click="uploadPhoto('environment')">
            <image v-if="formData.environmentPhoto" :src="formData.environmentPhoto" mode="aspectFill" class="photo-img" />
            <view v-else class="photo-placeholder">
              <uni-icons type="camera" size="32" color="#9E9E9E"></uni-icons>
              <text class="placeholder-text">环境</text>
            </view>
          </view>
          <text class="photo-label">环境</text>
        </view>
      </view>
    </view>

    <!-- 企业基本信息 -->
    <view class="form-section">
      <view class="section-title">
        <text class="title-text">企业基本信息</text>
      </view>

      <view class="form-item">
        <text class="form-label">企业名称</text>
        <input class="form-input" v-model="formData.companyName" placeholder="请输入企业名称" />
      </view>

      <view class="form-item">
        <text class="form-label">联系人</text>
        <input class="form-input" v-model="formData.contact" placeholder="请输入联系人姓名" />
      </view>

      <view class="form-item">
        <text class="form-label">联系电话</text>
        <input class="form-input" v-model="formData.contactPhone" type="number" placeholder="请输入联系电话" />
      </view>

      <view class="form-item">
        <text class="form-label">企业地址</text>
        <input class="form-input" v-model="formData.companyAddress" placeholder="请输入企业地址" />
      </view>
    </view>

    <!-- 岗位需求 -->
    <view class="form-section">
      <view class="section-header">
        <view class="section-title">
          <text class="title-text">岗位需求</text>
        </view>
        <view class="add-btn" @click="addJob">
          <uni-icons type="plus" size="14" color="#1A73E8"></uni-icons>
          <text class="add-text">添加岗位</text>
        </view>
      </view>

      <view class="job-list" v-if="formData.jobs && formData.jobs.length > 0">
        <view class="job-card" v-for="(job, index) in formData.jobs" :key="index">
          <view class="job-header">
            <text class="job-title">{{ job.title || '未命名岗位' }}</text>
            <view class="job-delete" @click="removeJob(index)">
              <uni-icons type="close" size="14" color="#FF3B30"></uni-icons>
            </view>
          </view>
          <view class="job-content">
            <view class="job-item">
              <text class="job-label">岗位名称</text>
              <input class="job-input" v-model="job.title" placeholder="如：前端开发工程师" />
            </view>
            <view class="job-item">
              <text class="job-label">招聘人数</text>
              <input class="job-input" v-model="job.count" type="number" placeholder="请输入人数" />
            </view>
            <view class="job-item">
              <text class="job-label">薪资范围</text>
              <input class="job-input" v-model="job.salary" placeholder="如：10K-20K" />
            </view>
            <view class="job-item">
              <text class="job-label">岗位要求</text>
              <textarea class="job-textarea" v-model="job.requirements" placeholder="请输入岗位要求" />
            </view>
          </view>
        </view>
      </view>

      <view class="empty-jobs" v-else>
        <text class="empty-text">暂无岗位信息，点击上方添加</text>
      </view>
    </view>

    <!-- 走访备注 -->
    <view class="form-section">
      <view class="section-title">
        <text class="title-text">走访备注</text>
      </view>
      <textarea class="remark-textarea" v-model="formData.remark" placeholder="请输入走访备注..." />
    </view>

    <!-- 底部操作栏 -->
    <view class="bottom-bar">
      <view class="bar-btn draft" @click="saveDraft">
        <text>保存草稿</text>
      </view>
      <view class="bar-btn submit" @click="submitForm">
        <text>提交</text>
      </view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      isEdit: false,
      formData: {
        companyName: '',
        companyAddress: '',
        contact: '',
        contactPhone: '',
        status: 'draft',
        statusText: '草稿',
        checkinTime: '',
        checkoutTime: '',
        checkinLat: '',
        checkinLng: '',
        frontPhoto: '',
        groupPhoto: '',
        environmentPhoto: '',
        jobs: [],
        remark: ''
      },
      draftId: null
    }
  },
  onLoad(options) {
    if (options.id) {
      this.isEdit = true
      this.draftId = options.id
      this.loadDraft()
    }
  },
  methods: {
    goBack() {
      uni.navigateBack()
    },
    selectCompany() {
      uni.navigateTo({ url: '/src/pages/teacher/enterprise/enterprise' })
    },
    showSaveMenu() {
      uni.showActionSheet({
        itemList: ['保存草稿', '放弃编辑'],
        success: (res) => {
          if (res.tapIndex === 0) {
            this.saveDraft()
          } else {
            this.goBack()
          }
        }
      })
    },
    async handleCheckin() {
      try {
        const location = await this.getLocation()
        this.formData.checkinLat = location.latitude
        this.formData.checkinLng = location.longitude
        this.formData.checkinTime = this.formatTime(new Date())
        this.formData.status = 'in_progress'
        this.formData.statusText = '进行中'
        uni.showToast({ title: '签到成功', icon: 'success' })
      } catch (e) {
        uni.showToast({ title: '签到失败', icon: 'none' })
      }
    },
    async handleCheckout() {
      uni.showModal({
        title: '确认签退',
        content: '确定要签退吗？',
        success: (res) => {
          if (res.confirm) {
            this.formData.checkoutTime = this.formatTime(new Date())
            this.formData.status = 'completed'
            this.formData.statusText = '已完成'
            uni.showToast({ title: '签退成功', icon: 'success' })
          }
        }
      })
    },
    getLocation() {
      return new Promise((resolve, reject) => {
        uni.getLocation({
          type: 'wgs84',
          success: (res) => resolve(res),
          fail: (err) => reject(err)
        })
      })
    },
    formatTime(date) {
      const y = date.getFullYear()
      const m = String(date.getMonth() + 1).padStart(2, '0')
      const d = String(date.getDate()).padStart(2, '0')
      const h = String(date.getHours()).padStart(2, '0')
      const min = String(date.getMinutes()).padStart(2, '0')
      return y + '-' + m + '-' + d + ' ' + h + ':' + min
    },
    uploadPhoto(type) {
      uni.chooseImage({
        count: 1,
        sizeType: ['compressed'],
        sourceType: ['camera', 'album'],
        success: (res) => {
          const tempFilePath = res.tempFilePaths[0]
          if (type === 'front') this.formData.frontPhoto = tempFilePath
          else if (type === 'group') this.formData.groupPhoto = tempFilePath
          else if (type === 'environment') this.formData.environmentPhoto = tempFilePath
          uni.showToast({ title: '上传成功', icon: 'success' })
        }
      })
    },
    addJob() {
      if (!this.formData.jobs) this.formData.jobs = []
      this.formData.jobs.push({
        title: '',
        count: '',
        salary: '',
        requirements: ''
      })
    },
    removeJob(index) {
      this.formData.jobs.splice(index, 1)
    },
    saveDraft() {
      uni.showToast({ title: '已保存草稿', icon: 'success' })
    },
    submitForm() {
      if (!this.formData.companyName) {
        uni.showToast({ title: '请选择企业', icon: 'none' })
        return
      }
      if (!this.formData.frontPhoto) {
        uni.showToast({ title: '请上传门头照', icon: 'none' })
        return
      }
      if (!this.formData.checkinTime) {
        uni.showToast({ title: '请先签到', icon: 'none' })
        return
      }

      uni.showModal({
        title: '确认提交',
        content: '提交后将不能修改，确定要提交吗？',
        success: (res) => {
          if (res.confirm) {
            this.formData.status = 'completed'
            this.formData.statusText = '已完成'
            uni.showToast({ title: '提交成功', icon: 'success' })
            setTimeout(() => {
              uni.navigateBack()
            }, 1500)
          }
        }
      })
    },
    loadDraft() {
      // 模拟加载草稿数据
    }
  }
}
</script>

<style lang="scss" scoped>
/* 设计Tokens - 使用rpx响应式单位 */
$primary: #1A73E8;
$text-primary: #1A1A1A;
$text-secondary: #5A5A5A;
$text-tertiary: #9E9E9E;
$bg-page: #F5F5F7;
$bg-card: #FFFFFF;
$success: #34C759;
$error: #FF3B30;
$warning: #FF9500;

.visit-form-page {
  min-height: 100vh;
  background: $bg-page;
  padding-bottom: 160rpx;
}

.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: linear-gradient(135deg, #1A73E8, #4A90E2);
  padding-bottom: 32rpx;
  padding-left: 32rpx;
  padding-right: 32rpx;
}

/* 状态栏占位 - 防止被小程序胶囊按钮遮挡 */
.status-bar {
  height: env(safe-area-inset-top);
  width: 100%;
}

.header-left, .header-right {
  width: 80rpx;
  height: 80rpx;
  display: flex;
  align-items: center;
  justify-content: center;
}

.page-title {
  font-size: 36rpx;
  font-weight: 600;
  color: #fff;
}

/* 企业信息卡片 */
.company-card {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: $bg-card;
  margin: 32rpx;
  padding: 32rpx;
  border-radius: 24rpx;
  box-shadow: 0 4rpx 16rpx rgba(0,0,0,0.04);
}

.company-info {
  flex: 1;
}

.company-name {
  display: block;
  font-size: 32rpx;
  font-weight: 600;
  color: $text-primary;
  margin-bottom: 8rpx;
}

.company-address {
  font-size: 26rpx;
  color: $text-tertiary;
}

.company-status {
  padding: 8rpx 20rpx;
  font-size: 24rpx;
  border-radius: 20rpx;

  &.draft { background: rgba(158,158,158,0.1); color: $text-tertiary; }
  &.in_progress { background: rgba(26,115,232,0.1); color: $primary; }
  &.completed { background: rgba(52,199,89,0.1); color: $success; }
}

/* 选择企业 */
.select-company {
  display: flex;
  align-items: center;
  justify-content: center;
  background: $bg-card;
  margin: 32rpx;
  padding: 48rpx;
  border-radius: 24rpx;
  border: 2rpx dashed $primary;
}

.select-text {
  margin-left: 16rpx;
  font-size: 28rpx;
  color: $primary;
}

/* 表单区块 */
.form-section {
  background: $bg-card;
  margin: 32rpx;
  padding: 32rpx;
  border-radius: 24rpx;
  box-shadow: 0 4rpx 16rpx rgba(0,0,0,0.04);
}

.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24rpx;
}

.section-title {
  display: flex;
  align-items: center;
  margin-bottom: 24rpx;
}

.title-text {
  font-size: 30rpx;
  font-weight: 600;
  color: $text-primary;
}

.section-tag {
  margin-left: 16rpx;
  padding: 4rpx 16rpx;
  font-size: 22rpx;
  border-radius: 12rpx;
  background: rgba(158,158,158,0.1);
  color: $text-tertiary;

  &.required {
    background: rgba(26,115,232,0.1);
    color: $primary;
  }
}

.add-btn {
  display: flex;
  align-items: center;
  padding: 12rpx 20rpx;
  background: rgba(26,115,232,0.1);
  border-radius: 16rpx;
}

.add-text {
  margin-left: 8rpx;
  font-size: 24rpx;
  color: $primary;
}

/* 签到状态 */
.checkin-status {
  display: flex;
  align-items: center;
  background: $bg-page;
  border-radius: 16rpx;
  padding: 24rpx;
  margin-bottom: 24rpx;
}

.status-item {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;

  &.active .status-label {
    color: $success;
  }
}

.status-divider {
  width: 2rpx;
  height: 60rpx;
  background: #E5E5E5;
}

.status-label {
  margin-top: 12rpx;
  font-size: 24rpx;
  color: $text-tertiary;
}

.checkin-actions {
  display: flex;
  justify-content: center;
}

.action-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 24rpx 80rpx;
  border-radius: 40rpx;
  font-size: 28rpx;
  background: #F5F5F5;
  color: $text-secondary;

  &.primary {
    background: linear-gradient(135deg, $primary, #4A90E2);
    color: #fff;
  }

  &.done {
    background: rgba(52,199,89,0.1);
  }

  .text-primary { color: $primary; }
  .text-success { color: $success; }
}

/* 照片上传 */
.photo-grid {
  display: flex;
  gap: 24rpx;
}

.photo-item {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
}

.photo-box {
  width: 100%;
  aspect-ratio: 1;
  background: $bg-page;
  border-radius: 16rpx;
  overflow: hidden;
}

.photo-img {
  width: 100%;
  height: 100%;
}

.photo-placeholder {
  width: 100%;
  height: 100%;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
}

.placeholder-text {
  margin-top: 8rpx;
  font-size: 24rpx;
  color: $text-tertiary;
}

.photo-label {
  margin-top: 12rpx;
  font-size: 24rpx;
  color: $text-secondary;
}

/* 表单项 */
.form-item {
  margin-bottom: 24rpx;
}

.form-label {
  display: block;
  font-size: 26rpx;
  color: $text-secondary;
  margin-bottom: 12rpx;
}

.form-input {
  width: 100%;
  height: 88rpx;
  background: $bg-page;
  border-radius: 16rpx;
  padding: 0 24rpx;
  font-size: 28rpx;
  box-sizing: border-box;
}

/* 岗位列表 */
.job-list {
  display: flex;
  flex-direction: column;
  gap: 24rpx;
}

.job-card {
  background: $bg-page;
  border-radius: 16rpx;
  padding: 24rpx;
}

.job-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16rpx;
}

.job-title {
  font-size: 28rpx;
  font-weight: 600;
  color: $text-primary;
}

.job-delete {
  width: 48rpx;
  height: 48rpx;
  display: flex;
  align-items: center;
  justify-content: center;
}

.job-item {
  margin-bottom: 16rpx;
}

.job-label {
  display: block;
  font-size: 24rpx;
  color: $text-tertiary;
  margin-bottom: 8rpx;
}

.job-input {
  width: 100%;
  height: 72rpx;
  background: $bg-card;
  border-radius: 12rpx;
  padding: 0 20rpx;
  font-size: 26rpx;
  box-sizing: border-box;
}

.job-textarea {
  width: 100%;
  height: 160rpx;
  background: $bg-card;
  border-radius: 12rpx;
  padding: 20rpx;
  font-size: 26rpx;
  box-sizing: border-box;
}

.empty-jobs {
  padding: 48rpx;
  text-align: center;
}

.empty-text {
  font-size: 26rpx;
  color: $text-tertiary;
}

/* 备注 */
.remark-textarea {
  width: 100%;
  height: 200rpx;
  background: $bg-page;
  border-radius: 16rpx;
  padding: 24rpx;
  font-size: 28rpx;
  box-sizing: border-box;
}

/* 底部操作栏 */
.bottom-bar {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  display: flex;
  background: $bg-card;
  padding: 24rpx 32rpx;
  padding-bottom: calc(24rpx + env(safe-area-inset-bottom));
  box-shadow: 0 -4rpx 24rpx rgba(0,0,0,0.06);
}

.bar-btn {
  flex: 1;
  height: 96rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 48rpx;
  font-size: 30rpx;
  font-weight: 500;

  &.draft {
    background: $bg-page;
    color: $text-secondary;
    margin-right: 16rpx;
  }

  &.submit {
    background: linear-gradient(135deg, $primary, #4A90E2);
    color: #fff;
  }
}
</style>
