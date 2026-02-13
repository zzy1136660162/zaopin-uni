<template>
  <view class="resume-page">
    <!-- 顶部 -->
    <view class="page-header">
      <text class="page-title">我的简历</text>
      <view class="edit-btn" @click="goEdit">
        <text>编辑</text>
      </view>
    </view>

    <!-- 简历预览 -->
    <view class="resume-preview">
      <!-- 基本信息 -->
      <view class="section basic-info">
        <view class="section-header">
          <text class="section-title">基本信息</text>
        </view>
        <view class="info-row">
          <text class="label">姓名</text>
          <text class="value">{{ resume.name }}</text>
        </view>
        <view class="info-row">
          <text class="label">性别</text>
          <text class="value">{{ resume.gender }}</text>
        </view>
        <view class="info-row">
          <text class="label">学历</text>
          <text class="value">{{ resume.education }}</text>
        </view>
        <view class="info-row">
          <text class="label">专业</text>
          <text class="value">{{ resume.major }}</text>
        </view>
        <view class="info-row">
          <text class="label">毕业年份</text>
          <text class="value">{{ resume.graduationYear }}</text>
        </view>
        <view class="info-row">
          <text class="label">手机</text>
          <text class="value">{{ resume.phone }}</text>
        </view>
        <view class="info-row">
          <text class="label">邮箱</text>
          <text class="value">{{ resume.email }}</text>
        </view>
      </view>

      <!-- 求职意向 -->
      <view class="section">
        <view class="section-header">
          <text class="section-title">求职意向</text>
        </view>
        <view class="info-row">
          <text class="label">期望岗位</text>
          <text class="value">{{ resume.targetJob }}</text>
        </view>
        <view class="info-row">
          <text class="label">期望薪资</text>
          <text class="value salary">{{ resume.expectedSalary }}</text>
        </view>
        <view class="info-row">
          <text class="label">工作地点</text>
          <text class="value">{{ resume.targetLocation }}</text>
        </view>
      </view>

      <!-- 教育经历 -->
      <view class="section">
        <view class="section-header">
          <text class="section-title">教育经历</text>
        </view>
        <view class="edu-item" v-for="edu in resume.educationList" :key="edu.id">
          <view class="edu-header">
            <text class="edu-school">{{ edu.school }}</text>
            <text class="edu-time">{{ edu.period }}</text>
          </view>
          <text class="edu-major">{{ edu.major }} · {{ edu.degree }}</text>
        </view>
      </view>

      <!-- 项目经验 -->
      <view class="section">
        <view class="section-header">
          <text class="section-title">项目经验</text>
        </view>
        <view class="project-item" v-for="project in resume.projects" :key="project.id">
          <view class="project-header">
            <text class="project-name">{{ project.name }}</text>
            <text class="project-time">{{ project.period }}</text>
          </view>
          <text class="project-desc">{{ project.description }}</text>
          <view class="project-tags">
            <text class="tag" v-for="tag in project.techs" :key="tag">{{ tag }}</text>
          </view>
        </view>
      </view>

      <!-- 技能证书 -->
      <view class="section">
        <view class="section-header">
          <text class="section-title">技能证书</text>
        </view>
        <view class="skills-list">
          <view class="skill-tag" v-for="skill in resume.skills" :key="skill">{{ skill }}</view>
        </view>
      </view>

      <!-- 自我评价 -->
      <view class="section">
        <view class="section-header">
          <text class="section-title">自我评价</text>
        </view>
        <text class="summary-text">{{ resume.summary }}</text>
      </view>
    </view>

    <!-- 底部Tabbar -->
    <view class="tabbar">
      <view class="tabbar-item" @click="goHome"><text class="icon">🏠</text><text>首页</text></view>
      <view class="tabbar-item" @click="goJobList"><text class="icon">💼</text><text>岗位</text></view>
      <view class="tabbar-item" @click="goRecommend"><text class="icon">🎯</text><text>推荐</text></view>
      <view class="tabbar-item active"><text class="icon">👤</text><text>我的</text></view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      resume: {
        name: '李明',
        gender: '男',
        education: '本科',
        major: '软件工程',
        graduationYear: '2024',
        phone: '138****8888',
        email: 'liming@example.com',
        targetJob: '前端开发工程师',
        expectedSalary: '15K-25K',
        targetLocation: '北京',
        educationList: [
          { id: 1, school: '北京软件学院', period: '2020-2024', major: '软件工程', degree: '本科' }
        ],
        projects: [
          { id: 1, name: '校园招聘系统', period: '2023.03-2023.06', description: '负责前端架构设计与开发，使用Vue3+TypeScript实现招聘流程管理。', techs: ['Vue3', 'TypeScript', 'Node.js'] },
          { id: 2, name: '在线学习平台', period: '2022.09-2022.12', description: '参与前端开发，实现课程播放、作业提交等功能。', techs: ['React', 'MongoDB'] }
        ],
        skills: ['Vue', 'React', 'JavaScript', 'TypeScript', 'Node.js', 'Git', 'MySQL'],
        summary: '具备扎实的计算机基础知识，熟练掌握前端开发技术栈。有良好的代码编写习惯和团队协作能力，热衷于新技术学习。'
      }
    }
  },
  methods: {
    goEdit() {
      uni.navigateTo({ url: '/src/pages/student/resume-edit/resume-edit' })
    },
    goHome() { uni.navigateTo({ url: '/src/pages/student/home/home' }) },
    goJobList() { uni.navigateTo({ url: '/src/pages/student/job/job' }) },
    goRecommend() { uni.navigateTo({ url: '/src/pages/student/recommendation/recommendation' }) }
  }
}
</script>

