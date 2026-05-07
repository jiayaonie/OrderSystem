SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for cartdetail
-- ----------------------------
DROP TABLE IF EXISTS `cartdetail`;
CREATE TABLE `cartdetail`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cart_id` int(11) NULL DEFAULT NULL,
  `dishes_id` int(11) NULL DEFAULT NULL,
  `dishes_count` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;
-- ----------------------------
-- Records of cartdetail
-- ------------------------------ ----------------------------
-- Table structure for carts
-- ----------------------------
DROP TABLE IF EXISTS `carts`;
CREATE TABLE `carts`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of carts
-- ----------------------------
INSERT INTO `carts` VALUES (1, 3);
INSERT INTO `carts` VALUES (4, 4);
-- ----------------------------
-- Table structure for dishes
-- ----------------------------
DROP TABLE IF EXISTS `dishes`;
CREATE TABLE `dishes`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `dishes_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `price` double NULL DEFAULT NULL,
  `sales` int(11) NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `recommend` int(11) NULL DEFAULT NULL,
  `img_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `category_id` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;
-- ----------------------------
-- Records of dishes
-- ----------------------------
INSERT INTO `dishes` VALUES (1, '咖喱鱼蛋', 12, 0, '港式风味', 1, NULL, 1, 1);
INSERT INTO `dishes` VALUES (2, '菠萝咕咾肉', 28, 0, '酸甜可口', 1, NULL, 1, 2);
INSERT INTO `dishes` VALUES (3, '冰豆花', 8, 0, '清凉甜品', 1, NULL, 1, 3);
INSERT INTO `dishes` VALUES (4, '圣代', 6, 0, '冰淇淋甜品', 1, NULL, 1, 3);
INSERT INTO `dishes` VALUES (5, '汉堡', 18, 0, '西式快餐', 1, NULL, 1, 4);
INSERT INTO `dishes` VALUES (6, '炒刀削', 15, 0, '面食主食', 1, NULL, 1, 6);
INSERT INTO `dishes` VALUES (7, '可乐', 4, 0, '碳酸饮料', 1, NULL, 1, 4);
INSERT INTO `dishes` VALUES (8, '水', 2, 0, '饮用水', 1, NULL, 1, 4);
INSERT INTO `dishes` VALUES (9, '炒米粉', 14, 0, '米粉主食', 1, NULL, 1, 1);
INSERT INTO `dishes` VALUES (10, '煲仔饭', 22, 0, '粤式主食', 1, NULL, 1, 7);
INSERT INTO `dishes` VALUES (11, '汉堡＋可乐', 20, 0, '热销套餐', 1, NULL, 1, 8);
INSERT INTO `dishes` VALUES (12, '煲仔饭＋咖喱鱼蛋', 32, 0, '推荐套餐', 1, NULL, 1, 9);

-- ----------------------------
-- Table structure for category 
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `name` varchar(50) NOT NULL COMMENT '分类名称',
  `type` int(11) NOT NULL COMMENT '一级分类类型：1推荐/2最新/3热门',
  `sort` int(11) DEFAULT 0 COMMENT '排序号',
  `status` int(11) DEFAULT 1 COMMENT '1启用 0禁用',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
-- ----------------------------
-- Records of category 
-- ----------------------------
INSERT INTO `category` (`id`, `name`, `type`, `sort`, `status`) VALUES 
-- 推荐 分类
(1, '风味小吃', 1, 1, 1),
(2, '特色小炒', 1, 2, 1),
(3, '饭后甜点', 1, 3, 1),
(4, '主食专区', 1, 4, 1),
(5, '冰爽饮品', 1, 5, 1),
-- 最新 分类
(6, '新品上市', 2, 1, 1),
(7, '经典复刻', 2, 2, 1),
-- 热门 分类
(8, '热销套餐', 3, 1, 1),
(9, '推荐套餐', 3, 2, 1);
-- ----------------------------
-- Table structure for orderdetail
-- ----------------------------
DROP TABLE IF EXISTS `orderdetail`;
CREATE TABLE `orderdetail`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NULL DEFAULT NULL,
  `dishes_id` int(11) NULL DEFAULT NULL,
  `dishes_count` int(11) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;
-- ----------------------------
-- Records of orderdetail
-- ----------------------------
INSERT INTO `orderdetail` VALUES (1, 1, 1, 1);
INSERT INTO `orderdetail` VALUES (2, 1, 2, 1);
INSERT INTO `orderdetail` VALUES (3, 1, 4, 3);
-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `order_time` datetime NULL DEFAULT NULL,
  `total_price` double NULL DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;
-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (1, 4, 0, '2026-05-06 20:28:06', 141, NULL);
-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `admin` int(11) NULL DEFAULT NULL,
  `avatar` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sex` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;
-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'hhh', '123456', 1, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (2, 'sss', '123456', 1, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (3, 'mhy', '123456', 1, NULL, 'null', '110', 1);
INSERT INTO `users` VALUES (4, 'aaa', '123456', 1, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (5, 'bbb', '123456', 1, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (6, 'ccc', '123456', 1, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (7, 'lwq', '123456', 1, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (8, 'tyj', '123456', 0, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (9, 'zzz', '123456', 0, NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES (10, 'why', '123456', 0, NULL, NULL, NULL, NULL);
-- ----------------------------
-- Table structure for comments 
-- ----------------------------
DROP TABLE IF EXISTS `comments`;
CREATE TABLE `comments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `order_id` int(11) NOT NULL COMMENT '订单ID',
  `dishes_id` int(11) NOT NULL COMMENT '菜品ID',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '评价内容',
  `score` int(11) DEFAULT 5 COMMENT '评分1-5分',
  `create_time` datetime DEFAULT NULL COMMENT '评价时间',
  `status` int(11) DEFAULT 1 COMMENT '0隐藏 1显示',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci ROW_FORMAT=Compact;