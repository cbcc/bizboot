-- 创建数据库
CREATE DATABASE IF NOT EXISTS `bizboot-system` DEFAULT CHARACTER SET = utf8mb4;

Use `bizboot-system`;

-- 用户表
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` INT(16) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Id',
  `username` VARCHAR(16) NOT NULL COMMENT '用户名',
  `nickname` VARCHAR(16) NULL COMMENT '昵称',
  `gender` TINYINT UNSIGNED NULL COMMENT '性别 1-男 2-女',
  `dept_id` INT(16) UNSIGNED NOT NULL COMMENT '部门Id',
  `phone` VARCHAR(16) NOT NULL COMMENT '手机',
  `email` VARCHAR(64) NULL COMMENT '邮箱',
  `password` VARCHAR(128) NOT NULL COMMENT '密码',
  `enabled` BOOLEAN NOT NULL DEFAULT FALSE COMMENT '是否启用 0-停用 1-启用',
  `created_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `created_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '创建人账号',
  `last_modified_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  `last_modified_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '最后修改人账号',
  PRIMARY KEY (`id`),
  UNIQUE `username`(`username`)
) ENGINE=INNODB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 角色表
DROP TABLE IF EXISTS `role`;
CREATE TABLE `role` (
  `id` INT(16) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Id',
  `name` VARCHAR(16) NOT NULL COMMENT '名称',
  `code` VARCHAR(16) NOT NULL COMMENT '编码',
  `remark` VARCHAR(64) NULL COMMENT '备注',
  `enabled` BOOLEAN NOT NULL DEFAULT FALSE COMMENT '是否启用 0-停用 1-启用',
  `created_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `created_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '创建人账号',
  `last_modified_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  `last_modified_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '最后修改人账号',
  PRIMARY KEY (`id`),
  UNIQUE `name`(`name`),
  UNIQUE `code`(`code`)
) ENGINE=INNODB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='角色表';

-- 用户角色关联表
DROP TABLE IF EXISTS `user_role`;
CREATE TABLE `user_role` (
  `id` INT(16) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Id',
  `user_id` INT(16) UNSIGNED NOT NULL COMMENT '用户Id',
  `role_id` INT(16) UNSIGNED NOT NULL COMMENT '角色Id',
  `created_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `created_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '创建人账号',
  `last_modified_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  `last_modified_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '最后修改人账号',
  PRIMARY KEY (`id`)
) ENGINE=INNODB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='用户角色关联表';

-- 菜单表
DROP TABLE IF EXISTS `menu`;
CREATE TABLE `menu` (
  `id` INT(16) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Id',
  `type` TINYINT UNSIGNED NOT NULL COMMENT '类型 1-菜单 2-iframe 3-外链 4-按钮',
  `parent_id` INT(16) UNSIGNED NOT NULL DEFAULT 0 COMMENT '上级菜单Id',
  `title` VARCHAR(32) NOT NULL COMMENT '标题',
  `name` VARCHAR(32) NULL COMMENT '路由名称',
  `path` VARCHAR(255) NULL COMMENT '路由路径',
  `component` VARCHAR(255) NULL COMMENT '组件路径',
  `icon` VARCHAR(32) NULL COMMENT '图标',
  `extra_icon` VARCHAR(32) NULL COMMENT '右侧图标',
  `enter_transition` VARCHAR(32) NULL COMMENT '进场动画',
  `leave_transition` VARCHAR(32) NULL COMMENT '离场动画',
  `active_path` VARCHAR(255) NULL COMMENT '菜单激活',
  `redirect` VARCHAR(255) NULL COMMENT '路由重定向',
  `auths` VARCHAR(32) NULL COMMENT '按钮权限标识',
  `frame_src` VARCHAR(255) NULL COMMENT 'iframe 链接地址',
  `frame_loading` BOOLEAN NOT NULL DEFAULT FALSE COMMENT 'iframe 是否加载动画',
  `keep_alive` BOOLEAN NOT NULL DEFAULT FALSE COMMENT '是否缓存页面',
  `hidden_tag` BOOLEAN NOT NULL DEFAULT FALSE COMMENT '是否显示标签页',
  `fixed_tag` BOOLEAN NOT NULL DEFAULT FALSE COMMENT '是否固定标签页',
  `show_link` BOOLEAN NOT NULL DEFAULT FALSE COMMENT '是否显示该菜单',
  `show_parent` BOOLEAN NOT NULL DEFAULT FALSE COMMENT '是否显示父级菜单',
  `sort` INT(4) NOT NULL DEFAULT 1 COMMENT '排序',
  `created_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `created_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '创建人账号',
  `last_modified_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  `last_modified_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '最后修改人账号',
  PRIMARY KEY (`id`)
) ENGINE=INNODB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='菜单表';

-- 角色菜单关联表
DROP TABLE IF EXISTS `role_menu`;
CREATE TABLE `role_menu` (
  `id` INT(16) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Id',
  `role_id` INT(16) UNSIGNED NOT NULL COMMENT '角色Id',
  `menu_id` INT(16) UNSIGNED NOT NULL COMMENT '菜单Id',
  `created_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `created_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '创建人账号',
  `last_modified_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  `last_modified_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '最后修改人账号',
  PRIMARY KEY (`id`)
) ENGINE=INNODB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='角色菜单关联表';

-- 部门表
DROP TABLE IF EXISTS `dept`;
CREATE TABLE `dept` (
  `id` INT(16) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Id',
  `parent_id` INT(16) UNSIGNED NOT NULL DEFAULT 0 COMMENT '上级部门Id',
  `name` VARCHAR(32) NOT NULL COMMENT '名称',
  `type` TINYINT UNSIGNED NOT NULL COMMENT '类型 0-总公司 1-分公司 2-部门',
  `sort` INT(4) NULL COMMENT '排序',
  `enabled` BOOLEAN NOT NULL DEFAULT FALSE COMMENT '是否启用 0-停用 1-启用',
  `remark` VARCHAR(255) NULL COMMENT '备注',
  `created_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `created_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '创建人账号',
  `last_modified_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  `last_modified_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '最后修改人账号',
  PRIMARY KEY (`id`)
) ENGINE=INNODB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='部门表';

-- 通知表
DROP TABLE IF EXISTS `notification`;
create table `notification` (
  `id` INT(16) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Id',
  `title` VARCHAR(64) NOT NULL COMMENT '标题',
  `context` VARCHAR(2048) NULL DEFAULT NULL COMMENT '内容',
  `type` TINYINT UNSIGNED NOT NULL COMMENT '类型 0-公告 1-消息',
  `active` BOOLEAN NOT NULL DEFAULT FALSE COMMENT '是否生效 0-否 1-是',
  `created_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `created_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '创建人账号',
  `last_modified_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  `last_modified_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '最后修改人账号',
  PRIMARY KEY (`id`)
) ENGINE=INNODB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='通知表';

-- 用户通知阅读表
DROP TABLE IF EXISTS `user_notification_read`;
CREATE TABLE `user_notification_read` (
  `id` INT(16) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Id',
  `user_id` INT(16) UNSIGNED NOT NULL COMMENT '用户Id',
  `notification_id` INT(16) UNSIGNED NOT NULL COMMENT '通知Id',
  `created_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `created_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '创建人账号',
  `last_modified_time` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后修改时间',
  `last_modified_by` VARCHAR(32) NOT NULL DEFAULT 'system' COMMENT '最后修改人账号',
  PRIMARY KEY (`id`),
  UNIQUE `user_notification`(`user_id`, `notification_id`)
) ENGINE=INNODB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COMMENT='用户通知阅读表';

-- 初始数据
INSERT INTO `dept` VALUES (1, 0, '丐帮', 0, 0, 1, '', NOW(), 'system', NOW(), 'system');

INSERT INTO `user` VALUES (1, 'admin', 'admin', 0, 1, '13411111111', '', '{noop}admin123', 1, NOW(), 'system', NOW(), 'system');
INSERT INTO `user` VALUES (2, 'common', 'common', 0, 1, '13411111112', '', '{noop}admin123', 1, NOW(), 'system', NOW(), 'system');

INSERT INTO `role` VALUES (1, '超级管理员', 'admin', '超级管理员拥有最高权限', 1, NOW(), 'system', NOW(), 'system');
INSERT INTO `role` VALUES (2, '普通', 'common', '普通角色', 1, NOW(), 'system', NOW(), 'system');

INSERT INTO `menu` VALUES (1, 0, 0, '系统管理', 'System', '/system', '', 'ri:settings-3-line', '', '', '', '', '', '', '', 0, 0, 0, 0, 1, 0, 2, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (2, 0, 1, '用户管理', 'SystemUser', '/system/user', '/system/user/index', 'ri:admin-line', '', '', '', '', '', '', '', 0, 0, 0, 0, 1, 0, 1, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (3, 3, 2, 'system:user:list', '', '', '', '', '', '', '', '', '', 'system:user:list', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (4, 3, 2, 'system:user:get', '', '', '', '', '', '', '', '', '', 'system:user:get', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (5, 3, 2, 'system:user:create', '', '', '', '', '', '', '', '', '', 'system:user:create', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (6, 3, 2, 'system:user:update', '', '', '', '', '', '', '', '', '', 'system:user:update', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (7, 3, 2, 'system:user:delete', '', '', '', '', '', '', '', '', '', 'system:user:delete', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (8, 0, 1, '角色管理', 'SystemRole', '/system/role', '/system/role/index', 'ri:admin-fill', '', '', '', '', '', '', '', 0, 0, 0, 0, 1, 0, 2, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (9, 3, 8, 'system:role:list', '', '', '', '', '', '', '', '', '', 'system:role:list', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (10, 3, 8, 'system:role:get', '', '', '', '', '', '', '', '', '', 'system:role:get', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (11, 3, 8, 'system:role:create', '', '', '', '', '', '', '', '', '', 'system:role:create', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (12, 3, 8, 'system:role:update', '', '', '', '', '', '', '', '', '', 'system:role:update', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (13, 3, 8, 'system:role:update-menu', '', '', '', '', '', '', '', '', '', 'system:role:update-menu', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (14, 3, 8, 'system:role:delete', '', '', '', '', '', '', '', '', '', 'system:role:delete', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (15, 0, 1, '菜单管理', 'SystemMenu', '/system/menu', '/system/menu/index', 'ep:menu', '', '', '', '', '', '', '', 0, 0, 0, 0, 1, 0, 3, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (16, 3, 15, 'system:menu:list', '', '', '', '', '', '', '', '', '', 'system:menu:list', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (17, 3, 15, 'system:menu:get', '', '', '', '', '', '', '', '', '', 'system:menu:get', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (18, 3, 15, 'system:menu:create', '', '', '', '', '', '', '', '', '', 'system:menu:create', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (19, 3, 15, 'system:menu:update', '', '', '', '', '', '', '', '', '', 'system:menu:update', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (20, 3, 15, 'system:menu:delete', '', '', '', '', '', '', '', '', '', 'system:menu:delete', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (21, 0, 1, '部门管理', 'SystemDept', '/system/dept', '/system/dept/index', 'ri:git-branch-line', '', '', '', '', '', '', '', 0, 0, 0, 0, 1, 0, 4, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (22, 3, 21, 'system:dept:list', '', '', '', '', '', '', '', '', '', 'system:dept:list', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (23, 3, 21, 'system:dept:get', '', '', '', '', '', '', '', '', '', 'system:dept:get', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (24, 3, 21, 'system:dept:create', '', '', '', '', '', '', '', '', '', 'system:dept:create', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (25, 3, 21, 'system:dept:update', '', '', '', '', '', '', '', '', '', 'system:dept:update', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (26, 3, 21, 'system:dept:delete', '', '', '', '', '', '', '', '', '', 'system:dept:delete', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (27, 0, 1, '通知公告', 'SystemNotification', '/system/notification/index', '', 'ri:notification-fill', '', '', '', '', '', '', '', 0, 0, 0, 0, 1, 0, 5, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (28, 3, 27, 'system:notification:list', '', '', '', '', '', '', '', '', '', 'system:notification:list', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (29, 3, 27, 'system:notification:get', '', '', '', '', '', '', '', '', '', 'system:notification:get', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (30, 3, 27, 'system:notification:create', '', '', '', '', '', '', '', '', '', 'system:notification:create', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (31, 3, 27, 'system:notification:update', '', '', '', '', '', '', '', '', '', 'system:notification:update', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (32, 3, 27, 'system:notification:delete', '', '', '', '', '', '', '', '', '', 'system:notification:delete', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (33, 0, 0, '权限管理', 'Permission', '/permission', '', 'ep:lollipop', '', '', '', '', '', '', '', 0, 0, 0, 0, 1, 0, 10, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (34, 0, 33, '页面权限', 'PermissionPage', '/permission/page/index', '', '', '', '', '', '', '', '', '', 0, 0, 0, 0, 1, 0, 1, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (35, 0, 33, '按钮权限', 'PermissionButtonRouter', '/permission/button', '', '', '', '', '', '', '', '', '', 0, 0, 0, 0, 1, 0, 2, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (36, 0, 35, '登录接口返回按钮权限', 'PermissionButtonLogin', '/permission/button/login', 'permission/button/perms', '', '', '', '', '', '', '', '', 0, 0, 0, 0, 1, 0, 1, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (37, 0, 35, '路由返回按钮权限', 'PermissionButtonRouter', '/permission/button/router', 'permission/button/index', '', '', '', '', '', '', '', '', 0, 0, 0, 0, 1, 0, 2, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (38, 3, 37, 'permission:btn:add', '', '', '', '', '', '', '', '', '', 'permission:btn:add', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (39, 3, 37, 'permission:btn:edit', '', '', '', '', '', '', '', '', '', 'permission:btn:edit', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');
INSERT INTO `menu` VALUES (40, 3, 37, 'permission:btn:delete', '', '', '', '', '', '', '', '', '', 'permission:btn:delete', '', 0, 0, 0, 0, 1, 0, 99, NOW(), 'system', NOW(), 'system');

INSERT INTO `user_role` VALUES (1, 1, 1, NOW(), 'system', NOW(), 'system');
INSERT INTO `user_role` VALUES (2, 2, 2, NOW(), 'system', NOW(), 'system');

INSERT INTO `role_menu` VALUES (1, 1, 1, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (2, 1, 2, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (3, 1, 3, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (4, 1, 4, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (5, 1, 5, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (6, 1, 6, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (7, 1, 7, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (8, 1, 8, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (9, 1, 9, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (10, 1, 10, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (11, 1, 11, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (12, 1, 12, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (13, 1, 13, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (14, 1, 14, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (15, 1, 15, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (16, 1, 16, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (17, 1, 17, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (18, 1, 18, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (19, 1, 19, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (20, 1, 20, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (21, 1, 21, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (22, 1, 22, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (23, 1, 23, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (24, 1, 24, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (25, 1, 25, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (26, 1, 26, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (27, 1, 27, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (28, 1, 28, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (29, 1, 29, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (30, 1, 30, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (31, 1, 31, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (32, 1, 32, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (33, 1, 33, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (34, 1, 34, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (35, 1, 35, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (36, 1, 36, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (37, 1, 37, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (38, 1, 38, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (39, 1, 39, NOW(), 'system', NOW(), 'system');
INSERT INTO `role_menu` VALUES (40, 1, 40, NOW(), 'system', NOW(), 'system');
