UPDATE "tbl_SystemSetting" SET enInputSourceType=28 WHERE _id=0;
UPDATE "tbl_SystemSetting" SET DtvRoute=0 WHERE _id=0;
UPDATE "tbl_ThreeDVideoRouterSetting" SET eScalerInput=0 ,eScalerOutput=0 ,eUrsaInput=0 ,ePanelInput=0 WHERE eScalerInput<>0;
DROP TABLE IF EXISTS "tbl_VChipMpaaItem";
CREATE TABLE [tbl_VChipMpaaItem] (
[_id] INTEGER  NOT NULL PRIMARY KEY,
[Rating] INTEGER NULL,
[bIsNR] INTEGER NULL
);
INSERT INTO "tbl_VChipMpaaItem" VALUES(0,0,0);
DROP TABLE IF EXISTS "tbl_RR5RatingPair";
CREATE TABLE [tbl_RR5RatingPair] (
[_id] INTEGER  NOT NULL PRIMARY KEY,
[stRR5RatingPair_id_0] INTEGER NULL,
[stRR5RatingPair_id_1] INTEGER NULL,
[stRR5RatingPair_id_2] INTEGER NULL,
[stRR5RatingPair_id_3] INTEGER NULL,
[stRR5RatingPair_id_4] INTEGER NULL,
[stRR5RatingPair_id_5] INTEGER NULL,
[stRR5RatingPair_id_6] INTEGER NULL,
[stRR5RatingPair_id_7] INTEGER NULL,
[stRR5RatingPair_id_8] INTEGER NULL,
[stRR5RatingPair_id_9] INTEGER NULL,
[stRR5RatingPair_id_10] INTEGER NULL,
[stRR5RatingPair_id_11] INTEGER NULL,
[stRR5RatingPair_id_12] INTEGER NULL,
[stRR5RatingPair_id_13] INTEGER NULL,
[stRR5RatingPair_id_14] INTEGER NULL
);
INSERT INTO "tbl_RR5RatingPair" VALUES(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO "tbl_RR5RatingPair" VALUES(1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO "tbl_RR5RatingPair" VALUES(2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO "tbl_RR5RatingPair" VALUES(3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO "tbl_RR5RatingPair" VALUES(4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO "tbl_RR5RatingPair" VALUES(5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO "tbl_RR5RatingPair" VALUES(6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO "tbl_RR5RatingPair" VALUES(7,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO "tbl_RR5RatingPair" VALUES(8,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO "tbl_RR5RatingPair" VALUES(9,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
DROP TABLE IF EXISTS "tbl_VChipSetting";
CREATE TABLE [tbl_VChipSetting] (
[_id] INTEGER  NOT NULL PRIMARY KEY,
[stVChipTVItem_NONE] INTEGER NULL,
[stVChipTVItem_Y] INTEGER NULL,
[stVChipTVItem_Y7] INTEGER NULL,
[stVChipTVItem_G] INTEGER NULL,
[stVChipTVItem_PG] INTEGER NULL,
[stVChipTVItem_14] INTEGER NULL,
[stVChipTVItem_MA] INTEGER NULL,
[u8VChipCEItem] INTEGER NULL,
[u8VChipCFItem] INTEGER NULL,
[u16InputBlockItem] INTEGER NULL,
[u16InputBlockItem_Loop] INTEGER NULL,
[u16u16InputBlocFlag] INTEGER NULL
);
INSERT INTO "tbl_VChipSetting" VALUES(0,0,0,0,0,0,0,0,0,0,0,0,0);
DROP TABLE IF EXISTS "tbl_VChipRatingInfo";
CREATE TABLE [tbl_VChipRatingInfo] (
[_id] INTEGER  NOT NULL PRIMARY KEY,
[u8VersionNo] INTEGER NULL,
[u8Region5Name] TEXT NULL,
[u8NoDimension] INTEGER NULL
);
INSERT INTO "tbl_VChipRatingInfo" VALUES(0,255,'default',0);
DROP TABLE IF EXISTS "tbl_Regin5DimensionInfo";
CREATE TABLE [tbl_Regin5DimensionInfo] (
[_id] INTEGER  NOT NULL PRIMARY KEY,
[u8DimensionName] TEXT NULL,
[u8Values_Defined] INTEGER NULL,
[u16Graduated_Scale] INTEGER NULL
);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(0,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(1,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(2,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(3,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(4,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(5,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(6,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(7,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(8,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(9,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(10,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(11,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(12,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(13,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(14,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(15,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(16,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(17,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(18,'default',0,0);
INSERT INTO "tbl_Regin5DimensionInfo" VALUES(19,'default',0,0);
DROP TABLE IF EXISTS "tbl_AbbRatingText";
CREATE TABLE [tbl_AbbRatingText] (
[_id] INTEGER  NOT NULL PRIMARY KEY,
[Regin5Dimension_index] INTEGER NULL,
[stAbbRatingText] TEXT NULL
);
INSERT INTO "tbl_AbbRatingText" VALUES(0,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(1,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(2,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(3,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(4,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(5,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(6,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(7,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(8,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(9,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(10,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(11,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(12,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(13,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(14,0,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(15,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(16,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(17,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(18,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(19,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(20,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(21,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(22,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(23,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(24,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(25,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(26,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(27,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(28,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(29,1,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(30,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(31,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(32,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(33,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(34,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(35,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(36,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(37,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(38,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(39,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(40,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(41,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(42,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(43,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(44,2,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(45,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(46,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(47,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(48,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(49,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(50,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(51,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(52,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(53,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(54,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(55,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(56,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(57,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(58,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(59,3,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(60,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(61,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(62,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(63,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(64,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(65,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(66,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(67,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(68,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(69,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(70,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(71,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(72,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(73,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(74,4,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(75,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(76,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(77,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(78,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(79,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(80,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(81,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(82,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(83,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(84,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(85,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(86,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(87,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(88,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(89,5,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(90,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(91,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(92,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(93,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(94,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(95,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(96,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(97,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(98,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(99,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(100,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(101,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(102,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(103,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(104,6,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(105,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(106,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(107,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(108,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(109,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(110,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(111,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(112,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(113,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(114,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(115,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(116,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(117,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(118,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(119,7,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(120,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(121,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(122,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(123,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(124,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(125,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(126,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(127,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(128,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(129,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(130,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(131,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(132,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(133,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(134,8,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(135,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(136,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(137,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(138,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(139,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(140,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(141,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(142,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(143,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(144,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(145,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(146,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(147,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(148,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(149,9,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(150,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(151,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(152,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(153,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(154,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(155,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(156,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(157,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(158,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(159,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(160,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(161,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(162,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(163,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(164,10,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(165,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(166,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(167,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(168,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(169,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(170,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(171,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(172,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(173,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(174,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(175,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(176,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(177,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(178,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(179,11,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(180,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(181,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(182,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(183,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(184,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(185,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(186,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(187,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(188,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(189,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(190,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(191,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(192,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(193,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(194,12,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(195,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(196,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(197,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(198,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(199,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(200,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(201,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(202,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(203,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(204,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(205,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(206,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(207,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(208,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(209,13,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(210,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(211,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(212,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(213,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(214,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(215,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(216,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(217,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(218,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(219,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(220,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(221,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(222,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(223,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(224,14,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(225,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(226,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(227,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(228,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(229,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(230,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(231,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(232,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(233,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(234,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(235,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(236,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(237,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(238,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(239,15,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(240,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(241,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(242,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(243,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(244,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(245,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(246,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(247,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(248,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(249,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(250,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(251,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(252,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(253,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(254,16,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(255,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(256,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(257,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(258,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(259,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(260,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(261,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(262,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(263,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(264,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(265,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(266,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(267,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(268,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(269,17,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(270,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(271,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(272,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(273,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(274,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(275,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(276,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(277,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(278,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(279,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(280,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(281,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(282,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(283,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(284,18,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(285,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(286,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(287,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(288,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(289,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(290,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(291,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(292,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(293,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(294,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(295,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(296,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(297,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(298,19,'default');
INSERT INTO "tbl_AbbRatingText" VALUES(299,19,'default');
DROP TABLE IF EXISTS "tbl_MiscSetting";
CREATE TABLE [tbl_MiscSetting] (
[_id] INTEGER  NOT NULL PRIMARY KEY,
[MTSSetting] INTEGER NULL,
[BlockUnratedTV] INTEGER NULL,
[CurrentTVtype] INTEGER NULL
);
INSERT INTO "tbl_MiscSetting" VALUES(0,1,0,0);
DROP TABLE IF EXISTS "tbl_mstCECSetting";
CREATE TABLE [tbl_mstCECSetting] (
[_id] INTEGER  NOT NULL PRIMARY KEY,
[u8CECStatus] INTEGER NULL,
[u8AutoStandby] INTEGER NULL,
[u8ARCStatus] INTEGER NULL,
[u8AudioModeStatus] INTEGER NULL,
[u8TvAutpPowerOn] INTEGER NULL,
[u8AmplifierControl] INTEGER NULL,
[u8SpearkerPreference] INTEGER NULL,
[u8QuickMenuSpeakerPreference] INTEGER NULL
);
INSERT INTO "tbl_mstCECSetting" VALUES(0,1,0,1,1,1,1,1,1);
DROP TABLE IF EXISTS "tbl_CCSetting";
CREATE TABLE [tbl_CCSetting] (
[_id] INTEGER  NOT NULL PRIMARY KEY,
[OnOffMode] INTEGER NULL,
[BasicMode] INTEGER NULL,
[AdvancedMode] INTEGER NULL
);
INSERT INTO "tbl_CCSetting" VALUES(0,1,1,1);
DROP TABLE IF EXISTS "tbl_CCAdvancedSetting";
CREATE TABLE [tbl_CCAdvancedSetting] (
[_id] INTEGER  NOT NULL PRIMARY KEY,
[bIsDefault] INTEGER NULL,
[FontStyle] INTEGER NULL,
[FontSize] INTEGER NULL,
[FontEdgeStyle] INTEGER NULL,
[FontEdgeColor] INTEGER NULL,
[FGColor] INTEGER NULL,
[BGColor] INTEGER NULL,
[FGOpacity] INTEGER NULL,
[BGOpacity] INTEGER NULL,
[ItalicsAttr] INTEGER NULL,
[UnderlineAttr] INTEGER NULL
);
INSERT INTO "tbl_CCAdvancedSetting" VALUES(0,1,0,0,0,0,7,0,0,0,0,0);
INSERT INTO "tbl_CCAdvancedSetting" VALUES(1,1,0,0,0,0,7,0,0,0,0,0);
INSERT INTO "tbl_CCAdvancedSetting" VALUES(2,1,0,0,0,0,7,0,0,0,0,0);
INSERT INTO "tbl_CCAdvancedSetting" VALUES(3,1,0,0,0,0,7,0,0,0,0,0);
INSERT INTO "tbl_CCAdvancedSetting" VALUES(4,1,0,0,0,0,7,0,0,0,0,0);
INSERT INTO "tbl_CCAdvancedSetting" VALUES(5,1,0,0,0,0,7,0,0,0,0,0);
INSERT INTO "tbl_CCAdvancedSetting" VALUES(6,1,0,0,0,0,7,0,0,0,0,0);
INSERT INTO "tbl_CCAdvancedSetting" VALUES(7,1,0,0,0,0,7,0,0,0,0,0);
