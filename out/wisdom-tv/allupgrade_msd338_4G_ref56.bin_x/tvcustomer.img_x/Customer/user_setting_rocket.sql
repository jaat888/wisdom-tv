UPDATE "tbl_SystemSetting" SET enInputSourceType=23 WHERE _id=0;
DROP TABLE IF EXISTS "tbl_ThreeDVideoRouterSetting";
CREATE TABLE [tbl_ThreeDVideoRouterSetting] (
[e3DType] INTEGER  PRIMARY KEY NOT NULL,
[eScalerInput] INTEGER  NULL,
[eScalerOutput] INTEGER  NULL,
[eUrsaInput] INTEGER  NULL,
[ePanelInput] INTEGER  NULL
);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(0,0,0,0,0);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(1,1,3,0,3);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(2,2,3,0,3);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(3,3,3,0,3);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(4,4,3,0,3);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(5,5,3,0,3);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(6,2,3,0,3);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(7,7,3,0,3);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(8,8,3,0,3);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(9,9,9,0,0);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(10,2,5,0,5);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(11,11,3,0,0);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(12,12,12,12,0);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(13,0,0,0,0);
INSERT INTO "tbl_ThreeDVideoRouterSetting" VALUES(14,0,0,0,0);
DROP TABLE IF EXISTS "tbl_3DTo2DVideoRouterSetting";
CREATE TABLE [tbl_3DTo2DVideoRouterSetting] (
[e3DType] INTEGER  PRIMARY KEY NOT NULL,
[eScalerInput] INTEGER  NULL,
[eScalerOutput] INTEGER  NULL,
[eUrsaInput] INTEGER  NULL,
[ePanelInput] INTEGER  NULL
);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(0,0,0,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(1,1,13,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(2,2,13,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(3,3,13,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(4,4,13,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(5,5,13,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(6,6,13,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(7,7,13,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(8,8,13,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(9,0,0,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(10,0,0,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(11,11,13,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(12,0,0,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(13,0,0,0,0);
INSERT INTO "tbl_3DTo2DVideoRouterSetting" VALUES(14,0,0,0,0);
DROP TABLE IF EXISTS "tbl_4K2K3DVideoRouterSetting";
CREATE TABLE [tbl_4K2K3DVideoRouterSetting] (
[e3DType] INTEGER  PRIMARY KEY NOT NULL,
[eScalerInput] INTEGER  NULL,
[eScalerOutput] INTEGER  NULL,
[eUrsaInput] INTEGER  NULL,
[ePanelInput] INTEGER  NULL
);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(0,0,0,0,0);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(1,1,3,0,3);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(2,2,3,0,3);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(3,3,3,0,3);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(4,4,3,0,3);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(5,5,3,0,3);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(6,6,3,0,3);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(7,7,3,0,3);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(8,8,3,0,3);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(9,0,0,0,0);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(10,0,0,0,0);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(11,11,13,0,0);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(12,0,0,0,0);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(13,0,0,0,0);
INSERT INTO "tbl_4K2K3DVideoRouterSetting" VALUES(14,0,0,0,0);
DROP TABLE IF EXISTS "tbl_4K2K60Hz3DVideoRouterSetting";
CREATE TABLE [tbl_4K2K60Hz3DVideoRouterSetting] (
[e3DType] INTEGER  PRIMARY KEY NOT NULL,
[eScalerInput] INTEGER  NULL,
[eScalerOutput] INTEGER  NULL,
[eUrsaInput] INTEGER  NULL,
[ePanelInput] INTEGER  NULL
);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(0,0,0,0,0);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(1,1,3,0,3);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(2,2,3,0,3);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(3,3,3,0,3);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(4,4,3,0,3);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(5,5,3,0,3);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(6,6,3,0,3);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(7,7,3,0,3);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(8,8,3,0,3);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(9,0,0,0,0);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(10,0,0,0,0);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(11,11,13,0,0);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(12,0,0,0,0);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(13,0,0,0,0);
INSERT INTO "tbl_4K2K60Hz3DVideoRouterSetting" VALUES(14,0,0,0,0);