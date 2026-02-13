<template>
  <view class="edit-page">
    <!-- 顶部 -->
    <view class="page-header">
      <view class="status-bar" :style="{ height: statusBarHeight + 'px' }"></view>
      <view class="header-left" @click="goBack">
        <uni-icons type="left" size="20" color="#fff"></uni-icons>
      </view>
      <text class="page-title">{{ isEdit ? '编辑岗位' : '发布岗位' }}</text>
      <view class="header-right" @click="showMenu">
        <uni-icons type="more" size="20" color="#fff"></uni-icons>
      </view>
    </view>

    <scroll-view class="form-scroll" scroll-y>
      <!-- 基本信息 -->
      <view class="form-section">
        <view class="section-title">基本信息</view>

        <view class="form-item">
          <text class="form-label required">岗位名称</text>
          <input class="form-input" v-model="formData.title" placeholder="如：前端开发工程师" />
        </view>

        <view class="form-item">
          <text class="form-label required">薪资范围</text>
          <view class="salary-input">
            <input class="form-input" v-model="formData.salaryMin" type="number" placeholder="最低" />
            <text class="salary-divider">-</text>
            <input class="form-input" v-model="formData.salaryMax" type="number" placeholder="最高" />
            <text class="salary-unit">K</text>
          </view>
        </view>

        <view class="form-item">
          <text class="form-label required">招聘人数</text>
          <input class="form-input" v-model="formData.hiringCount" type="number" placeholder="请输入招聘人数" />
        </view>

        <view class="form-item">
          <text class="form-label required">工作地点</text>
          <input class="form-input" v-model="formData.location" placeholder="如：北京市海淀区" />
        </view>

        <view class="form-item">
          <text class="form-label">职位类型</text>
          <view class="tag-selector">
            <view
              class="tag-item"
              :class="{ active: formData.type === '全职' }"
              @click="formData.type = '全职'"
            >全职</view>
            <view
              class="tag-item"
              :class="{ active: formData.type === '兼职' }"
              @click="formData.type = '兼职'"
            >兼职</view>
            <view
              class="tag-item"
              :class="{ active: formData.type === '实习' }"
              @click="formData.type = '实习'"
            >实习</view>
          </view>
        </view>
      </view>

      <!-- 岗位要求 -->
      <view class="form-section">
        <view class="section-title">岗位要求</view>

        <view class="form-item">
          <text class="form-label">学历要求</text>
          <picker :range="educationOptions" @change="onEducationChange">
            <view class="picker-value">
              <text>{{ formData.education || '请选择学历要求' }}</text>
              <uni-icons type="bottom" size="12" color="#9E9E9E"></uni-icons>
            </view>
          </picker>
        </view>

        <view class="form-item">
          <text class="form-label">工作经验</text>
          <picker :range="experienceOptions" @change="onExperienceChange">
            <view class="picker-value">
              <text>{{ formData.experience || '请选择工作经验' }}</text>
              <uni-icons type="bottom" size="12" color="#9E9E9E"></uni-icons>
            </view>
          </picker>
        </view>

        <view class="form-item">
          <text class="form-label">年龄要求</text>
          <view class="salary-input">
            <input class="form-input" v-model="formData.ageMin" type="number" placeholder="最小" />
            <text class="salary-divider">-</text>
            <input class="form-input" v-model="formData.ageMax" type="number" placeholder="最大" />
            <text class="salary-unit">岁</text>
          </view>
        </view>
      </view>

      <!-- 技能要求 -->
      <view class="form-section">
        <view class="section-header">
          <text class="section-title">技能要求</text>
          <view class="add-btn" @click="showSkillPicker">
            <uni-icons type="plus" size="14" color="#1A73E8"></uni-icons>
            <text class="add-text">添加</text>
          </view>
        </view>
        <view class="skill-tags" v-if="formData.skills && formData.skills.length > 0">
          <view class="skill-tag" v-for="(skill, index) in formData.skills" :key="index">
            <text>{{ skill }}</text>
            <uni-icons type="close" size="12" color="#1A73E8" @click="removeSkill(index)"></uni-icons>
          </view>
        </view>
        <view class="empty-skills" v-else>
          <text>点击上方添加技能要求</text>
        </view>
      </view>

      <!-- 职位描述 -->
      <view class="form-section">
        <view class="section-title">职位描述</view>
        <textarea class="form-textarea" v-model="formData.description" placeholder="请详细描述岗位职责和要求..." />
      </view>

      <!-- 薪资福利 -->
      <view class="form-section">
        <view class="section-header">
          <text class="section-title">薪资福利</text>
        </view>
        <view class="benefit-tags">
          <view
            class="benefit-tag"
            :class="{ active: formData.benefits.includes(item) }"
            v-for="item in benefitOptions"
            :key="item"
            @click="toggleBenefit(item)"
          >
            {{ item }}
          </view>
        </view>
      </view>
    </scroll-view>

    <!-- 底部操作 -->
    <view class="bottom-bar">
      <view class="bar-btn secondary" @click="saveDraft">
        <text>保存草稿</text>
      </view>
      <view class="bar-btn primary" @click="submitForm">
        <text>{{ isEdit ? '保存修改' : '立即发布' }}</text>
      </view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      statusBarHeight: 20,
      isEdit: false,
      jobId: null,
      educationOptions: ['不限', '初中', '高中', '中专', '大专', '本科', '硕士', '博士'],
      experienceOptions: ['不限', '应届毕业生', '1年以下', '1-3年', '3-5年', '5-10年', '10年以上'],
      benefitOptions: ['五险一金', '六险一金', '带薪年假', '弹性工作', '定期体检', '餐补', '房补', '交通补贴', '股票期权', '年终奖', '项目奖金', '节日福利'],
      formData: {
        title: '',
        salaryMin: '',
        salaryMax: '',
        hiringCount: '',
        location: '',
        type: '全职',
        education: '',
        experience: '',
        ageMin: '',
        ageMax: '',
        skills: [],
        description: '',
        benefits: []
      }
    }
  },
  onLoad(options) {
    const systemInfo = uni.getSystemInfoSync()
    this.statusBarHeight = systemInfo.statusBarHeight || 20

    if (options.id) {
      this.isEdit = true
      this.jobId = options.id
      this.loadJobDetail()
    }
  },
  methods: {
    goBack() {
      uni.navigateBack()
    },
    showMenu() {
      uni.showActionSheet({
        itemList: ['预览岗位', '删除岗位'],
        success: (res) => {
          if (res.tapIndex === 1) {
            this.deleteJob()
          }
        }
      })
    },
    loadJobDetail() {
      // 模拟加载岗位详情
    },
    onEducationChange(e) {
      this.formData.education = this.educationOptions[e.detail.value]
    },
    onExperienceChange(e) {
      this.formData.experience = this.experienceOptions[e.detail.value]
    },
    showSkillPicker() {
      const skills = ['Vue', 'React', 'Angular', 'Node.js', 'Java', 'Python', 'Go', 'PHP', 'MySQL', 'MongoDB', 'Redis', 'Docker', 'Kubernetes', 'AWS', '小程序', 'TypeScript']
      uni.showActionSheet({
        itemList: skills,
        success: (res) => {
          if (!this.formData.skills) this.formData.skills = []
          if (!this.formData.skills.includes(skills[res.tapIndex])) {
            this.formData.skills.push(skills[res.tapIndex])
          }
        }
      })
    },
    removeSkill(index) {
      this.formData.skills.splice(index, 1)
    },
    toggleBenefit(item) {
      const index = this.formData.benefits.indexOf(item)
      if (index > -1) {
        this.formData.benefits.splice(index, 1)
      } else {
        this.formData.benefits.push(item)
      }
    },
    saveDraft() {
      uni.showToast({ title: '已保存草稿', icon: 'success' })
    },
    submitForm() {
      if (!this.formData.title) {
        uni.showToast({ title: '请输入岗位名称', icon: 'none' })
        return
      }
      if (!this.formData.salaryMin || !this.formData.salaryMax) {
        uni.showToast({ title: '请填写薪资范围', icon: 'none' })
        return
      }
      if (!this.formData.hiringCount) {
        uni.showToast({ title: '请输入招聘人数', icon: 'none' })
        return
      }

      uni.showToast({ title: this.isEdit ? '修改成功' : '发布成功', icon: 'success' })
      setTimeout(() => {
        uni.navigateBack()
      }, 1500)
    },
    deleteJob() {
      uni.showModal({
        title: '确认删除',
        content: '确定要删除该岗位吗？',
        success: (res) => {
          if (res.confirm) {
            uni.navigateBack()
          }
        }
      })
    }
  }
}
</script>