<style lang="scss" scoped>
.resume-page { min-height: 100vh; background: #F8FAFC; padding-bottom: 80px; }

.page-header { display: flex; justify-content: space-between; align-items: center; padding: 20px 16px; background: linear-gradient(135deg, #667eea, #764ba2); }
.page-title { font-size: 20px; font-weight: 600; color: #fff; }
.edit-btn { padding: 8px 16px; background: rgba(255,255,255,0.2); border-radius: 16px;
  text { font-size: 14px; color: #fff; }
}

.resume-preview { padding: 16px; }

.section { background: #fff; border-radius: 16px; padding: 16px; margin-bottom: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.04); }
.section-header { margin-bottom: 12px; padding-bottom: 12px; border-bottom: 1px solid #F5F5F5; }
.section-title { font-size: 16px; font-weight: 600; color: #1A1A1A; }

.info-row { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #F8FAFC;
  &:last-child { border-bottom: none; }
}
.label { font-size: 14px; color: #9E9E9E; }
.value { font-size: 14px; color: #1A1A1A;
  &.salary { color: #FF9500; font-weight: 600; }
}

.edu-item { padding: 12px 0; border-bottom: 1px solid #F8FAFC;
  &:last-child { border-bottom: none; }
}
.edu-header { display: flex; justify-content: space-between; margin-bottom: 6px; }
.edu-school { font-size: 15px; font-weight: 600; color: #1A1A1A; }
.edu-time { font-size: 12px; color: #9E9E9E; }
.edu-major { font-size: 13px; color: #5A5A5A; }

.project-item { padding: 12px 0; border-bottom: 1px solid #F8FAFC;
  &:last-child { border-bottom: none; }
}
.project-header { display: flex; justify-content: space-between; margin-bottom: 6px; }
.project-name { font-size: 15px; font-weight: 600; color: #1A1A1A; }
.project-time { font-size: 12px; color: #9E9E9E; }
.project-desc { font-size: 13px; color: #5A5A5A; line-height: 1.6; margin-bottom: 10px; }
.project-tags { display: flex; flex-wrap: wrap; gap: 8px; }
.tag { padding: 4px 10px; font-size: 11px; background: #F0F0F0; color: #5A5A5A; border-radius: 10px; }

.skills-list { display: flex; flex-wrap: wrap; gap: 10px; }
.skill-tag { padding: 6px 14px; font-size: 13px; background: linear-gradient(135deg, #667eea, #764ba2); color: #fff; border-radius: 16px; }

.summary-text { font-size: 14px; color: #5A5A5A; line-height: 1.8; }

.tabbar { position: fixed; bottom: 0; left: 0; right: 0; height: 70px; background: #fff; display: flex; box-shadow: 0 -2px 12px rgba(0,0,0,0.06); padding-bottom: env(safe-area-inset-bottom); }
.tabbar-item { flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: center; .icon { font-size: 22px; margin-bottom: 4px; } text { font-size: 11px; color: #9E9E9E; } &.active text { color: #667eea; } }
</style>
