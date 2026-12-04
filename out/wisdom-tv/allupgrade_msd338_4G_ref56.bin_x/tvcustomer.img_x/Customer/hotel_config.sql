BEGIN TRANSACTION;
CREATE TABLE [tbl_HotelConfig] (
[_id] INTEGER  PRIMARY KEY NOT NULL,
[bHotelModeState] INTEGER  NULL,
[bKeyPadLockEn] INTEGER  NULL,
[bChannelLockEn] INTEGER  NULL,
[bFakeShutdown] INTEGER  NULL,
[u8MaxVol] INTEGER  NULL,
[bPowerOnVolEn] INTEGER  NULL,
[u8PowerOnVol] INTEGER  NULL,
[bPowerOnChannelEn] INTEGER  NULL,
[u32PowerOnChannelTvApiId] INTEGER  NULL,
[u32PowerOnChannelId] INTEGER  NULL,
[u8PowerOnChannelType] INTEGER  NULL,
[bPowerOnSourceEn] INTEGER  NULL,
[u8PowerOnSourceId] INTEGER  NULL,
[strLockedSource] INTEGER  NULL,
[bFilterApk] INTEGER  NULL,
[bResetUserSettingDb] INTEGER  NULL,
[enInputSourceType_backup] INTEGER  NULL,
[enLastTVInputSourceType_backup] INTEGER  NULL,
[Volume_backup] INTEGER  NULL,
[bAcMode_justForImport] INTEGER  NULL,
[bNoSignalDown_justForImport] INTEGER  NULL,
[bMenuKeyLockEn] INTEGER  NULL,
[bMenuPictureLockEn] INTEGER  NULL,
[bMenuSoundLockEn] INTEGER  NULL,
[bMenuLockLockEn] INTEGER  NULL,
[bMenuTimeLockEn] INTEGER  NULL,
[bMenuSettingLockEn] INTEGER  NULL
);
INSERT INTO tbl_HotelConfig VALUES(0,0,0,0,0,100,0,0,0,0,0,0,0,1,"LOCKED:",0,0,0,1,35,"AC_POWER_MODE_STANDBY",0,0,0,0,0,0,0);
COMMIT;
