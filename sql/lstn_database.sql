-- ==========================================
-- 北软·链职通 数据库脚本
-- 数据库: lstn_db
-- 表前缀: LSTN_
-- ==========================================

-- ----------------------------
-- 1. 用户表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_user`;
CREATE TABLE `lstn_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `openid` varchar(128) NOT NULL COMMENT '微信openid',
  `unionid` varchar(128) DEFAULT NULL COMMENT '微信unionid',
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `nickname` varchar(50) DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像URL',
  `phone` varchar(20) DEFAULT NULL COMMENT '手机号',
  `role` varchar(20) NOT NULL COMMENT '角色: teacher/student/enterprise/leader/admin',
  `enterprise_id` bigint(20) DEFAULT NULL COMMENT '企业ID(企业HR)',
  `school_id` bigint(20) DEFAULT NULL COMMENT '学校ID(教师)',
  `student_id` bigint(20) DEFAULT NULL COMMENT '学生ID',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态: 0禁用 1正常',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_openid` (`openid`),
  KEY `idx_role` (`role`),
  KEY `idx_enterprise` (`enterprise_id`),
  KEY `idx_school` (`school_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ----------------------------
-- 2. 学校表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_school`;
CREATE TABLE `lstn_school` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '学校ID',
  `name` varchar(100) NOT NULL COMMENT '学校名称',
  `code` varchar(50) DEFAULT NULL COMMENT '学校代码',
  `province` varchar(50) DEFAULT NULL COMMENT '省份',
  `city` varchar(50) DEFAULT NULL COMMENT '城市',
  `district` varchar(50) DEFAULT NULL COMMENT '区/县',
  `address` varchar(255) DEFAULT NULL COMMENT '地址',
  `contact_name` varchar(50) DEFAULT NULL COMMENT '联系人',
  `contact_phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态: 0禁用 1正常',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学校表';

-- ----------------------------
-- 3. 企业表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_enterprise`;
CREATE TABLE `lstn_enterprise` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '企业ID',
  `name` varchar(100) NOT NULL COMMENT '企业名称',
  `short_name` varchar(50) DEFAULT NULL COMMENT '企业简称',
  `logo` varchar(255) DEFAULT NULL COMMENT 'Logo URL',
  `industry` varchar(50) DEFAULT NULL COMMENT '行业',
  `scale` varchar(20) DEFAULT NULL COMMENT '规模: small/medium/large',
  `province` varchar(50) DEFAULT NULL COMMENT '省份',
  `city` varchar(50) DEFAULT NULL COMMENT '城市',
  `district` varchar(50) DEFAULT NULL COMMENT '区/县',
  `address` varchar(255) DEFAULT NULL COMMENT '详细地址',
  `longitude` decimal(10,7) DEFAULT NULL COMMENT '经度',
  `latitude` decimal(10,7) DEFAULT NULL COMMENT '纬度',
  `contact_name` varchar(50) DEFAULT NULL COMMENT '联系人',
  `contact_phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `description` text COMMENT '企业简介',
  `status` varchar(20) NOT NULL DEFAULT 'potential' COMMENT '状态: potential/contacted/visited/cooperating/closed',
  `creator_id` bigint(20) DEFAULT NULL COMMENT '创建人ID(教师)',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_status` (`status`),
  KEY `idx_industry` (`industry`),
  KEY `idx_city` (`city`),
  KEY `idx_creator` (`creator_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='企业表';

-- ----------------------------
-- 4. 线索/跟进记录表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_lead`;
CREATE TABLE `lstn_lead` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '线索ID',
  `company_id` bigint(20) NOT NULL COMMENT '企业ID',
  `status` varchar(20) NOT NULL DEFAULT 'potential' COMMENT '状态: potential/contacted/visited/cooperating/closed',
  `next_action_time` datetime DEFAULT NULL COMMENT '下次跟进时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  `create_by` bigint(20) NOT NULL COMMENT '创建人ID(教师)',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_company` (`company_id`),
  KEY `idx_status` (`status`),
  KEY `idx_create_by` (`create_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='线索/跟进记录表';

-- ----------------------------
-- 5. 走访记录表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_visit`;
CREATE TABLE `lstn_visit` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '走访ID',
  `company_id` bigint(20) NOT NULL COMMENT '企业ID',
  `company_name` varchar(100) DEFAULT NULL COMMENT '企业名称',
  `teacher_id` bigint(20) NOT NULL COMMENT '教师ID',
  `teacher_name` varchar(50) DEFAULT NULL COMMENT '教师姓名',
  `checkin_time` datetime DEFAULT NULL COMMENT '签到时间',
  `checkin_lat` decimal(10,7) DEFAULT NULL COMMENT '签到纬度',
  `checkin_lng` decimal(10,7) DEFAULT NULL COMMENT '签到经度',
  `checkin_photo` varchar(255) DEFAULT NULL COMMENT '签到照片',
  `checkout_time` datetime DEFAULT NULL COMMENT '签退时间',
  `status` varchar(20) NOT NULL DEFAULT 'checked_in' COMMENT '状态: checked_in/in_progress/completed/cancelled',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_company` (`company_id`),
  KEY `idx_teacher` (`teacher_id`),
  KEY `idx_status` (`status`),
  KEY `idx_checkin_time` (`checkin_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='走访记录表';

-- ----------------------------
-- 6. 走访表单数据表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_visit_form`;
CREATE TABLE `lstn_visit_form` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '表单ID',
  `visit_id` bigint(20) NOT NULL COMMENT '走访记录ID',
  `code` varchar(50) NOT NULL COMMENT '表单编码',
  `version` varchar(20) NOT NULL DEFAULT '1.0' COMMENT '版本',
  `module_a` json DEFAULT NULL COMMENT '模块A: 企业基本信息',
  `module_b` json DEFAULT NULL COMMENT '模块B: 经营情况',
  `module_c` json DEFAULT NULL COMMENT '模块C: 人才需求',
  `module_e` json DEFAULT NULL COMMENT '模块E: 备注',
  `status` varchar(20) NOT NULL DEFAULT 'draft' COMMENT '状态: draft/submitted',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_visit` (`visit_id`),
  KEY `idx_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='走访表单数据表';

-- ----------------------------
-- 7. 岗位表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_job`;
CREATE TABLE `lstn_job` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `company_id` bigint(20) NOT NULL COMMENT '企业ID',
  `company_name` varchar(100) DEFAULT NULL COMMENT '企业名称',
  `title` varchar(100) NOT NULL COMMENT '岗位名称',
  `category` varchar(50) DEFAULT NULL COMMENT '岗位类别',
  `salary_min` int(11) DEFAULT NULL COMMENT '薪资下限',
  `salary_max` int(11) DEFAULT NULL COMMENT '薪资上限',
  `salary_text` varchar(50) DEFAULT NULL COMMENT '薪资描述',
  `location` varchar(100) DEFAULT NULL COMMENT '工作地点',
  `description` text COMMENT '岗位描述',
  `requirement` text COMMENT '任职要求',
  `welfare` json DEFAULT NULL COMMENT '福利待遇',
  `recruit_count` int(11) DEFAULT 1 COMMENT '招聘人数',
  `creator_id` bigint(20) DEFAULT NULL COMMENT '创建人ID(教师)',
  `status` varchar(20) NOT NULL DEFAULT 'draft' COMMENT '状态: draft/pending/open/closed/filled',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_company` (`company_id`),
  KEY `idx_status` (`status`),
  KEY `idx_category` (`category`),
  KEY `idx_location` (`location`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='岗位表';

-- ----------------------------
-- 8. 学生简历表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_resume`;
CREATE TABLE `lstn_resume` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '简历ID',
  `student_id` bigint(20) NOT NULL COMMENT '学生ID',
  `student_name` varchar(50) NOT NULL COMMENT '学生姓名',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像URL',
  `gender` varchar(10) DEFAULT NULL COMMENT '性别: male/female',
  `birth_year` year(4) DEFAULT NULL COMMENT '出生年份',
  `phone` varchar(20) DEFAULT NULL COMMENT '手机号',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `intention_job` varchar(100) DEFAULT NULL COMMENT '意向岗位',
  `intention_city` varchar(50) DEFAULT NULL COMMENT '意向城市',
  `salary_expect` int(11) DEFAULT NULL COMMENT '期望薪资',
  `education` json DEFAULT NULL COMMENT '教育经历',
  `skill_tags` json DEFAULT NULL COMMENT '技能标签',
  `certificate_tags` json DEFAULT NULL COMMENT '证书标签',
  `internships` json DEFAULT NULL COMMENT '实习经历',
  `projects` json DEFAULT NULL COMMENT '项目经历',
  `summary` text COMMENT '自我评价',
  `status` varchar(20) NOT NULL DEFAULT 'draft' COMMENT '状态: draft/completed/hidden',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_student` (`student_id`),
  KEY `idx_status` (`status`),
  KEY `idx_intention_job` (`intention_job`),
  KEY `idx_intention_city` (`intention_city`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学生简历表';

-- ----------------------------
-- 9. 推荐记录表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_recommendation`;
CREATE TABLE `lstn_recommendation` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '推荐ID',
  `job_id` bigint(20) NOT NULL COMMENT '岗位ID',
  `job_title` varchar(100) DEFAULT NULL COMMENT '岗位名称',
  `company_id` bigint(20) NOT NULL COMMENT '企业ID',
  `company_name` varchar(100) DEFAULT NULL COMMENT '企业名称',
  `teacher_id` bigint(20) NOT NULL COMMENT '教师ID',
  `teacher_name` varchar(50) DEFAULT NULL COMMENT '教师姓名',
  `status` varchar(20) NOT NULL DEFAULT 'sent' COMMENT '状态: sent/partial_viewed/all_viewed/partial_feedback/all_feedback',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_job` (`job_id`),
  KEY `idx_company` (`company_id`),
  KEY `idx_teacher` (`teacher_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='推荐记录表';

-- ----------------------------
-- 10. 推荐学生关联表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_recommendation_student`;
CREATE TABLE `lstn_recommendation_student` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `recommendation_id` bigint(20) NOT NULL COMMENT '推荐ID',
  `student_id` bigint(20) NOT NULL COMMENT '学生ID',
  `student_name` varchar(50) DEFAULT NULL COMMENT '学生姓名',
  `avatar` varchar(255) DEFAULT NULL COMMENT '学生头像',
  `resume_id` bigint(20) DEFAULT NULL COMMENT '简历ID',
  `status` varchar(20) NOT NULL DEFAULT 'pending' COMMENT '状态: pending/viewed/interested/not_interested/hired',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_recommendation` (`recommendation_id`),
  KEY `idx_student` (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='推荐学生关联表';

-- ----------------------------
-- 11. 企业反馈表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_feedback`;
CREATE TABLE `lstn_feedback` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '反馈ID',
  `recommendation_id` bigint(20) NOT NULL COMMENT '推荐ID',
  `student_id` bigint(20) NOT NULL COMMENT '学生ID',
  `job_id` bigint(20) NOT NULL COMMENT '岗位ID',
  `company_id` bigint(20) NOT NULL COMMENT '企业ID',
  `star_level` tinyint(1) NOT NULL COMMENT '星级: 1-5',
  `tags` json DEFAULT NULL COMMENT '评价标签',
  `comment` varchar(500) DEFAULT NULL COMMENT '评价内容',
  `status` varchar(20) NOT NULL DEFAULT 'submitted' COMMENT '状态: submitted/appealed/resolved',
  `appeal_reason` varchar(500) DEFAULT NULL COMMENT '申诉原因',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_recommendation` (`recommendation_id`),
  KEY `idx_student` (`student_id`),
  KEY `idx_job` (`job_id`),
  KEY `idx_company` (`company_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='企业反馈表';

-- ----------------------------
-- 12. 数据字典表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_dict`;
CREATE TABLE `lstn_dict` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典ID',
  `code` varchar(50) NOT NULL COMMENT '字典编码',
  `value` varchar(100) NOT NULL COMMENT '字典值',
  `label` varchar(100) NOT NULL COMMENT '字典标签',
  `sort` int(11) NOT NULL DEFAULT 0 COMMENT '排序',
  `disabled` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否禁用',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='数据字典表';

-- ----------------------------
-- 13. 标签表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_tag`;
CREATE TABLE `lstn_tag` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '标签ID',
  `name` varchar(50) NOT NULL COMMENT '标签名称',
  `group` varchar(50) NOT NULL COMMENT '标签组',
  `color` varchar(20) DEFAULT NULL COMMENT '颜色',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_group` (`group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='标签表';

-- ----------------------------
-- 14. 技能树表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_skill_tree`;
CREATE TABLE `lstn_skill_tree` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '技能树ID',
  `code` varchar(50) NOT NULL COMMENT '树编码',
  `name` varchar(100) NOT NULL COMMENT '树名称',
  `version` varchar(20) NOT NULL DEFAULT '1.0' COMMENT '版本',
  `tree_data` json NOT NULL COMMENT '树结构数据',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_code_version` (`code`, `version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='技能树表';

-- ----------------------------
-- 15. 教师绩效表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_teacher_performance`;
CREATE TABLE `lstn_teacher_performance` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '绩效ID',
  `teacher_id` bigint(20) NOT NULL COMMENT '教师ID',
  `month` varchar(7) NOT NULL COMMENT '月份: 2024-01',
  `visit_count` int(11) NOT NULL DEFAULT 0 COMMENT '走访数量',
  `job_count` int(11) NOT NULL DEFAULT 0 COMMENT '岗位数量',
  `reco_count` int(11) NOT NULL DEFAULT 0 COMMENT '推荐数量',
  `hire_count` int(11) NOT NULL DEFAULT 0 COMMENT '录用数量',
  `feedback_rate` decimal(5,2) NOT NULL DEFAULT 0.00 COMMENT '反馈率',
  `score` decimal(5,2) NOT NULL DEFAULT 0.00 COMMENT '综合得分',
  `rank` int(11) DEFAULT NULL COMMENT '排名',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_teacher_month` (`teacher_id`, `month`),
  KEY `idx_teacher` (`teacher_id`),
  KEY `idx_month` (`month`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='教师绩效表';

-- ----------------------------
-- 16. 表单Schema表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_form_schema`;
CREATE TABLE `lstn_form_schema` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'SchemaID',
  `code` varchar(50) NOT NULL COMMENT '表单编码',
  `version` varchar(20) NOT NULL DEFAULT '1.0' COMMENT '版本',
  `name` varchar(100) NOT NULL COMMENT '表单名称',
  `description` varchar(500) DEFAULT NULL COMMENT '描述',
  `schema_data` json NOT NULL COMMENT 'Schema数据',
  `version_info` varchar(200) DEFAULT NULL COMMENT '版本信息',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态: 0禁用 1正常',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_code_version` (`code`, `version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='表单Schema表';

-- ----------------------------
-- 17. 附件表
-- ----------------------------
DROP TABLE IF EXISTS `lstn_attachment`;
CREATE TABLE `lstn_attachment` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '附件ID',
  `business_type` varchar(30) NOT NULL COMMENT '业务类型: visit_photo/resume_photo/voice',
  `business_id` bigint(20) NOT NULL COMMENT '业务ID',
  `type` varchar(20) NOT NULL COMMENT '类型: photo/voice/file',
  `url` varchar(255) NOT NULL COMMENT '文件URL',
  `name` varchar(100) DEFAULT NULL COMMENT '文件名',
  `size` bigint(20) DEFAULT NULL COMMENT '文件大小(字节)',
  `duration` int(11) DEFAULT NULL COMMENT '时长(秒,语音)',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_business` (`business_type`, `business_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='附件表';

-- ----------------------------
-- 初始数据: 数据字典
-- ----------------------------
INSERT INTO `lstn_dict` (`code`, `value`, `label`, `sort`) VALUES
-- 行业
('industry', 'it', 'IT/互联网', 1),
('industry', 'finance', '金融', 2),
('industry', 'education', '教育', 3),
('industry', 'medical', '医疗健康', 4),
('industry', 'retail', '零售/商贸', 5),
('industry', 'manufacturing', '制造业', 6),
('industry', 'service', '服务业', 7),
('industry', 'other', '其他', 99),

-- 企业规模
('scale', 'small', '小微企业(20人以下)', 1),
('scale', 'medium', '中小企业(20-500人)', 2),
('scale', 'large', '大型企业(500人以上)', 3),

-- 企业状态
('enterprise_status', 'potential', '潜在客户', 1),
('enterprise_status', 'contacted', '已联系', 2),
('enterprise_status', 'visited', '已走访', 3),
('enterprise_status', 'cooperating', '合作中', 4),
('enterprise_status', 'closed', '已关闭', 5),

-- 岗位类别
('job_category', 'tech', '技术类', 1),
('job_category', 'product', '产品类', 2),
('job_category', 'design', '设计类', 3),
('job_category', 'operation', '运营类', 4),
('job_category', 'sales', '销售类', 5),
('job_category', 'hr', '人事/行政', 6),
('job_category', 'finance', '财务/审计', 7),
('job_category', 'other', '其他', 99),

-- 学历
('degree', 'high_school', '高中/中专', 1),
('degree', 'college', '大专', 2),
('degree', 'bachelor', '本科', 3),
('degree', 'master', '硕士', 4),
('degree', 'doctor', '博士', 5),

-- 反馈标签
('feedback_tag', 'excellent', '表现优秀', 1),
('feedback_tag', 'good', '良好', 2),
('feedback_tag', 'average', '一般', 3),
('feedback_tag', 'poor', '较差', 4),
('feedback_tag', 'hardworking', '态度认真', 5),
('feedback_tag', 'skilled', '技能熟练', 6),
('feedback_tag', 'learning', '学习能力强', 7),
('feedback_tag', 'teamwork', '团队协作好', 8),
('feedback_tag', 'communication', '沟通能力好', 9),
('feedback_tag', 'unstable', '不稳定', 10);

-- ----------------------------
-- 初始数据: 标签
-- ----------------------------
INSERT INTO `lstn_tag` (`name`, `group`, `color`) VALUES
-- 技能标签
('Java', 'skill', '#1A73E8'),
('Python', 'skill', '#1A73E8'),
('JavaScript', 'skill', '#1A73E8'),
('Vue', 'skill', '#00BFA5'),
('React', 'skill', '#00BFA5'),
('Node.js', 'skill', '#34C759'),
('SQL', 'skill', '#FF9500'),
('数据分析', 'skill', '#FF3B30'),
('产品经理', 'skill', '#5AC8FA'),
('UI设计', 'skill', '#AF52DE'),

-- 证书标签
('毕业证', 'certificate', '#1A73E8'),
('学位证', 'certificate', '#1A73E8'),
('英语四级', 'certificate', '#00BFA5'),
('英语六级', 'certificate', '#00BFA5'),
('计算机二级', 'certificate', '#34C759'),
('普通话证书', 'certificate', '#FF9500'),
('教师资格证', 'certificate', '#FF3B30'),
('驾照', 'certificate', '#5AC8FA'),

-- 意向岗位标签
('前端开发', 'intention', '#1A73E8'),
('后端开发', 'intention', '#1A73E8'),
('全栈开发', 'intention', '#00BFA5'),
('测试工程师', 'intention', '#34C759'),
('产品助理', 'intention', '#FF9500'),
('运营专员', 'intention', '#FF3B30'),
('新媒体运营', 'intention', '#5AC8FA'),
('电商运营', 'intention', '#AF52DE');

-- ----------------------------
-- 初始数据: 技能树
-- ----------------------------
INSERT INTO `lstn_skill_tree` (`code`, `name`, `version`, `tree_data`) VALUES
('skill_tree', '技能树', '1.0', '[
  {"id": "1", "name": "前端技术", "code": "frontend", "children": [
    {"id": "1-1", "name": "基础", "tags": ["HTML", "CSS", "JavaScript"]},
    {"id": "1-2", "name": "框架", "tags": ["Vue", "React", "Angular"]},
    {"id": "1-3", "name": "工具", "tags": ["Webpack", "Vite", "Git"]}
  ]},
  {"id": "2", "name": "后端技术", "code": "backend", "children": [
    {"id": "2-1", "name": "语言", "tags": ["Java", "Python", "Go", "Node.js"]},
    {"id": "2-2", "name": "数据库", "tags": ["MySQL", "Redis", "MongoDB"]},
    {"id": "2-3", "name": "框架", "tags": ["Spring Boot", "Django", "Express"]}
  ]},
  {"id": "3", "name": "产品设计", "code": "product", "children": [
    {"id": "3-1", "name": "产品", "tags": ["需求分析", "原型设计", "PRD撰写"]},
    {"id": "3-2", "name": "设计", "tags": ["UI设计", "交互设计", "Figma"]},
    {"id": "3-3", "name": "工具", "tags": ["Axure", "Sketch", "Adobe XD"]}
  ]},
  {"id": "4", "name": "运营", "code": "operation", "children": [
    {"id": "4-1", "name": "内容运营", "tags": ["文案撰写", "内容策划"]},
    {"id": "4-2", "name": "用户运营", "tags": ["用户增长", "社群运营"]},
    {"id": "4-3", "name": "数据运营", "tags": ["数据分析", "Excel", "SQL"]}
  ]}
]');