<style lang="scss" scoped>
/* 设计Tokens */
$primary: #1A73E8;
$text-primary: #1A1A1A;
$text-secondary: #5A5A5A;
$text-tertiary: #9E9E9E;
$bg-page: #F5F5F7;
$bg-card: #FFFFFF;

.edit-page {
  min-height: 100vh;
  background: $bg-page;
  display: flex;
  flex-direction: column;
}

/* 顶部 */
.page-header {
  position: relative;
  background: linear-gradient(135deg, #1A73E8, #4A90E2);
  padding-bottom: 32rpx;
  flex-shrink: 0;
}

.status-bar {
  width: 100%;
}

.header-left, .header-right {
  position: absolute;
  top: calc(env(safe-area-inset-top) + 16rpx);
  width: 80rpx;
  height: 80rpx;
  display: flex;
  align-items: center;
  justify-content: center;
}

.header-left { left: 16rpx; }
.header-right { right: 16rpx; }

.page-title {
  display: block;
  text-align: center;
  font-size: 36rpx;
  font-weight: 600;
  color: #fff;
  padding-top: calc(env(safe-area-inset-top) + 16rpx);
}

/* 表单 */
.form-scroll {
  flex: 1;
  height: calc(100vh - 200rpx - env(safe-area-inset-bottom));
}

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
  font-size: 30rpx;
  font-weight: 600;
  color: $text-primary;
  margin-bottom: 24rpx;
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

.form-item {
  margin-bottom: 32rpx;
}

.form-label {
  display: block;
  font-size: 28rpx;
  color: $text-secondary;
  margin-bottom: 16rpx;

  &.required::after {
    content: ' *';
    color: #FF3B30;
  }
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

.salary-input {
  display: flex;
  align-items: center;
}

.salary-divider {
  margin: 0 16rpx;
  color: $text-tertiary;
}

.salary-unit {
  margin-left: 16rpx;
  color: $text-tertiary;
}

.tag-selector {
  display: flex;
  gap: 16rpx;
}

.tag-item {
  padding: 16rpx 32rpx;
  background: $bg-page;
  border-radius: 16rpx;
  font-size: 26rpx;
  color: $text-secondary;

  &.active {
    background: rgba(26,115,232,0.1);
    color: $primary;
  }
}

.picker-value {
  display: flex;
  justify-content: space-between;
  align-items: center;
  height: 88rpx;
  background: $bg-page;
  border-radius: 16rpx;
  padding: 0 24rpx;
  font-size: 28rpx;
  color: $text-tertiary;
}

.form-textarea {
  width: 100%;
  height: 240rpx;
  background: $bg-page;
  border-radius: 16rpx;
  padding: 24rpx;
  font-size: 28rpx;
  box-sizing: border-box;
}

/* 技能标签 */
.skill-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 16rpx;
}

.skill-tag {
  display: flex;
  align-items: center;
  padding: 12rpx 20rpx;
  background: rgba(26,115,232,0.1);
  color: $primary;
  font-size: 26rpx;
  border-radius: 16rpx;
}

.empty-skills {
  padding: 32rpx;
  text-align: center;
  font-size: 26rpx;
  color: $text-tertiary;
}

/* 福利标签 */
.benefit-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 16rpx;
}

.benefit-tag {
  padding: 16rpx 24rpx;
  background: $bg-page;
  color: $text-secondary;
  font-size: 26rpx;
  border-radius: 16rpx;

  &.active {
    background: rgba(26,115,232,0.1);
    color: $primary;
  }
}

/* 底部操作 */
.bottom-bar {
  display: flex;
  background: $bg-card;
  padding: 24rpx 32rpx;
  padding-bottom: calc(24rpx + env(safe-area-inset-bottom));
  box-shadow: 0 -4rpx 24rpx rgba(0,0,0,0.06);
  flex-shrink: 0;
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

  &.secondary {
    background: $bg-page;
    color: $text-secondary;
    margin-right: 16rpx;
  }

  &.primary {
    background: linear-gradient(135deg, $primary, #4A90E2);
    color: #fff;
  }
}
</style>
