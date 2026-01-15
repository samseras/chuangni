/*
 Navicat Premium Data Transfer

 Source Server         : mysql
 Source Server Type    : MySQL
 Source Server Version : 50703
 Source Host           : 119.27.189.130:3306
 Source Schema         : test_experiment

 Target Server Type    : MySQL
 Target Server Version : 50703
 File Encoding         : 65001

 Date: 27/07/2021 21:51:21
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for t_equipment
-- ----------------------------
DROP TABLE IF EXISTS `t_equipment`;
CREATE TABLE `t_equipment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `classify_all` tinyint(4) DEFAULT NULL COMMENT '最大设备分类（1：主要设备  2仪器仪表 3传感器 4温湿度采集）',
  `equipment_main_classify_id` int(11) DEFAULT NULL COMMENT '主要设备类别',
  `equipment_name` varchar(255) DEFAULT NULL COMMENT '设备名称',
  `equipment_no` varchar(255) DEFAULT NULL COMMENT '资产编号',
  `department` varchar(255) DEFAULT NULL COMMENT '部门',
  `equipment_mode` varchar(255) DEFAULT NULL COMMENT '设备型号',
  `vender` varchar(255) DEFAULT NULL COMMENT '厂家',
  `sensitivity` varchar(100) DEFAULT NULL COMMENT '灵敏度',
  `vender_no` varchar(255) DEFAULT NULL COMMENT '出厂编号',
  `qualified_no` varchar(100) DEFAULT NULL COMMENT '合格证编号',
  `vender_date` datetime DEFAULT NULL COMMENT '生产日期',
  `buy_date` datetime DEFAULT NULL COMMENT '购买日期',
  `equipment_date` datetime DEFAULT NULL COMMENT '有效期',
  `status_name` varchar(100) DEFAULT NULL COMMENT '目前状态',
  `use_place` varchar(100) DEFAULT NULL COMMENT '使用位置',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of t_equipment
-- ----------------------------
BEGIN;
INSERT INTO `t_equipment` VALUES (55, 1, 17, '高温实验', '11111', '无', '1123', '美国', '', '11222', '', '2020-12-28 00:00:00', '2020-12-30 00:00:00', '2020-12-30 00:00:00', '不错', '', '', '2020-12-27 12:35:19', NULL);
INSERT INTO `t_equipment` VALUES (56, 1, 18, '压力美很', '233', '444', '23445', '肉肉肉', '', '2334', '', '2021-01-12 00:00:00', '2021-01-20 00:00:00', '2021-01-29 00:00:00', '', '', '', '2021-01-04 19:48:16', NULL);
INSERT INTO `t_equipment` VALUES (57, 3, NULL, '传感器', '111', '1', '1212', '12', '1212', '1212', '12', '2021-02-22 00:00:00', '2021-02-23 00:00:00', '2021-02-18 00:00:00', '12', '12', '12', '2021-02-03 19:13:39', NULL);
COMMIT;

-- ----------------------------
-- Table structure for t_equipment_main_classify
-- ----------------------------
DROP TABLE IF EXISTS `t_equipment_main_classify`;
CREATE TABLE `t_equipment_main_classify` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_equipment_main_classify
-- ----------------------------
BEGIN;
INSERT INTO `t_equipment_main_classify` VALUES (17, '温度', '2020-12-27 12:34:40', NULL);
INSERT INTO `t_equipment_main_classify` VALUES (18, '压力', '2021-01-04 19:47:53', NULL);
COMMIT;

-- ----------------------------
-- Table structure for t_equipment_test
-- ----------------------------
DROP TABLE IF EXISTS `t_equipment_test`;
CREATE TABLE `t_equipment_test` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `equipment_id` int(11) DEFAULT NULL COMMENT '设备id',
  `test_id` int(11) DEFAULT NULL COMMENT '实验id',
  `word_order_id` int(11) DEFAULT NULL COMMENT '工单id',
  `equipment_name` varchar(255) DEFAULT NULL COMMENT '实验设备名称',
  `equipment_mode` varchar(255) DEFAULT NULL COMMENT '实验设备型号',
  `equipment_no` varchar(255) DEFAULT NULL COMMENT '实验设备编号',
  `equipment_validity_date` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '实验设备有效期',
  `equipment_work_hour` int(20) DEFAULT NULL COMMENT '试验设备工时',
  `work_status` tinyint(2) DEFAULT '1' COMMENT '1时间  2次',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3480 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of t_equipment_test
-- ----------------------------
BEGIN;
INSERT INTO `t_equipment_test` VALUES (3457, 57, 1888, 851, '传感器', '1212', '111', '2021-02-18 00:00:00', 25, 2);
INSERT INTO `t_equipment_test` VALUES (3459, 55, 1890, 851, NULL, NULL, NULL, NULL, 2, 1);
INSERT INTO `t_equipment_test` VALUES (3464, 55, 1888, 851, '高温实验', '1123', '11111', '2020-12-30 00:00:00', 0, 2);
INSERT INTO `t_equipment_test` VALUES (3465, 56, 1895, 851, NULL, NULL, NULL, NULL, 25, 2);
INSERT INTO `t_equipment_test` VALUES (3466, 55, 1895, 851, NULL, NULL, NULL, NULL, 0, 2);
INSERT INTO `t_equipment_test` VALUES (3467, 55, 1898, 853, '高温实验', '1123', '11111', '2020-12-30 00:00:00', 2, 1);
INSERT INTO `t_equipment_test` VALUES (3468, 55, 1896, 852, '高温实验', '1123', '11111', '2020-12-30 00:00:00', 2, 1);
INSERT INTO `t_equipment_test` VALUES (3469, 56, 1897, 852, '压力美很', '23445', '233', '2021-01-29 00:00:00', 1, 1);
INSERT INTO `t_equipment_test` VALUES (3470, 56, 1899, 853, '压力美很', '23445', '233', '2021-01-29 00:00:00', 2, 1);
INSERT INTO `t_equipment_test` VALUES (3471, 57, 1900, 853, '传感器', '1212', '111', '2021-02-18 00:00:00', 1, 1);
INSERT INTO `t_equipment_test` VALUES (3472, 55, 1901, 854, '高温实验', '1123', '11111', '2020-12-30 00:00:00', 0, 1);
INSERT INTO `t_equipment_test` VALUES (3473, 56, 1902, 854, '压力美很', '23445', '233', '2021-01-29 00:00:00', 0, 1);
INSERT INTO `t_equipment_test` VALUES (3474, 55, 1903, 855, '高温实验', '1123', '11111', '2020-12-30 00:00:00', 1, 1);
INSERT INTO `t_equipment_test` VALUES (3475, 55, 1904, 856, '高温实验', '1123', '11111', '2020-12-30 00:00:00', 0, 1);
INSERT INTO `t_equipment_test` VALUES (3476, 56, 1905, 856, '压力美很', '23445', '233', '2021-01-29 00:00:00', 0, 1);
INSERT INTO `t_equipment_test` VALUES (3477, 56, 1906, 856, NULL, NULL, NULL, NULL, 0, 1);
INSERT INTO `t_equipment_test` VALUES (3478, 56, 1907, 857, '压力美很', '23445', '233', '2021-01-29 00:00:00', 2, 1);
INSERT INTO `t_equipment_test` VALUES (3479, 55, 1908, 857, '高温实验', '1123', '11111', '2020-12-30 00:00:00', 4, 1);
COMMIT;

-- ----------------------------
-- Table structure for t_img
-- ----------------------------
DROP TABLE IF EXISTS `t_img`;
CREATE TABLE `t_img` (
  `img_id` int(11) NOT NULL AUTO_INCREMENT,
  `img_url` varchar(255) DEFAULT NULL,
  `img_title` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`img_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of t_img
-- ----------------------------
BEGIN;
INSERT INTO `t_img` VALUES (1, '/public/imgTemplate/1.jpg', '冲击 垂台穿孔 滑台穿孔');
INSERT INTO `t_img` VALUES (2, '/public/imgTemplate/2.jpg', '冲击 垂台穿孔 滑台压板');
INSERT INTO `t_img` VALUES (3, '/public/imgTemplate/3.jpg', '冲击 垂台穿孔');
INSERT INTO `t_img` VALUES (4, '/public/imgTemplate/4.jpg', '冲击 垂台压板 滑台穿孔');
INSERT INTO `t_img` VALUES (5, '/public/imgTemplate/5.jpg', '冲击 垂台压板 滑台压板');
INSERT INTO `t_img` VALUES (6, '/public/imgTemplate/6.jpg', '冲击 垂台压板');
INSERT INTO `t_img` VALUES (7, '/public/imgTemplate/7.jpg', '冲击 滑台穿孔');
INSERT INTO `t_img` VALUES (8, '/public/imgTemplate/8.jpg', '冲击 滑台压板');
INSERT INTO `t_img` VALUES (9, '/public/imgTemplate/9.jpg', '气候试验 盐雾箱');
INSERT INTO `t_img` VALUES (10, '/public/imgTemplate/10.jpg', '气候试验 高低温湿热温循箱');
INSERT INTO `t_img` VALUES (11, '/public/imgTemplate/11.jpg', '气候试验 高温箱');
INSERT INTO `t_img` VALUES (12, '/public/imgTemplate/12.jpg', '气候试验 温冲箱');
INSERT INTO `t_img` VALUES (13, '/public/imgTemplate/13.jpg', '气候试验 温度气压箱');
INSERT INTO `t_img` VALUES (14, '/public/imgTemplate/14.jpg', '震动 垂台压板 滑台压板');
INSERT INTO `t_img` VALUES (15, '/public/imgTemplate/15.jpg', '震动 垂台穿孔 滑台穿孔');
INSERT INTO `t_img` VALUES (16, '/public/imgTemplate/16.jpg', '震动 垂台穿孔 滑台压板');
INSERT INTO `t_img` VALUES (17, '/public/imgTemplate/17.jpg', '震动 垂台穿孔');
INSERT INTO `t_img` VALUES (18, '/public/imgTemplate/18.jpg', '震动 垂台压板 滑台穿孔');
INSERT INTO `t_img` VALUES (19, '/public/imgTemplate/19.jpg', '震动 垂台压板');
INSERT INTO `t_img` VALUES (20, '/public/imgTemplate/20.jpg', '震动 滑台穿孔');
INSERT INTO `t_img` VALUES (21, '/public/imgTemplate/21.jpg', '震动 滑台压板');
INSERT INTO `t_img` VALUES (22, '/public/imgTemplate/22.jpg', '综合实验');
COMMIT;

-- ----------------------------
-- Table structure for t_log
-- ----------------------------
DROP TABLE IF EXISTS `t_log`;
CREATE TABLE `t_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL COMMENT '用户id',
  `word_order_no` varchar(50) DEFAULT NULL,
  `entrust_company` varchar(100) DEFAULT NULL,
  `test_content` varchar(255) DEFAULT NULL,
  `content` varchar(100) DEFAULT NULL COMMENT '干了啥',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `remark` varchar(300) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=18571 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of t_log
-- ----------------------------
BEGIN;
INSERT INTO `t_log` VALUES (18279, 1, '1234567', '美国', '', '创建工单', '2020-12-27 12:31:52', '');
INSERT INTO `t_log` VALUES (18280, 1, '1234567', '美国', '', '导出委托单', '2020-12-27 12:32:03', '');
INSERT INTO `t_log` VALUES (18281, 1, '1234567', '美国', '高温实验', '开始试验', '2020-12-27 12:36:09', '好的');
INSERT INTO `t_log` VALUES (18282, 1, '1234567', '美国', '高温实验', '结束试验', '2020-12-27 12:36:31', '方法');
INSERT INTO `t_log` VALUES (18283, 1, '1234567', '美国', '', '设置环境', '2020-12-27 12:36:38', '');
INSERT INTO `t_log` VALUES (18284, 1, '1234567', '美国', '', '上传试验附件', '2020-12-27 12:36:58', '');
INSERT INTO `t_log` VALUES (18285, 1, '1234567', '美国', '', '上传试验附件', '2020-12-27 12:37:01', '');
INSERT INTO `t_log` VALUES (18286, 1, '1234567', '美国', '', '导出报告', '2020-12-27 12:37:12', '');
INSERT INTO `t_log` VALUES (18287, 1, '1234567', '美国', '', '上传工单报告', '2020-12-27 12:37:23', '');
INSERT INTO `t_log` VALUES (18288, 1, '1234567', '美国', '', '报告审核驳回', '2020-12-27 12:37:33', '补ing');
INSERT INTO `t_log` VALUES (18289, 1, '1234567', '美国', '', '上传工单报告', '2020-12-27 12:37:46', '');
INSERT INTO `t_log` VALUES (18290, 1, '1234567', '美国', '', '报告审核通过', '2020-12-27 12:37:49', '');
INSERT INTO `t_log` VALUES (18291, 1, '1234567', '美国', '', '提交工单审核', '2020-12-27 12:37:57', '');
INSERT INTO `t_log` VALUES (18292, 1, '1234567', '美国', '', '工单审核通过', '2020-12-27 12:38:07', '');
INSERT INTO `t_log` VALUES (18293, 1, '1234567', '美国', '', '提交工单', '2020-12-27 12:38:12', '');
INSERT INTO `t_log` VALUES (18294, 1, '1234567', '美国', '', '上传工单报告', '2021-01-01 12:41:04', '');
INSERT INTO `t_log` VALUES (18295, 1, '1234567', '美国', '', '上传工单报告', '2021-01-01 12:41:08', '');
INSERT INTO `t_log` VALUES (18296, 1, '1234567', '美国', '', '上传工单报告', '2021-01-01 12:44:22', '');
INSERT INTO `t_log` VALUES (18297, 1, '1234567', '美国', '', '上传工单报告', '2021-01-01 12:44:31', '');
INSERT INTO `t_log` VALUES (18298, 1, '1234567', '美国', '', '导出工时确认表', '2021-01-01 12:52:58', '');
INSERT INTO `t_log` VALUES (18299, 1, '1234567', '美国', '高温2', '开始试验', '2021-01-04 19:28:15', '222');
INSERT INTO `t_log` VALUES (18300, 1, '1234567', '美国', '高温实验', '更改预计开始时间', '2021-01-04 19:36:40', '');
INSERT INTO `t_log` VALUES (18301, 1, '1234567', '美国', '高温实验', '更改预计结束时间', '2021-01-04 19:36:52', '');
INSERT INTO `t_log` VALUES (18302, 1, '1234567', '美国', '', '编辑工单', '2021-01-04 20:47:38', '');
INSERT INTO `t_log` VALUES (18303, 1, '1234567', '美国', '', '编辑工单', '2021-01-04 20:50:44', '');
INSERT INTO `t_log` VALUES (18304, 1, '1234567', '美国', '', '编辑工单', '2021-01-04 21:07:36', '');
INSERT INTO `t_log` VALUES (18305, 1, '1234567', '美国', '方法', '删除试验', '2021-01-05 14:12:39', '');
INSERT INTO `t_log` VALUES (18306, 1, '1234567', '美国', '高温4', '删除试验', '2021-01-05 14:12:42', '');
INSERT INTO `t_log` VALUES (18307, 1, '1234567', '美国', '高温3', '删除试验', '2021-01-05 14:12:45', '');
INSERT INTO `t_log` VALUES (18308, 1, '1234567', '美国', '呃呃呃', '删除试验', '2021-01-05 14:12:48', '');
INSERT INTO `t_log` VALUES (18309, 1, '1234567', '美国', '呜呜呜呜', '删除试验', '2021-01-05 14:12:51', '');
INSERT INTO `t_log` VALUES (18310, 1, '1234567', '美国', '高温2', '结束试验', '2021-01-05 14:13:03', 'ee');
INSERT INTO `t_log` VALUES (18311, 1, '1234567', '美国', '', '报告审核通过', '2021-01-05 14:13:16', '');
INSERT INTO `t_log` VALUES (18312, 1, '1234567', '美国', '', '提交工单审核', '2021-01-05 14:13:18', '');
INSERT INTO `t_log` VALUES (18313, 1, '1234567', '美国', '', '工单审核通过', '2021-01-05 14:13:23', '');
INSERT INTO `t_log` VALUES (18314, 1, '1234567', '美国', '', '导出工时确认表', '2021-01-05 14:13:39', '');
INSERT INTO `t_log` VALUES (18315, 1, '1234567', '美国', '', '导出工时确认表', '2021-01-05 14:19:36', '');
INSERT INTO `t_log` VALUES (18316, 1, '1234567', '美国', '', '导出工时确认表', '2021-01-05 14:22:51', '');
INSERT INTO `t_log` VALUES (18317, 1, '1234567', '美国', '', '导出工时确认表', '2021-01-05 14:23:22', '');
INSERT INTO `t_log` VALUES (18318, 1, '1234567', '美国', '', '导出工时确认表', '2021-01-05 14:54:45', '');
INSERT INTO `t_log` VALUES (18319, 1, '1234567', '美国', '', '导出工时确认表', '2021-01-05 14:57:50', '');
INSERT INTO `t_log` VALUES (18320, 1, '1234567', '美国', '', '导出工时确认表', '2021-01-05 14:59:27', '');
INSERT INTO `t_log` VALUES (18321, 1, '1234567', '美国', '', '导出工时确认表', '2021-01-05 15:01:36', '');
INSERT INTO `t_log` VALUES (18322, 1, '1234567', '美国', '', '导出工时确认表', '2021-01-05 15:04:27', '');
INSERT INTO `t_log` VALUES (18323, 1, '1234567', '美国', '', '导出工时确认表', '2021-01-06 20:51:16', '');
INSERT INTO `t_log` VALUES (18324, 1, '1234567', '美国', '', '导出工时确认表', '2021-01-06 20:57:13', '');
INSERT INTO `t_log` VALUES (18325, 1, '1234567', '美国', '', '设置环境', '2021-01-11 11:29:06', '');
INSERT INTO `t_log` VALUES (18326, 1, '1234567', '美国', '', '设置环境', '2021-01-11 11:29:34', '');
INSERT INTO `t_log` VALUES (18327, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 13:29:57', '');
INSERT INTO `t_log` VALUES (18328, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:26:26', '');
INSERT INTO `t_log` VALUES (18329, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:26:33', '');
INSERT INTO `t_log` VALUES (18330, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:27:18', '');
INSERT INTO `t_log` VALUES (18331, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:27:21', '');
INSERT INTO `t_log` VALUES (18332, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:28:46', '');
INSERT INTO `t_log` VALUES (18333, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:28:55', '');
INSERT INTO `t_log` VALUES (18334, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:28:57', '');
INSERT INTO `t_log` VALUES (18335, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:29:03', '');
INSERT INTO `t_log` VALUES (18336, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:30:29', '');
INSERT INTO `t_log` VALUES (18337, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:30:31', '');
INSERT INTO `t_log` VALUES (18338, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:30:43', '');
INSERT INTO `t_log` VALUES (18339, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:30:45', '');
INSERT INTO `t_log` VALUES (18340, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:32:51', '');
INSERT INTO `t_log` VALUES (18341, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:33:06', '');
INSERT INTO `t_log` VALUES (18342, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:33:55', '');
INSERT INTO `t_log` VALUES (18343, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:34:04', '');
INSERT INTO `t_log` VALUES (18344, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:34:09', '');
INSERT INTO `t_log` VALUES (18345, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:35:04', '');
INSERT INTO `t_log` VALUES (18346, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:35:09', '');
INSERT INTO `t_log` VALUES (18347, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:35:17', '');
INSERT INTO `t_log` VALUES (18348, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:35:19', '');
INSERT INTO `t_log` VALUES (18349, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:35:20', '');
INSERT INTO `t_log` VALUES (18350, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:35:21', '');
INSERT INTO `t_log` VALUES (18351, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:35:22', '');
INSERT INTO `t_log` VALUES (18352, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:35:24', '');
INSERT INTO `t_log` VALUES (18353, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:39:32', '');
INSERT INTO `t_log` VALUES (18354, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:39:41', '');
INSERT INTO `t_log` VALUES (18355, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:40:07', '');
INSERT INTO `t_log` VALUES (18356, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:40:18', '');
INSERT INTO `t_log` VALUES (18357, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:42:32', '');
INSERT INTO `t_log` VALUES (18358, 18, '1234567', '美国', '', '上传工单报告', '2021-01-11 14:42:36', '');
INSERT INTO `t_log` VALUES (18359, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:43:58', '');
INSERT INTO `t_log` VALUES (18360, 18, '1234567', '美国', '', '上传试验附件', '2021-01-11 14:44:09', '');
INSERT INTO `t_log` VALUES (18361, 1, '1234567', '美国', '', '上传试验附件', '2021-01-11 15:01:48', '');
INSERT INTO `t_log` VALUES (18362, 1, '1234567', '美国', '', '上传工单报告', '2021-01-11 15:01:51', '');
INSERT INTO `t_log` VALUES (18363, 1, '1234567', '美国', '', '上传试验附件', '2021-01-11 15:02:05', '');
INSERT INTO `t_log` VALUES (18364, 1, '1234567', '美国', '', '上传工单报告', '2021-01-11 15:02:09', '');
INSERT INTO `t_log` VALUES (18365, 1, '1234567', '美国', '', '上传工单报告', '2021-01-11 15:05:52', '');
INSERT INTO `t_log` VALUES (18366, 1, '1234567', '美国', '', '上传工单报告', '2021-01-11 15:05:56', '');
INSERT INTO `t_log` VALUES (18367, 19, '1234567', '美国', '', '上传试验附件', '2021-01-11 15:06:29', '');
INSERT INTO `t_log` VALUES (18368, 1, '1234567', '美国', '', '上传试验附件', '2021-01-19 17:06:40', '');
INSERT INTO `t_log` VALUES (18369, 1, '1234567', '美国', '', '上传试验附件', '2021-01-19 17:06:42', '');
INSERT INTO `t_log` VALUES (18370, 1, '1234567', '美国', '', '上传工单报告', '2021-01-19 17:06:46', '');
INSERT INTO `t_log` VALUES (18371, 1, '1234567', '美国', '', '编辑工单', '2021-01-20 09:21:41', '');
INSERT INTO `t_log` VALUES (18372, 1, '1234567', '美国', '', '导出委托单', '2021-01-20 09:21:52', '');
INSERT INTO `t_log` VALUES (18373, 1, '1234567', '美国', '', '导出委托单', '2021-01-20 11:17:40', '');
INSERT INTO `t_log` VALUES (18374, 1, '1234567', '美国', '', '导出委托单', '2021-01-21 11:22:27', '');
INSERT INTO `t_log` VALUES (18375, 1, '1234567', '美国', '', '导出工时确认表', '2021-01-21 11:25:05', '');
INSERT INTO `t_log` VALUES (18376, 1, '1234567', '美国', '', '导出报告', '2021-01-21 11:47:08', '');
INSERT INTO `t_log` VALUES (18377, 1, '1234567', '美国', '', '导出报告', '2021-01-21 11:47:13', '');
INSERT INTO `t_log` VALUES (18378, 1, '1234567', '美国', '', '报告审核通过', '2021-01-21 11:48:34', '');
INSERT INTO `t_log` VALUES (18379, 1, '1234567', '美国', '高温实验', '更改预计开始时间', '2021-01-22 09:46:02', '');
INSERT INTO `t_log` VALUES (18380, 1, '1234567', '美国', '高温实验', '更改预计结束时间', '2021-01-22 09:46:13', '');
INSERT INTO `t_log` VALUES (18381, 1, '1234567', '美国', '', '上传工单报告', '2021-01-29 12:40:38', '');
INSERT INTO `t_log` VALUES (18382, 1, '1234567', '美国', '', '上传工单报告', '2021-01-29 12:40:43', '');
INSERT INTO `t_log` VALUES (18383, 1, '1234567', '美国', '', '上传工单报告', '2021-01-29 12:45:16', '');
INSERT INTO `t_log` VALUES (18384, 1, '1234567', '美国', '', '上传工单报告', '2021-01-29 12:45:17', '');
INSERT INTO `t_log` VALUES (18385, 1, '1234567', '美国', '', '上传工单报告', '2021-01-29 12:45:19', '');
INSERT INTO `t_log` VALUES (18386, 1, '1234567', '美国', '', '工单审核驳回', '2021-01-29 12:51:56', 'w');
INSERT INTO `t_log` VALUES (18387, 1, '1234567', '美国', '', '上传试验附件', '2021-01-29 12:53:16', '');
INSERT INTO `t_log` VALUES (18388, 1, '1234567', '美国', '', '提交工单审核', '2021-01-29 12:53:25', '');
INSERT INTO `t_log` VALUES (18389, 1, '1234567', '美国', '', '工单审核通过', '2021-01-29 12:53:31', '');
INSERT INTO `t_log` VALUES (18390, 1, '1234567', '美国', '', '报告审核驳回', '2021-01-29 12:54:13', '1');
INSERT INTO `t_log` VALUES (18391, 1, '1234567', '美国', '', '工单审核通过', '2021-01-29 12:54:20', '');
INSERT INTO `t_log` VALUES (18392, 1, '1234567', '美国', '', '上传工单报告', '2021-01-29 12:54:27', '');
INSERT INTO `t_log` VALUES (18393, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '', '编辑工单', '2021-01-29 20:41:59', '');
INSERT INTO `t_log` VALUES (18394, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '特殊t', '开始试验', '2021-02-01 17:58:51', 'test');
INSERT INTO `t_log` VALUES (18395, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '特殊t', '结束试验', '2021-03-02 21:35:59', 'ww');
INSERT INTO `t_log` VALUES (18396, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '', '设置环境', '2021-03-02 21:36:53', '');
INSERT INTO `t_log` VALUES (18397, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '', '上传试验附件', '2021-03-02 21:37:04', '');
INSERT INTO `t_log` VALUES (18398, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '', '提交工单审核', '2021-03-02 21:37:12', '');
INSERT INTO `t_log` VALUES (18399, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '', '工单审核通过', '2021-03-02 21:37:16', '');
INSERT INTO `t_log` VALUES (18400, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '', '报告审核通过', '2021-03-02 21:37:23', '');
INSERT INTO `t_log` VALUES (18401, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '', '导出工时确认表', '2021-03-02 21:37:39', '');
INSERT INTO `t_log` VALUES (18402, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '', '导出工时确认表', '2021-03-09 17:47:16', '');
INSERT INTO `t_log` VALUES (18403, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '', '导出工时确认表', '2021-03-09 17:48:24', '');
INSERT INTO `t_log` VALUES (18404, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '', '导出工时确认表', '2021-03-09 17:50:36', '');
INSERT INTO `t_log` VALUES (18405, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '', '导出工时确认表', '2021-03-09 17:54:31', '');
INSERT INTO `t_log` VALUES (18406, 1, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '', '导出工时确认表', '2021-03-09 17:56:31', '');
INSERT INTO `t_log` VALUES (18407, 27, '打分测试', '远古', '', '创建工单', '2021-03-30 22:36:12', '');
INSERT INTO `t_log` VALUES (18408, 28, '1924242444', '西安创尼实验', '', '创建工单', '2021-03-30 22:36:37', '');
INSERT INTO `t_log` VALUES (18409, 28, '1924242444', '西安创尼实验', '高温试验', '更改预计开始时间', '2021-03-30 22:38:47', '');
INSERT INTO `t_log` VALUES (18410, 28, '1924242444', '西安创尼实验', '高温试验', '开始试验', '2021-03-30 22:40:05', '高温试验备注');
INSERT INTO `t_log` VALUES (18411, 27, '打分测试', '远古', 'ok', '更改预计开始时间', '2021-03-30 22:40:24', '');
INSERT INTO `t_log` VALUES (18412, 28, '1924242444', '西安创尼实验', '高温试验', '结束试验', '2021-03-30 22:40:40', '结束高温试验');
INSERT INTO `t_log` VALUES (18413, 27, '打分测试', '远古', 'ok', '更改预计结束时间', '2021-03-30 22:41:06', '');
INSERT INTO `t_log` VALUES (18414, 27, '打分测试', '远古', 'ok', '开始试验', '2021-03-30 22:43:19', '1');
INSERT INTO `t_log` VALUES (18415, 27, '打分测试', '远古', 'ok2', '开始试验', '2021-03-30 22:44:10', '1');
INSERT INTO `t_log` VALUES (18416, 28, '1924242444', '西安创尼实验', '低温试验', '开始试验', '2021-03-30 22:44:14', '低温实验备注');
INSERT INTO `t_log` VALUES (18417, 27, '打分测试', '远古', '', '设置环境', '2021-03-30 22:44:25', '');
INSERT INTO `t_log` VALUES (18418, 27, '打分测试', '远古', '', '上传试验附件', '2021-03-30 22:44:59', '');
INSERT INTO `t_log` VALUES (18419, 27, '打分测试', '远古', '', '上传试验附件', '2021-03-30 22:45:31', '');
INSERT INTO `t_log` VALUES (18420, 27, '打分测试', '远古', '', '上传试验附件', '2021-03-30 22:45:48', '');
INSERT INTO `t_log` VALUES (18421, 27, '打分测试', '远古', '', '上传试验附件', '2021-03-30 22:45:52', '');
INSERT INTO `t_log` VALUES (18422, 27, '打分测试', '远古', '', '提交工单审核', '2021-03-30 22:45:57', '');
INSERT INTO `t_log` VALUES (18423, 28, '1924242444', '西安创尼实验', '低温试验', '结束试验', '2021-03-30 22:46:00', '低温试验结束备注');
INSERT INTO `t_log` VALUES (18424, 27, '打分测试', '远古', '', '工单审核通过', '2021-03-30 22:46:00', '');
INSERT INTO `t_log` VALUES (18425, 27, '打分测试', '远古', '', '上传工单报告', '2021-03-30 22:46:11', '');
INSERT INTO `t_log` VALUES (18426, 27, '打分测试', '远古', '', '报告审核通过', '2021-03-30 22:46:14', '');
INSERT INTO `t_log` VALUES (18427, 27, '打分测试', '远古', '', '提交工单', '2021-03-30 22:46:16', '');
INSERT INTO `t_log` VALUES (18428, 28, '1924242444', '西安创尼实验', '振动试验', '开始试验', '2021-03-30 22:47:18', '震荡实验开启');
INSERT INTO `t_log` VALUES (18429, 28, '1924242444', '西安创尼实验', '振动试验', '结束试验', '2021-03-30 22:48:00', '结束振动试验');
INSERT INTO `t_log` VALUES (18430, 28, '1924242444', '西安创尼实验', '', '上传试验附件', '2021-03-30 22:50:50', '');
INSERT INTO `t_log` VALUES (18431, 28, '1924242444', '西安创尼实验', '', '上传试验附件', '2021-03-30 22:50:52', '');
INSERT INTO `t_log` VALUES (18432, 28, '1924242444', '西安创尼实验', '', '提交工单审核', '2021-03-30 22:50:56', '');
INSERT INTO `t_log` VALUES (18433, 28, '1924242444', '西安创尼实验', '', '工单审核通过', '2021-03-30 22:51:02', '');
INSERT INTO `t_log` VALUES (18434, 28, '1924242444', '西安创尼实验', '', '导出报告', '2021-03-30 22:51:59', '');
INSERT INTO `t_log` VALUES (18435, 28, '1924242444', '西安创尼实验', '', '设置环境', '2021-03-30 22:52:25', '');
INSERT INTO `t_log` VALUES (18436, 27, '打分测试', '远古', '', '设置环境', '2021-03-30 22:53:36', '');
INSERT INTO `t_log` VALUES (18437, 28, '1924242444', '西安创尼实验', '', '上传工单报告', '2021-03-30 22:53:46', '');
INSERT INTO `t_log` VALUES (18438, 28, '1924242444', '西安创尼实验', '', '报告审核通过', '2021-03-30 22:53:55', '');
INSERT INTO `t_log` VALUES (18439, 28, '1924242444', '西安创尼实验', '', '提交工单', '2021-03-30 22:53:57', '');
INSERT INTO `t_log` VALUES (18440, 27, '打分测试', '远古', 'ok', '更改预计开始时间', '2021-03-30 22:59:43', '');
INSERT INTO `t_log` VALUES (18441, 27, '打分测试', '远古', '', '上传试验附件', '2021-03-30 23:00:07', '');
INSERT INTO `t_log` VALUES (18442, 27, '打分测试', '远古', '', '上传试验附件', '2021-03-30 23:00:22', '');
INSERT INTO `t_log` VALUES (18443, 27, '打分测试', '远古', '', '上传试验附件', '2021-03-30 23:00:24', '');
INSERT INTO `t_log` VALUES (18444, 27, '打分测试', '远古', 'ok2', '更改预计开始时间', '2021-03-30 23:01:00', '');
INSERT INTO `t_log` VALUES (18445, 27, '打分测试', '远古', '', '提交工单', '2021-03-30 23:01:51', '');
INSERT INTO `t_log` VALUES (18446, 27, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '高温实验', '更改预计开始时间', '2021-03-30 23:02:33', '');
INSERT INTO `t_log` VALUES (18447, 27, '1234567', '美国美国美国美国美国美国美国美国美国美国美国', '', '设置环境', '2021-03-30 23:03:13', '');
INSERT INTO `t_log` VALUES (18448, 27, '打分测试', '远古', 'ok', '结束试验', '2021-03-30 23:05:47', '1');
INSERT INTO `t_log` VALUES (18449, 27, '打分测试', '远古', 'ok2', '结束试验', '2021-03-30 23:06:02', '12');
INSERT INTO `t_log` VALUES (18450, 27, '公共任务', '123', '', '创建工单', '2021-04-01 22:04:29', '');
INSERT INTO `t_log` VALUES (18451, 27, '公共任务', '123', '123', '开始试验', '2021-04-01 22:07:38', '12');
INSERT INTO `t_log` VALUES (18452, 28, '公共任务', '123', '123', '更改预计开始时间', '2021-04-01 22:09:44', '');
INSERT INTO `t_log` VALUES (18453, 27, '公共任务', '123', '123', '更改预计开始时间', '2021-04-01 22:10:05', '');
INSERT INTO `t_log` VALUES (18454, 28, '公共任务', '123', '123', '更改预计结束时间', '2021-04-01 22:10:23', '');
INSERT INTO `t_log` VALUES (18455, 27, '公共任务', '123', '123', '更改预计结束时间', '2021-04-01 22:10:40', '');
INSERT INTO `t_log` VALUES (18456, 28, '公共任务', '123', '123', '结束试验', '2021-04-01 22:11:13', 'liumebgxudianji');
INSERT INTO `t_log` VALUES (18457, 27, '公共任务', '123', '321', '开始试验', '2021-04-01 22:16:00', '1');
INSERT INTO `t_log` VALUES (18458, 28, '公共任务', '123', '321', '更改预计开始时间', '2021-04-01 22:17:35', '');
INSERT INTO `t_log` VALUES (18459, 27, '公共任务', '123', '321', '更改预计开始时间', '2021-04-01 22:18:08', '');
INSERT INTO `t_log` VALUES (18460, 27, '公共任务', '123', '321', '更改预计开始时间', '2021-04-01 22:18:19', '');
INSERT INTO `t_log` VALUES (18461, 28, '公共任务', '123', '321', '更改预计结束时间', '2021-04-01 22:18:45', '');
INSERT INTO `t_log` VALUES (18462, 27, '公共任务', '123', '321', '更改预计结束时间', '2021-04-01 22:18:56', '');
INSERT INTO `t_log` VALUES (18463, 28, '公共任务', '123', '321', '结束试验', '2021-04-01 22:20:23', 'liumengxuend');
INSERT INTO `t_log` VALUES (18464, 28, '公共任务', '123', '', '设置环境', '2021-04-01 22:22:22', '');
INSERT INTO `t_log` VALUES (18465, 27, '公共任务', '123', '', '设置环境', '2021-04-01 22:22:38', '');
INSERT INTO `t_log` VALUES (18466, 27, '公共任务', '123', '', '上传试验附件', '2021-04-01 22:23:02', '');
INSERT INTO `t_log` VALUES (18467, 27, '公共任务', '123', '', '上传试验附件', '2021-04-01 22:23:07', '');
INSERT INTO `t_log` VALUES (18468, 27, '公共任务', '123', '', '上传试验附件', '2021-04-01 22:23:16', '');
INSERT INTO `t_log` VALUES (18469, 28, '公共任务', '123', '', '导出报告', '2021-04-01 22:25:01', '');
INSERT INTO `t_log` VALUES (18470, 27, '公共任务', '123', '', '提交工单审核', '2021-04-01 22:25:12', '');
INSERT INTO `t_log` VALUES (18471, 28, '公共任务', '123', '', '工单审核通过', '2021-04-01 22:25:28', '');
INSERT INTO `t_log` VALUES (18472, 28, '公共任务', '123', '', '上传工单报告', '2021-04-01 22:26:03', '');
INSERT INTO `t_log` VALUES (18473, 27, '公共任务', '123', '', '报告审核通过', '2021-04-01 22:26:28', '');
INSERT INTO `t_log` VALUES (18474, 27, '公共任务', '123', '', '上传工单报告', '2021-04-01 22:26:54', '');
INSERT INTO `t_log` VALUES (18475, 28, '公共任务', '123', '', '报告审核通过', '2021-04-01 22:27:14', '');
INSERT INTO `t_log` VALUES (18476, 27, '公共任务', '123', '', '上传工单报告', '2021-04-01 22:34:02', '');
INSERT INTO `t_log` VALUES (18477, 28, '公共任务', '123', '', '报告审核通过', '2021-04-01 22:34:58', '');
INSERT INTO `t_log` VALUES (18478, 27, '公共任务', '123', '', '提交工单', '2021-04-01 22:35:28', '');
INSERT INTO `t_log` VALUES (18479, 28, '公共任务', '123', '', '上传工单报告', '2021-04-01 22:36:25', '');
INSERT INTO `t_log` VALUES (18480, 28, '公共任务', '123', '', '上传工单报告', '2021-04-01 22:37:03', '');
INSERT INTO `t_log` VALUES (18481, 27, '公共任务', '123', '', '报告审核通过', '2021-04-01 22:37:24', '');
INSERT INTO `t_log` VALUES (18482, 28, '公共任务', '123', '', '上传工单报告', '2021-04-01 22:37:55', '');
INSERT INTO `t_log` VALUES (18483, 28, '公共任务', '123', '', '报告审核通过', '2021-04-01 22:38:08', '');
INSERT INTO `t_log` VALUES (18484, 27, '公共任务', '123', '', '上传试验附件', '2021-04-01 22:39:27', '');
INSERT INTO `t_log` VALUES (18485, 27, '公共任务', '123', '', '上传试验附件', '2021-04-01 22:39:48', '');
INSERT INTO `t_log` VALUES (18486, 28, '公共任务', '123', '', '上传试验附件', '2021-04-01 22:40:17', '');
INSERT INTO `t_log` VALUES (18487, 28, '公共任务', '123', '', '上传工单报告', '2021-04-01 22:41:09', '');
INSERT INTO `t_log` VALUES (18488, 27, '公共任务', '123', '', '报告审核通过', '2021-04-01 22:41:29', '');
INSERT INTO `t_log` VALUES (18489, 28, '公共任务', '123', '', '上传工单报告', '2021-04-01 22:41:47', '');
INSERT INTO `t_log` VALUES (18490, 28, '公共任务', '123', '', '上传试验附件', '2021-04-01 22:42:42', '');
INSERT INTO `t_log` VALUES (18491, 28, '公共任务', '123', '', '报告审核通过', '2021-04-01 22:43:13', '');
INSERT INTO `t_log` VALUES (18492, 28, '公共任务', '123', '', '上传工单报告', '2021-04-01 22:43:33', '');
INSERT INTO `t_log` VALUES (18493, 27, '公共任务', '123', '', '设置环境', '2021-04-01 22:45:23', '');
INSERT INTO `t_log` VALUES (18494, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 10:57:01', '');
INSERT INTO `t_log` VALUES (18495, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 10:57:24', '');
INSERT INTO `t_log` VALUES (18496, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 10:57:38', '');
INSERT INTO `t_log` VALUES (18497, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 10:57:47', '');
INSERT INTO `t_log` VALUES (18498, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 10:57:49', '');
INSERT INTO `t_log` VALUES (18499, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 10:58:01', '');
INSERT INTO `t_log` VALUES (18500, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 10:58:13', '');
INSERT INTO `t_log` VALUES (18501, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 10:58:36', '');
INSERT INTO `t_log` VALUES (18502, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 10:59:00', '');
INSERT INTO `t_log` VALUES (18503, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 11:00:25', '');
INSERT INTO `t_log` VALUES (18504, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 11:00:31', '');
INSERT INTO `t_log` VALUES (18505, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 11:00:54', '');
INSERT INTO `t_log` VALUES (18506, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 11:02:01', '');
INSERT INTO `t_log` VALUES (18507, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 11:09:03', '');
INSERT INTO `t_log` VALUES (18508, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 11:22:00', '');
INSERT INTO `t_log` VALUES (18509, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 11:22:35', '');
INSERT INTO `t_log` VALUES (18510, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 11:22:46', '');
INSERT INTO `t_log` VALUES (18511, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 11:23:19', '');
INSERT INTO `t_log` VALUES (18512, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 11:23:51', '');
INSERT INTO `t_log` VALUES (18513, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 11:33:11', '');
INSERT INTO `t_log` VALUES (18514, 27, '公共任务', '123', '', '上传试验附件', '2021-04-09 11:33:26', '');
INSERT INTO `t_log` VALUES (18515, 27, '公共任务', '123', '', '上传工单报告', '2021-04-09 11:33:35', '');
INSERT INTO `t_log` VALUES (18516, 27, '公共任务', '123', '', '上传工单报告', '2021-04-09 11:33:42', '');
INSERT INTO `t_log` VALUES (18517, 27, 'test', '1', '', '创建工单', '2021-04-14 17:48:13', '');
INSERT INTO `t_log` VALUES (18518, 27, 'test', '1', '1', '更改预计开始时间', '2021-04-14 17:49:19', '');
INSERT INTO `t_log` VALUES (18519, 27, 'test', '1', '1', '开始试验', '2021-04-14 17:49:32', '222');
INSERT INTO `t_log` VALUES (18520, 28, 'test', '1', '1', '更改预计结束时间', '2021-04-14 17:49:59', '');
INSERT INTO `t_log` VALUES (18521, 28, 'test', '1', '', '设置环境', '2021-04-14 17:50:11', '');
INSERT INTO `t_log` VALUES (18522, 28, 'test', '1', '', '上传试验附件', '2021-04-14 17:50:35', '');
INSERT INTO `t_log` VALUES (18523, 28, 'test', '1', '', '上传试验附件', '2021-04-14 17:50:41', '');
INSERT INTO `t_log` VALUES (18524, 27, 'test', '1', '', '上传试验附件', '2021-04-14 17:51:08', '');
INSERT INTO `t_log` VALUES (18525, 27, 'test', '1', '', '上传试验附件', '2021-04-14 17:51:27', '');
INSERT INTO `t_log` VALUES (18526, 27, 'test', '1', '', '上传试验附件', '2021-04-14 17:51:46', '');
INSERT INTO `t_log` VALUES (18527, 27, 'test', '1', '', '提交工单审核', '2021-04-14 17:51:52', '');
INSERT INTO `t_log` VALUES (18528, 27, 'test', '1', '', '工单审核通过', '2021-04-14 17:51:55', '');
INSERT INTO `t_log` VALUES (18529, 27, 'test', '1', '', '上传工单报告', '2021-04-14 17:52:12', '');
INSERT INTO `t_log` VALUES (18530, 28, 'test', '1', '', '报告审核通过', '2021-04-14 17:52:34', '');
INSERT INTO `t_log` VALUES (18531, 28, 'test', '1', '', '提交工单', '2021-04-14 17:52:46', '');
INSERT INTO `t_log` VALUES (18532, 28, 'test', '1', '', '上传试验附件', '2021-04-14 17:53:21', '');
INSERT INTO `t_log` VALUES (18533, 28, 'test', '1', '', '上传试验附件', '2021-04-14 17:53:55', '');
INSERT INTO `t_log` VALUES (18534, 27, 'test001', 'fwef', '', '创建工单', '2021-04-26 21:34:51', '');
INSERT INTO `t_log` VALUES (18535, 28, 'test001', 'fwef', '123', '开始试验', '2021-04-26 21:36:26', 'gj');
INSERT INTO `t_log` VALUES (18536, 27, 'test001', 'fwef', '123', '结束试验', '2021-04-26 21:37:07', '12');
INSERT INTO `t_log` VALUES (18537, 27, 'test001', 'fwef', '123', '更改预计开始时间', '2021-04-26 21:37:17', '');
INSERT INTO `t_log` VALUES (18538, 28, 'test001', 'fwef', '123', '开始试验', '2021-04-26 21:37:52', 'zx');
INSERT INTO `t_log` VALUES (18539, 28, 'test001', 'fwef', '', '设置环境', '2021-04-26 21:38:00', '');
INSERT INTO `t_log` VALUES (18540, 28, 'test001', 'fwef', '', '上传试验附件', '2021-04-26 21:38:23', '');
INSERT INTO `t_log` VALUES (18541, 28, 'test001', 'fwef', '', '上传试验附件', '2021-04-26 21:38:34', '');
INSERT INTO `t_log` VALUES (18542, 28, 'test001', 'fwef', '', '上传试验附件', '2021-04-26 21:38:42', '');
INSERT INTO `t_log` VALUES (18543, 28, 'test001', 'fwef', '', '上传试验附件', '2021-04-26 21:38:49', '');
INSERT INTO `t_log` VALUES (18544, 27, 'test001', 'fwef', '', '上传试验附件', '2021-04-26 21:39:12', '');
INSERT INTO `t_log` VALUES (18545, 27, 'test001', 'fwef', '', '上传试验附件', '2021-04-26 21:39:21', '');
INSERT INTO `t_log` VALUES (18546, 27, 'test001', 'fwef', '', '上传试验附件', '2021-04-26 21:39:36', '');
INSERT INTO `t_log` VALUES (18547, 27, 'test001', 'fwef', '', '提交工单审核', '2021-04-26 21:39:43', '');
INSERT INTO `t_log` VALUES (18548, 28, 'test001', 'fwef', '', '工单审核通过', '2021-04-26 21:39:53', '');
INSERT INTO `t_log` VALUES (18549, 28, 'test001', 'fwef', '', '上传工单报告', '2021-04-26 21:40:02', '');
INSERT INTO `t_log` VALUES (18550, 27, 'test001', 'fwef', '', '报告审核通过', '2021-04-26 21:40:17', '');
INSERT INTO `t_log` VALUES (18551, 27, 'test001', 'fwef', '', '提交工单', '2021-04-26 21:40:24', '');
INSERT INTO `t_log` VALUES (18552, 27, 'test001', 'fwef', '', '上传试验附件', '2021-04-26 21:40:52', '');
INSERT INTO `t_log` VALUES (18553, 27, 'test001', 'fwef', '123', '结束试验', '2021-04-28 11:30:38', '1');
INSERT INTO `t_log` VALUES (18554, 1, 'test001', '第三', '', '创建工单', '2021-06-09 09:04:42', '');
INSERT INTO `t_log` VALUES (18555, 30, 'test001', '第三', '第一个', '开始试验', '2021-06-09 09:06:52', 'tes ');
INSERT INTO `t_log` VALUES (18556, 30, 'test001', '第三', '第一个', '结束试验', '2021-06-09 09:07:22', '技术');
INSERT INTO `t_log` VALUES (18557, 30, 'test001', '第三', '第二个', '开始试验', '2021-06-09 09:07:50', '的说法');
INSERT INTO `t_log` VALUES (18558, 30, 'test001', '第三', '第二个', '结束试验', '2021-06-09 09:08:02', '似懂非懂');
INSERT INTO `t_log` VALUES (18559, 30, 'test001', '第三', '', '设置环境', '2021-06-09 09:08:09', '');
INSERT INTO `t_log` VALUES (18560, 30, 'test001', '第三', '', '上传试验附件', '2021-06-09 09:08:22', '');
INSERT INTO `t_log` VALUES (18561, 30, 'test001', '第三', '', '上传试验附件', '2021-06-09 09:08:27', '');
INSERT INTO `t_log` VALUES (18562, 30, 'test001', '第三', '', '导出报告', '2021-06-09 09:08:36', '');
INSERT INTO `t_log` VALUES (18563, 30, 'test001', '第三', '', '提交工单审核', '2021-06-09 09:08:52', '');
INSERT INTO `t_log` VALUES (18564, 30, 'test001', '第三', '', '工单审核驳回', '2021-06-09 09:09:01', '水电费');
INSERT INTO `t_log` VALUES (18565, 30, 'test001', '第三', '', '提交工单审核', '2021-06-09 09:09:08', '');
INSERT INTO `t_log` VALUES (18566, 30, 'test001', '第三', '', '工单审核通过', '2021-06-09 09:09:13', '');
INSERT INTO `t_log` VALUES (18567, 30, 'test001', '第三', '', '上传工单报告', '2021-06-09 09:09:24', '');
INSERT INTO `t_log` VALUES (18568, 30, 'test001', '第三', '', '报告审核通过', '2021-06-09 09:09:32', '');
INSERT INTO `t_log` VALUES (18569, 1, 'test001', '第三', '', '提交工单', '2021-06-09 09:09:56', '');
INSERT INTO `t_log` VALUES (18570, 1, 'test001', '第三', '', '导出委托单', '2021-06-09 09:10:04', '');
COMMIT;

-- ----------------------------
-- Table structure for t_logcom
-- ----------------------------
DROP TABLE IF EXISTS `t_logcom`;
CREATE TABLE `t_logcom` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `content` longtext COMMENT '交接日志',
  `only_code` varchar(255) DEFAULT NULL COMMENT '唯一代码  log',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of t_logcom
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for t_role
-- ----------------------------
DROP TABLE IF EXISTS `t_role`;
CREATE TABLE `t_role` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` varchar(20) DEFAULT NULL COMMENT '1 主管 2实验员 3审核员 4调度  5基本权限',
  `role_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of t_role
-- ----------------------------
BEGIN;
INSERT INTO `t_role` VALUES (1, '1', '主管');
INSERT INTO `t_role` VALUES (2, '2', '试验员');
INSERT INTO `t_role` VALUES (3, '3', '审核员');
INSERT INTO `t_role` VALUES (4, '4', '调度员');
INSERT INTO `t_role` VALUES (5, '5', '基本用户');
INSERT INTO `t_role` VALUES (6, '6', '市场部');
INSERT INTO `t_role` VALUES (7, '7', '设备管理员');
INSERT INTO `t_role` VALUES (8, '8', '市场部经理');
COMMIT;

-- ----------------------------
-- Table structure for t_score
-- ----------------------------
DROP TABLE IF EXISTS `t_score`;
CREATE TABLE `t_score` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `score_code` varchar(30) DEFAULT NULL COMMENT '唯一',
  `end_test` int(50) DEFAULT NULL COMMENT '结束实验',
  `start_test` int(50) DEFAULT NULL COMMENT '开始实验',
  `upload_report` int(50) DEFAULT NULL COMMENT '上传工单报告',
  `upload_test_file` int(50) DEFAULT NULL COMMENT '上传实验附件',
  `set_environment` int(50) DEFAULT NULL COMMENT '上传设置环境',
  `submit_audit` int(50) DEFAULT NULL COMMENT '提交工单审核',
  `start_time` int(50) DEFAULT '0' COMMENT '开始时间',
  `end_time` int(50) DEFAULT '0' COMMENT '结束时间',
  `description` int(50) DEFAULT '0' COMMENT '描述',
  `report_pass` int(50) DEFAULT NULL COMMENT '报告通过',
  `report_reject` int(50) DEFAULT NULL COMMENT '报告拒绝',
  `word_pass` int(50) DEFAULT NULL COMMENT '工单通过',
  `word_reject` int(50) DEFAULT NULL COMMENT '工单拒绝',
  `hour_set` int(50) DEFAULT NULL COMMENT '工时设置',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_score
-- ----------------------------
BEGIN;
INSERT INTO `t_score` VALUES (8, 'scoreNum', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1);
COMMIT;

-- ----------------------------
-- Table structure for t_test
-- ----------------------------
DROP TABLE IF EXISTS `t_test`;
CREATE TABLE `t_test` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '实验序号',
  `word_order_id` int(11) DEFAULT NULL,
  `test_content` varchar(255) DEFAULT NULL COMMENT '试验项目',
  `test_require_text` varchar(2000) DEFAULT NULL COMMENT '技术要求文字',
  `test_require_img` varchar(255) DEFAULT NULL COMMENT '技术图片',
  `test_start_time` datetime DEFAULT NULL,
  `test_end_time` datetime DEFAULT NULL,
  `test_end_remark` varchar(500) DEFAULT NULL COMMENT '结束备注',
  `test_start_remark` varchar(500) DEFAULT NULL COMMENT '开始备注',
  `predict_end_date` datetime DEFAULT NULL COMMENT '预计结束时间',
  `predict_end_date_add` varchar(255) DEFAULT NULL COMMENT '手写预计结束时间',
  `predict_start_date_add` varchar(255) DEFAULT NULL COMMENT '手写预计开始时间',
  `procedure_description` text COMMENT '过程描述  {"img_id":"",img_url:"","img_title":"","test_index":"1",description:[{content:"描述"},{content:"描述"}]}  ',
  `accessory` varchar(1000) DEFAULT NULL COMMENT '附件',
  `test_status` tinyint(4) DEFAULT '0' COMMENT '0未开始 1 开始 2 结束',
  `start_person` varchar(50) DEFAULT NULL COMMENT '开启人',
  `end_person` varchar(50) DEFAULT NULL COMMENT '结束人',
  `test_index` int(20) DEFAULT '2000' COMMENT '排序',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1909 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of t_test
-- ----------------------------
BEGIN;
INSERT INTO `t_test` VALUES (1888, 851, '高温实验', '没有要求', NULL, '2020-12-27 12:36:09', '2020-12-27 12:36:31', '方法', '好的', '2020-12-28 00:00:00', '2020-12-28 00:00:00', '2020-12-27 12:36:02', '{\"description\":[{\"content\":\"发发发\",\"index\":1}],\"img_id\":4,\"test_index\":1,\"img_url\":\"/public/imgTemplate/4.jpg\",\"img_title\":\"冲击 垂台压板 滑台穿孔\"}', NULL, 2, '陈昌圣', '陈昌圣', 0);
INSERT INTO `t_test` VALUES (1890, 851, '高温2', '没有要求', NULL, '2021-01-04 19:28:15', '2021-01-05 14:13:03', 'ee', '222', '2021-01-04 00:00:00', '2021-01-04 00:00:00', '2021-01-04 19:28:15', '{\"description\":[{\"content\":\"ee\",\"index\":1}],\"img_id\":1,\"test_index\":2,\"img_url\":\"/public/imgTemplate/1.jpg\",\"img_title\":\"冲击 垂台穿孔 滑台穿孔\"}', NULL, 2, '陈昌圣', '陈昌圣', 1);
INSERT INTO `t_test` VALUES (1895, 851, '特殊t', '没有要求', NULL, '2021-02-01 17:58:51', '2021-03-02 21:35:59', 'ww', 'test', '2021-02-02 00:00:00', '2021-02-02 00:00:00', '2021-02-01 17:58:51', '{\"description\":[{\"content\":\"111\",\"index\":1}],\"img_id\":1,\"test_index\":3,\"img_url\":\"/public/imgTemplate/1.jpg\",\"img_title\":\"冲击 垂台穿孔 滑台穿孔\"}', NULL, 2, '管理员', '管理员', 2000);
INSERT INTO `t_test` VALUES (1896, 852, 'ok', 'ok', NULL, '2021-03-30 22:43:19', '2021-03-30 23:05:47', '1', '1', '2021-03-30 22:43:16', '2021-03-30 22:43:16', '2021-03-30 22:43:1', '{\"description\":[{\"content\":\"刘梦旭添加过程描述分手大师\",\"index\":1}],\"img_id\":4,\"test_index\":1,\"img_url\":\"/public/imgTemplate/4.jpg\",\"img_title\":\"冲击 垂台压板 滑台穿孔\"}', NULL, 2, '李秦飞', '李秦飞', 0);
INSERT INTO `t_test` VALUES (1897, 852, 'ok2', 'ok2', '', '2021-03-30 22:44:10', '2021-03-30 23:06:02', '12', '1', '2021-03-31 00:00:00', '2021-03-31 00:00:00', '2021-03-30 22:44:11', '{\"description\":[{\"content\":\"12\",\"index\":1}],\"img_id\":2,\"test_index\":2,\"img_url\":\"/public/imgTemplate/2.jpg\",\"img_title\":\"冲击 垂台穿孔 滑台压板\"}', NULL, 2, '李秦飞', '李秦飞', 1);
INSERT INTO `t_test` VALUES (1898, 853, '高温试验', '技术没有要求', NULL, '2021-03-30 22:40:05', '2021-03-30 22:40:40', '结束高温试验', '高温试验备注', '2021-03-30 00:00:00', '2021-03-30 00:00:00', '2021-03-30 22:40:05', '{\"description\":[{\"content\":\"高温实验过程描述\",\"index\":1}],\"img_id\":11,\"test_index\":1,\"img_url\":\"/public/imgTemplate/11.jpg\",\"img_title\":\"气候试验 高温箱\"}', NULL, 2, 'liumengxu', 'liumengxu', 2000);
INSERT INTO `t_test` VALUES (1899, 853, '低温试验', '低温有要求', '', '2021-03-30 22:44:14', '2021-03-30 22:46:00', '低温试验结束备注', '低温实验备注', '2021-03-30 22:44:04', '2021-03-30 22:44:04', '2021-03-30 22:44:14', '{\"description\":[{\"content\":\"低温试验过程描述\",\"index\":1}],\"img_id\":13,\"test_index\":2,\"img_url\":\"/public/imgTemplate/13.jpg\",\"img_title\":\"气候试验 温度气压箱\"}', NULL, 2, 'liumengxu', 'liumengxu', 2000);
INSERT INTO `t_test` VALUES (1900, 853, '振动试验', '振动技术要求', '', '2021-03-30 22:47:18', '2021-03-30 22:48:00', '结束振动试验', '震荡实验开启', '2021-03-30 22:47:04', '2021-03-30 22:47:04', '2021-03-30 22:47:18', '{\"description\":[{\"content\":\"振动试验开启\",\"index\":1}],\"img_id\":14,\"test_index\":3,\"img_url\":\"/public/imgTemplate/14.jpg\",\"img_title\":\"震动 垂台压板 滑台压板\"}', NULL, 2, 'liumengxu', 'liumengxu', 2000);
INSERT INTO `t_test` VALUES (1901, 854, '123', '123', NULL, '2021-04-01 22:07:38', '2021-04-01 22:11:13', 'liumebgxudianji', '12', '2021-04-01 00:00:00', '2021-04-01 00:00:02', '2021-04-01 22:07:40', '{\"description\":[{\"content\":\"test2liumx2njn\",\"index\":1}],\"img_id\":7,\"test_index\":1,\"img_url\":\"/public/imgTemplate/7.jpg\",\"img_title\":\"冲击 滑台穿孔\"}', NULL, 2, '李秦飞', 'liumengxu', 2000);
INSERT INTO `t_test` VALUES (1902, 854, '321', '3213', '', '2021-04-01 22:16:00', '2021-04-01 22:20:23', 'liumengxuend', '1', '2021-04-02 00:00:00', '2021-04-02 00:00:59', '2021-04-01 22:16:02', '{\"description\":[{\"content\":\"221\",\"index\":1}],\"img_id\":1,\"test_index\":2,\"img_url\":\"/public/imgTemplate/1.jpg\",\"img_title\":\"冲击 垂台穿孔 滑台穿孔\"}', NULL, 2, '李秦飞', 'liumengxu', 2000);
INSERT INTO `t_test` VALUES (1903, 855, '1', '1', NULL, '2021-04-14 17:49:32', NULL, NULL, '222', '2021-04-14 00:00:00', '2021-04-14 00:00:01', '2021-04-14 17:49:32', NULL, NULL, 1, '李秦飞', NULL, 0);
INSERT INTO `t_test` VALUES (1904, 856, '123', '123', NULL, '2021-04-26 21:36:26', '2021-04-26 21:37:07', '12', 'gj', '2021-04-27 00:00:00', '2021-04-27 00:00:00', '2021-04-26 21:36:26', '{\"description\":[{\"content\":\"12\",\"index\":1}],\"img_id\":2,\"test_index\":1,\"img_url\":\"/public/imgTemplate/2.jpg\",\"img_title\":\"冲击 垂台穿孔 滑台压板\"}', NULL, 2, 'liumengxu', '李秦飞', 2);
INSERT INTO `t_test` VALUES (1905, 856, '123', 'rr', '', '2021-04-26 21:37:52', '2021-04-28 11:30:38', '1', 'zx', '2021-04-28 00:00:00', '2021-04-28 00:00:00', '2021-04-26 21:37:52', '{\"description\":[{\"content\":\"1\",\"index\":1}],\"img_id\":3,\"test_index\":2,\"img_url\":\"/public/imgTemplate/3.jpg\",\"img_title\":\"冲击 垂台穿孔\"}', NULL, 2, 'liumengxu', '李秦飞', 0);
INSERT INTO `t_test` VALUES (1906, 856, '发发发', 'rr', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `t_test` VALUES (1907, 857, '第一个', '无', NULL, '2021-06-09 09:06:52', '2021-06-09 09:07:22', '技术', 'tes ', '2021-06-09 09:06:50', '2021-06-09 09:06:50', '2021-06-09 09:06:52', '{\"description\":[{\"content\":\"dsjfkdsj\",\"index\":1},{\"name\":\"\",\"content\":\"dafadfs\",\"index\":2}],\"img_id\":21,\"test_index\":1,\"img_url\":\"/public/imgTemplate/21.jpg\",\"img_title\":\"震动 滑台压板\"}', NULL, 2, '贾冰', '贾冰', 0);
INSERT INTO `t_test` VALUES (1908, 857, '第二个', '无', '', '2021-06-09 09:07:50', '2021-06-09 09:08:02', '似懂非懂', '的说法', '2021-06-09 09:07:47', '2021-06-09 09:07:47', '2021-06-09 09:07:50', '{\"description\":[{\"content\":\"萨达\",\"index\":1}],\"img_id\":1,\"test_index\":2,\"img_url\":\"/public/imgTemplate/1.jpg\",\"img_title\":\"冲击 垂台穿孔 滑台穿孔\"}', NULL, 2, '贾冰', '贾冰', 1);
COMMIT;

-- ----------------------------
-- Table structure for t_user
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `account` varchar(50) DEFAULT NULL,
  `user_name` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `user_no` varchar(50) DEFAULT NULL,
  `user_department` varchar(100) DEFAULT '' COMMENT '部门分类 1 主管 2实验员 3审核员 4调度  5基本权限[1,2,3,4]',
  `remark` varchar(255) DEFAULT NULL,
  `is_delete` int(11) DEFAULT '1' COMMENT '0删除  1正常',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of t_user
-- ----------------------------
BEGIN;
INSERT INTO `t_user` VALUES (1, 'admin', '管理员', '123456', '', '[1]', NULL, 1);
INSERT INTO `t_user` VALUES (27, 'liqinfei', '李秦飞', '123456', '123456', '[\"1\",\"2\",\"3\",\"4\",\"5\",\"6\",\"7\",\"8\"]', '', 1);
INSERT INTO `t_user` VALUES (28, 'liumx', 'liumengxu', '000000', '909090', '[\"1\",\"2\",\"3\",\"4\",\"5\",\"6\",\"7\",\"8\"]', '', 1);
INSERT INTO `t_user` VALUES (29, 'test', '123', '123', '123', '[\"3\"]', '', 0);
INSERT INTO `t_user` VALUES (30, 'jb', '贾冰', '123456', '89858', '[\"2\",\"3\"]', 'test', 1);
COMMIT;

-- ----------------------------
-- Table structure for t_user_score
-- ----------------------------
DROP TABLE IF EXISTS `t_user_score`;
CREATE TABLE `t_user_score` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `score` tinyint(2) NOT NULL DEFAULT '1',
  `user_id` int(11) NOT NULL DEFAULT '0',
  `word_order_id` int(11) NOT NULL DEFAULT '0',
  `test_id` int(11) DEFAULT '0',
  `equipment_id` int(11) DEFAULT '0',
  `score_code` varchar(50) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `file_url` varchar(300) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=253 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_user_score
-- ----------------------------
BEGIN;
INSERT INTO `t_user_score` VALUES (219, 1, 28, 856, 1904, 0, 'startTest', '2021-04-26 21:36:26', NULL, NULL);
INSERT INTO `t_user_score` VALUES (220, 1, 27, 856, 1904, 0, 'description', '2021-04-26 21:37:03', NULL, NULL);
INSERT INTO `t_user_score` VALUES (221, 1, 27, 856, 1904, 0, 'endTest', '2021-04-26 21:37:07', NULL, NULL);
INSERT INTO `t_user_score` VALUES (222, 1, 27, 856, 1905, 0, 'startTime', '2021-04-26 21:37:17', NULL, NULL);
INSERT INTO `t_user_score` VALUES (223, 1, 27, 856, 1905, 3476, 'hourSet', '2021-04-26 21:37:30', NULL, NULL);
INSERT INTO `t_user_score` VALUES (224, 1, 28, 856, 1905, 0, 'startTest', '2021-04-26 21:37:52', NULL, NULL);
INSERT INTO `t_user_score` VALUES (225, 1, 28, 856, 0, 0, 'setEnvironment', '2021-04-26 21:38:00', NULL, NULL);
INSERT INTO `t_user_score` VALUES (227, 1, 28, 856, 0, 0, 'uploadTestFile', '2021-04-26 21:38:49', NULL, '\\public\\uploads\\2021\\04\\26\\1619444329264510.docx');
INSERT INTO `t_user_score` VALUES (230, 1, 27, 856, 0, 0, 'submitAudit', '2021-04-26 21:39:43', NULL, NULL);
INSERT INTO `t_user_score` VALUES (231, 1, 28, 856, 0, 0, 'wordPass', '2021-04-26 21:39:53', NULL, NULL);
INSERT INTO `t_user_score` VALUES (232, 1, 28, 856, 0, 0, 'uploadReport', '2021-04-26 21:40:02', NULL, '\\public\\uploads\\2021\\04\\26\\1619444402348767.docx');
INSERT INTO `t_user_score` VALUES (233, 1, 27, 856, 0, 0, 'reportPass', '2021-04-26 21:40:17', NULL, NULL);
INSERT INTO `t_user_score` VALUES (234, 1, 27, 856, 1905, 0, 'description', '2021-04-28 11:30:35', NULL, NULL);
INSERT INTO `t_user_score` VALUES (235, 1, 27, 856, 1905, 0, 'endTest', '2021-04-28 11:30:38', NULL, NULL);
INSERT INTO `t_user_score` VALUES (236, 1, 27, 854, 1901, 3472, 'hourSet', '2021-04-28 11:32:22', NULL, NULL);
INSERT INTO `t_user_score` VALUES (237, 1, 27, 854, 1902, 3473, 'hourSet', '2021-04-28 11:32:29', NULL, NULL);
INSERT INTO `t_user_score` VALUES (238, 1, 30, 857, 1907, 3478, 'hourSet', '2021-06-09 09:06:43', NULL, NULL);
INSERT INTO `t_user_score` VALUES (239, 1, 30, 857, 1907, 0, 'startTest', '2021-06-09 09:06:52', NULL, NULL);
INSERT INTO `t_user_score` VALUES (240, 1, 30, 857, 1907, 0, 'description', '2021-06-09 09:07:15', NULL, NULL);
INSERT INTO `t_user_score` VALUES (241, 1, 30, 857, 1907, 0, 'endTest', '2021-06-09 09:07:22', NULL, NULL);
INSERT INTO `t_user_score` VALUES (242, 1, 30, 857, 1908, 3479, 'hourSet', '2021-06-09 09:07:42', NULL, NULL);
INSERT INTO `t_user_score` VALUES (243, 1, 30, 857, 1908, 0, 'startTest', '2021-06-09 09:07:50', NULL, NULL);
INSERT INTO `t_user_score` VALUES (244, 1, 30, 857, 1908, 0, 'description', '2021-06-09 09:07:59', NULL, NULL);
INSERT INTO `t_user_score` VALUES (245, 1, 30, 857, 1908, 0, 'endTest', '2021-06-09 09:08:02', NULL, NULL);
INSERT INTO `t_user_score` VALUES (246, 1, 30, 857, 0, 0, 'setEnvironment', '2021-06-09 09:08:09', NULL, NULL);
INSERT INTO `t_user_score` VALUES (247, 1, 30, 857, 0, 0, 'uploadTestFile', '2021-06-09 09:08:22', NULL, '\\public\\uploads\\2021\\06\\09\\1623200902217905.docx');
INSERT INTO `t_user_score` VALUES (248, 1, 30, 857, 0, 0, 'submitAudit', '2021-06-09 09:08:52', NULL, NULL);
INSERT INTO `t_user_score` VALUES (249, 1, 30, 857, 0, 0, 'wordReject', '2021-06-09 09:09:01', NULL, NULL);
INSERT INTO `t_user_score` VALUES (250, 1, 30, 857, 0, 0, 'wordPass', '2021-06-09 09:09:13', NULL, NULL);
INSERT INTO `t_user_score` VALUES (251, 1, 30, 857, 0, 0, 'uploadReport', '2021-06-09 09:09:24', NULL, '\\public\\uploads\\2021\\06\\09\\162320096416519.docx');
INSERT INTO `t_user_score` VALUES (252, 1, 30, 857, 0, 0, 'reportPass', '2021-06-09 09:09:32', NULL, NULL);
COMMIT;

-- ----------------------------
-- Table structure for t_word_order
-- ----------------------------
DROP TABLE IF EXISTS `t_word_order`;
CREATE TABLE `t_word_order` (
  `id` int(11) unsigned zerofill NOT NULL AUTO_INCREMENT,
  `word_order_no` varchar(50) DEFAULT NULL COMMENT '任务编号',
  `model_number` varchar(200) DEFAULT NULL COMMENT '型号',
  `stage` varchar(100) DEFAULT NULL COMMENT '阶段',
  `objective` varchar(500) DEFAULT NULL COMMENT '目的',
  `sample_name` varchar(150) DEFAULT NULL COMMENT '样品名称',
  `receive_time` datetime DEFAULT NULL COMMENT '接收日期',
  `sample_appearance` varchar(255) DEFAULT NULL COMMENT '样品外观',
  `quantity` varchar(100) DEFAULT NULL COMMENT '数量',
  `is_secrecy` tinyint(4) DEFAULT NULL COMMENT '是否密品 0 不保密  1保密',
  `sample_code` varchar(200) DEFAULT NULL COMMENT '样品代号',
  `scmple_no` varchar(500) DEFAULT NULL COMMENT '样品编号',
  `experimental_evidence` text COMMENT '实验依据 [{"name":"实验依据"},{"name":"实验依据"}]',
  `is_picture` tinyint(4) DEFAULT NULL COMMENT '是否拍照 0 否 1 是',
  `is_addition_report` tinyint(4) DEFAULT NULL COMMENT '实验报告是否附加客户测试数据  0 否 1是',
  `entrust_company` varchar(50) NOT NULL COMMENT '委托单位',
  `entrust_people` varchar(20) DEFAULT NULL COMMENT '委托人',
  `entrust_phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `entrust_book` varchar(50) DEFAULT NULL COMMENT '委托书',
  `entrust_require` varchar(600) DEFAULT NULL COMMENT '委托方技术要求',
  `entrust_address` varchar(50) DEFAULT NULL COMMENT '委托地址',
  `accessory` varchar(2000) DEFAULT NULL COMMENT '额为附件  （不见报告）',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `start_time` datetime DEFAULT NULL COMMENT '工单开始时间（同创建时间）',
  `end_time` datetime DEFAULT NULL COMMENT '工单结束时间',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `status` tinyint(4) NOT NULL DEFAULT '0' COMMENT ' 0未发布 1未开始  2正在试验  3正在审核 4 通过 5 驳回 6未交付',
  `report_status` tinyint(4) DEFAULT NULL COMMENT '报告审核状态  3正在审核 4审核通过 5拒绝审核',
  `dismissReason` varchar(500) DEFAULT NULL COMMENT '驳回原因[{}] ',
  `report_dismissReason` varchar(500) DEFAULT NULL COMMENT '报告驳回原因[{}]',
  `is_submit_time` datetime DEFAULT NULL COMMENT '交付时间',
  `is_submit` tinyint(4) DEFAULT '0' COMMENT '交付状态  1交付 0未交付',
  `chart_des` text COMMENT '图表富文本描述',
  `test_report` varchar(200) DEFAULT NULL COMMENT '生成的实验报告',
  `power_of_flowCard` varchar(255) DEFAULT NULL COMMENT '生成的流程卡',
  `power_of_attorney` varchar(200) DEFAULT NULL COMMENT '生成的委托书',
  `operator` varchar(500) DEFAULT NULL COMMENT '操作员["李秦飞",“刘梦旭”]',
  `test_accessory` varchar(2000) DEFAULT NULL COMMENT '实验附件 [{url:"",name:""},{url:"",name:""}]',
  `edit_report` varchar(2000) DEFAULT NULL COMMENT '修改报告后上传的 [{url:"",name:""},{url:"",name:""}]',
  `edit_attorney` varchar(255) DEFAULT NULL COMMENT '修改委托书后上传的 [{url:"",name:""},{url:"",name:""}]',
  `temperature` varchar(50) DEFAULT NULL COMMENT '温度',
  `humidity` varchar(50) DEFAULT NULL COMMENT '湿度',
  `order_remark` varchar(500) DEFAULT NULL COMMENT '工单备注',
  `message_remark` varchar(500) DEFAULT NULL COMMENT '信息备注',
  `is_photograph` int(20) DEFAULT '2' COMMENT '是否拍照1是2否',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=858 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of t_word_order
-- ----------------------------
BEGIN;
INSERT INTO `t_word_order` VALUES (00000000851, '1234567', '123', '第一阶段', '测试', '名称', '2020-12-27 00:00:00', '非常好', '1台', 1, '001', '223', '[{\"name\":\"依据1\"},{\"name\":\"依据2\"}]', NULL, NULL, '美国美国美国美国美国美国美国美国美国美国美国', 'Obama', '139892894', NULL, NULL, '白宫', '[]', '2020-12-27 12:31:52', '2020-12-27 12:31:52', NULL, '2021-03-30 23:03:13', 4, 4, '[{\"content\":\"w\"}]', '[{\"content\":\"补ing\"},{\"content\":\"1\"}]', '2020-12-27 12:38:12', 1, NULL, '', '\\public\\uploads\\2021\\01\\21\\1611199347205458.docx', '\\public\\uploads\\2021\\01\\21\\1611199346666519.docx', NULL, '[{\"url\":\"/public/uploads/2021/01/29/1611895995719108.docx\",\"name\":\"公司配置文档.docx\",\"uid\":1611895995829,\"status\":\"success\"}]', '[{\"url\":\"/public/uploads/2021/01/29/1611896066927893.docx\",\"name\":\"公司配置文档.docx\",\"uid\":1611896067054,\"status\":\"success\"}]', NULL, '23', '41', NULL, NULL, 1);
INSERT INTO `t_word_order` VALUES (00000000852, '打分测试', '001', '第一', '测试', '测试', '2021-03-30 00:00:00', 'ok', '1个', 1, '13', '213', '[{\"name\":\"ok\"}]', NULL, NULL, '远古', '二逼', '1234567', NULL, 'ok', '另一广场', NULL, '2021-03-30 22:36:12', '2021-03-30 22:36:12', NULL, '2021-03-30 23:06:02', 6, 4, NULL, NULL, '2021-03-30 23:01:51', 1, NULL, NULL, NULL, NULL, NULL, '[{\"url\":\"\\\\public\\\\uploads\\\\2021\\\\03\\\\30\\\\1617116422393281.docx\",\"name\":\"系统升级部署修改说明.docx\",\"uid\":1617116422281,\"status\":\"success\"}]', '[{\"url\":\"\\\\public\\\\uploads\\\\2021\\\\03\\\\30\\\\1617115571273310.docx\",\"name\":\"公司配置文档.docx\",\"uid\":1617115571196,\"status\":\"success\"}]', NULL, '12', '2', NULL, 'ok', 2);
INSERT INTO `t_word_order` VALUES (00000000853, '1924242444', 'xinghao', '阶段1', '测试', '样品1', '2021-03-30 00:00:00', '外观良好', '2', 0, '代号007', '编号9527', '[{\"name\":\"依据一\"},{\"name\":\"依据2\"},{\"name\":\"依据3\"}]', NULL, NULL, '西安创尼实验', '张三丰', '13789897685', NULL, '判据123', '袁棋寨', NULL, '2021-03-30 22:36:37', '2021-03-30 22:36:37', NULL, '2021-03-30 22:53:57', 4, 4, NULL, NULL, '2021-03-30 22:53:57', 1, NULL, '\\public\\uploads\\2021\\03\\30\\1617115919761594.docx', NULL, NULL, NULL, '[{\"url\":\"\\\\public\\\\uploads\\\\2021\\\\03\\\\30\\\\1617115850196504.docx\",\"name\":\"hoursOfWorkSure.docx\",\"uid\":1617115850198,\"status\":\"success\"}]', '[]', NULL, '21', '34', NULL, NULL, 1);
INSERT INTO `t_word_order` VALUES (00000000854, '公共任务', '123', '123', '123', '123', '2021-04-02 00:00:00', '123', '123', 1, '123', '123', '[{\"name\":\"123\"},{\"name\":\"123\"}]', NULL, NULL, '123', '123', '123', NULL, '123', '123', NULL, '2021-04-01 22:04:29', '2021-04-01 22:04:29', NULL, '2021-04-09 11:33:42', 4, 3, NULL, NULL, '2021-04-01 22:35:28', 1, NULL, '\\public\\uploads\\2021\\04\\01\\1617287100944291.docx', NULL, NULL, NULL, '[]', '[]', NULL, '1', '21', NULL, NULL, NULL);
INSERT INTO `t_word_order` VALUES (00000000855, 'test', 'test', 'test', 'tset', 'set', '2021-04-14 00:00:00', '12', '1', 1, '12', '12', '[{\"name\":\"12\"},{\"name\":\"122\"}]', NULL, NULL, '1', '2', '13669194419', NULL, '1', '123', NULL, '2021-04-14 17:48:13', '2021-04-14 17:48:13', NULL, '2021-04-14 17:53:55', 4, 4, NULL, NULL, '2021-04-14 17:52:46', 1, NULL, NULL, NULL, NULL, NULL, '[]', '[{\"url\":\"\\\\public\\\\uploads\\\\2021\\\\04\\\\14\\\\1618393932700471.docx\",\"name\":\"公司配置文档.docx\",\"uid\":1618393932572,\"status\":\"success\"}]', NULL, '1', '2', NULL, NULL, NULL);
INSERT INTO `t_word_order` VALUES (00000000856, 'test001', 'test001', '12', '123', '123', '2021-04-27 00:00:00', '123', '123', 1, '123', '123', '[{\"name\":\"123\"}]', NULL, NULL, 'fwef', '3ewqrwe', '13669194419', NULL, '123', 'sefsdfds', NULL, '2021-04-26 21:34:51', '2021-04-26 21:34:51', NULL, '2021-04-28 11:30:39', 6, 4, NULL, NULL, '2021-04-26 21:40:24', 1, NULL, NULL, NULL, NULL, NULL, '[{\"url\":\"\\\\public\\\\uploads\\\\2021\\\\04\\\\26\\\\1619444329264510.docx\",\"name\":\"付款流程.docx\",\"uid\":1619444329271,\"status\":\"success\"}]', '[{\"url\":\"\\\\public\\\\uploads\\\\2021\\\\04\\\\26\\\\1619444402348767.docx\",\"name\":\"付款流程.docx\",\"uid\":1619444402342,\"status\":\"success\"}]', NULL, '1', '2', NULL, 'fsdf', 2);
INSERT INTO `t_word_order` VALUES (00000000857, 'test001', '989', 'diyi', '测试', '测试', '2021-06-09 00:00:00', '挖好', '29', 0, '2134', '234', '[{\"name\":\"1实验依据\"},{\"name\":\"2实验依据\"}]', NULL, NULL, '第三', '贾', '13669194419', NULL, '水电费', '故宫', NULL, '2021-06-09 09:04:41', '2021-06-09 09:04:41', NULL, '2021-06-09 09:10:04', 4, 4, '[{\"content\":\"水电费\"}]', NULL, '2021-06-09 09:09:56', 1, NULL, '\\public\\uploads\\2021\\06\\09\\1623200915894932.docx', '\\public\\uploads\\2021\\06\\09\\1623201003835663.docx', '\\public\\uploads\\2021\\06\\09\\1623201003279385.docx', NULL, '[{\"url\":\"\\\\public\\\\uploads\\\\2021\\\\06\\\\09\\\\1623200902217905.docx\",\"name\":\"新建 DOCX 文档.docx\",\"uid\":1623200901611,\"status\":\"success\"}]', '[{\"url\":\"\\\\public\\\\uploads\\\\2021\\\\06\\\\09\\\\162320096416519.docx\",\"name\":\"壹体公司工作文档.docx\",\"uid\":1623200963398,\"status\":\"success\"}]', NULL, '212', '33', NULL, '特殊', 2);
COMMIT;

-- ----------------------------
-- Table structure for text
-- ----------------------------
DROP TABLE IF EXISTS `text`;
CREATE TABLE `text` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `text` text,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of text
-- ----------------------------
BEGIN;
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
