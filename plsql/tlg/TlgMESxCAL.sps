CREATE OR REPLACE PACKAGE TlgMESxCAL
AS
-- ===========================================================================
-- PACKAGE:     PESxL2
-- 
-- DESCRIPTION: TAM (Telegram Access Model) Library
-- 
-- HISTORY:     Generated on Thu Nov 07 17:04:53 CST 2013
-- 
-- ===========================================================================

-- Constants for telegram types
TLG_HeaderTlg                    CONSTANT tc_util.TTlgType := 'HeaderTlg';
LEN_HeaderTlg                    CONSTANT INTEGER            := 69;
TLG_ReqLineSeqCAL2MES            CONSTANT tc_util.TTlgType := 'ReqLineSeqCAL2MES';
LEN_ReqLineSeqCAL2MES            CONSTANT INTEGER            := 698;
TLG_ReqProcDataCAL2MES           CONSTANT tc_util.TTlgType := 'ReqProcDataCAL2MES';
LEN_ReqProcDataCAL2MES           CONSTANT INTEGER            := 718;
TLG_SampleReportCAL2MES          CONSTANT tc_util.TTlgType := 'SampleReportCAL2MES';
LEN_SampleReportCAL2MES          CONSTANT INTEGER            := 161;
TLG_ReqRollDataCAL2MES           CONSTANT tc_util.TTlgType := 'ReqRollDataCAL2MES';
LEN_ReqRollDataCAL2MES           CONSTANT INTEGER            := 97;
TLG_RollDataMES2CAL              CONSTANT tc_util.TTlgType := 'RollDataMES2CAL';
LEN_RollDataMES2CAL              CONSTANT INTEGER            := 295;
TLG_LinSeqMES2CAL                CONSTANT tc_util.TTlgType := 'LinSeqMES2CAL';
LEN_LinSeqMES2CAL                CONSTANT INTEGER            := 147;
TLG_LineEntryCAL2MES             CONSTANT tc_util.TTlgType := 'LineEntryCAL2MES';
LEN_LineEntryCAL2MES             CONSTANT INTEGER            := 136;
TLG_RemoveCoilCAL2MES            CONSTANT tc_util.TTlgType := 'RemoveCoilCAL2MES';
LEN_RemoveCoilCAL2MES            CONSTANT INTEGER            := 186;
TLG_ChargingCAL2MES              CONSTANT tc_util.TTlgType := 'ChargingCAL2MES';
LEN_ChargingCAL2MES              CONSTANT INTEGER            := 139;
TLG_DisplaceCAL2MES              CONSTANT tc_util.TTlgType := 'DisplaceCAL2MES';
LEN_DisplaceCAL2MES              CONSTANT INTEGER            := 291;
TLG_ShiftConsumeCAL2MES          CONSTANT tc_util.TTlgType := 'ShiftConsumeCAL2MES';
LEN_ShiftConsumeCAL2MES          CONSTANT INTEGER            := 310;
TLG_RollChangeCAL2MES            CONSTANT tc_util.TTlgType := 'RollChangeCAL2MES';
LEN_RollChangeCAL2MES            CONSTANT INTEGER            := 289;
TLG_ProdReportCAL2MES            CONSTANT tc_util.TTlgType := 'ProdReportCAL2MES';
LEN_ProdReportCAL2MES            CONSTANT INTEGER            := 1841;
TLG_DelayReportCAL2MES           CONSTANT tc_util.TTlgType := 'DelayReportCAL2MES';
LEN_DelayReportCAL2MES           CONSTANT INTEGER            := 223;
TLG_StockImageCAL2MES            CONSTANT tc_util.TTlgType := 'StockImageCAL2MES';
LEN_StockImageCAL2MES            CONSTANT INTEGER            := 162;
TLG_PingCAL2MES                  CONSTANT tc_util.TTlgType := 'PingCAL2MES';
LEN_PingCAL2MES                  CONSTANT INTEGER            := 69;
TLG_PingAckCAL2MES               CONSTANT tc_util.TTlgType := 'PingAckCAL2MES';
LEN_PingAckCAL2MES               CONSTANT INTEGER            := 79;
TLG_ProcDataAckCAL2MES           CONSTANT tc_util.TTlgType := 'ProcDataAckCAL2MES';
LEN_ProcDataAckCAL2MES           CONSTANT INTEGER            := 172;
TLG_LineSeqAckCAL2MES            CONSTANT tc_util.TTlgType := 'LineSeqAckCAL2MES';
LEN_LineSeqAckCAL2MES            CONSTANT INTEGER            := 172;
TLG_ProcessDataMES2CAL           CONSTANT tc_util.TTlgType := 'ProcessDataMES2CAL';
LEN_ProcessDataMES2CAL           CONSTANT INTEGER            := 804;
TLG_ReqStImageMES2CAL            CONSTANT tc_util.TTlgType := 'ReqStImageMES2CAL';
LEN_ReqStImageMES2CAL            CONSTANT INTEGER            := 120;
TLG_PingMES2CAL                  CONSTANT tc_util.TTlgType := 'PingMES2CAL';
LEN_PingMES2CAL                  CONSTANT INTEGER            := 69;
TLG_PingAckMES2CAL               CONSTANT tc_util.TTlgType := 'PingAckMES2CAL';
LEN_PingAckMES2CAL               CONSTANT INTEGER            := 79;
TLG_GeneralAckMES2CAL            CONSTANT tc_util.TTlgType := 'GeneralAckMES2CAL';
LEN_GeneralAckMES2CAL            CONSTANT INTEGER            := 92;

vgBuf_ tc_CSVBuf.TBuffer;
-- user type: TypeTimeStamp
TYPE TTypeTimeStamp IS RECORD
(
  -- Original name: TimeStamp
  vTimeStamp VARCHAR2(14)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeTimeStamp,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeTimeStamp,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeTimeStamp,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeTimeStamp,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeProcess
TYPE TTypeProcess IS RECORD
(
  ProcessId VARCHAR2(100),
  ProcessPhase VARCHAR2(100)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeProcess,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeProcess,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeProcess,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeProcess,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeHeader
TYPE TTypeHeader IS RECORD
(
  TelegramType VARCHAR2(20),
  TelegramLength VARCHAR2(6),
  Sender VARCHAR2(8),
  Receiver VARCHAR2(8),
  TelegramSeqNo VARCHAR2(10),
  -- Original name: TimeStamp
  vTimeStamp TTypeTimeStamp,
  AckReq VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeHeader,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeHeader,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeHeader,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeHeader,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeMatId
TYPE TTypeMatId IS RECORD
(
  LocalId VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeMatId,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeMatId,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeMatId,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeMatId,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeParameterList
TYPE TTypeParameterList IS RECORD
(
  ParameterName VARCHAR2(40),
  ParameterValueString VARCHAR2(512),
  ParameterValueNumber NUMBER,
  ParameterDate TTypeTimeStamp,
  UnitOfMeasurement VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeParameterList,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeParameterList,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeParameterList,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeParameterList,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeMatId2
TYPE TTypeMatId2 IS RECORD
(
  LocalId VARCHAR2(20),
  InternalId VARCHAR2(40)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeMatId2,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeMatId2,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeMatId2,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeMatId2,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeInputMatCoord
TYPE TTypeInputMatCoord IS RECORD
(
  OutputMatStartX NUMBER,
  OutputMatEndX NUMBER,
  OutputMatStartY NUMBER,
  OutputMatEndY NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeInputMatCoord,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeInputMatCoord,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeInputMatCoord,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeInputMatCoord,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeLocation
TYPE TTypeLocation IS RECORD
(
  Field VARCHAR2(20),
  Row VARCHAR2(10),
  Slot VARCHAR2(10),
  Layer INT
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeLocation,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeLocation,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeLocation,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeLocation,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeDefectList
TYPE TTypeDefectList IS RECORD
(
  DefectCode VARCHAR2(10),
  DefectSeverity VARCHAR2(1),
  DefectLengthStartPos NUMBER,
  DefectLength NUMBER,
  DefectSide NUMBER,
  DefectPosition NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeDefectList,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeDefectList,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeDefectList,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeDefectList,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeRollSet
TYPE TTypeRollSet IS RECORD
(
  RollID VARCHAR2(20),
  ROLL_DIAMETER NUMBER,
  ROUGHNESS NUMBER,
  CROWN NUMBER,
  HARDNESS NUMBER,
  SHIM NUMBER,
  ROLLED_LENGTH NUMBER,
  ROLLED_TONS NUMBER,
  Status VARCHAR2(80)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeRollSet,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeRollSet,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeRollSet,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeRollSet,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeInputMatFPDO
TYPE TTypeInputMatFPDO IS RECORD
(
  MatId TTypeMatId2,
  FlagConsumed VARCHAR2(1),
  UsageOfInput VARCHAR2(10),
  STEELGRADE VARCHAR2(20),
  LENGTH NUMBER,
  LENGTHOFFSET NUMBER,
  WIDTH NUMBER,
  WIDTHOFFSET NUMBER,
  WEIGHT NUMBER,
  SCRAPCODE VARCHAR2(10),
  REASONCODE VARCHAR2(5),
  WINDINGSENSEENTRY VARCHAR2(1)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeInputMatFPDO,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeInputMatFPDO,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeInputMatFPDO,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeInputMatFPDO,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeRollValue
TYPE TTypeRollValue IS RECORD
(
  RollID VARCHAR2(20),
  RollPosition VARCHAR2(1),
  ROLL_DIAMETER NUMBER,
  ROUGHNESS NUMBER,
  MOUNT_TIME VARCHAR2(14),
  DISMOUNT_TIME VARCHAR2(14),
  ROLLED_LENGTH NUMBER,
  ROLLED_TONS NUMBER,
  REASON_CODE VARCHAR2(50)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeRollValue,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeRollValue,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeRollValue,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeRollValue,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeInputMat
TYPE TTypeDefectListArr IS TABLE OF TTypeDefectList INDEX BY BINARY_INTEGER;
TYPE TTypeInputMat IS RECORD
(
  MatId TTypeMatId2,
  FlagConsumed VARCHAR2(1),
  UsageOfInput VARCHAR2(10),
  STEELGRADE VARCHAR2(20),
  SLEEVE_CODE NUMBER,
  PRELINE VARCHAR2(10),
  NEXTLINE VARCHAR2(10),
  LENGTH NUMBER,
  WIDTH NUMBER,
  THICKNESS NUMBER,
  WEIGHT NUMBER,
  INNERDIAMETER NUMBER,
  OUTERDIAMETER NUMBER,
  DUMMYCOIL NUMBER,
  REPAIRCOIL NUMBER,
  WINDINGSENSEENTRY VARCHAR2(1),
  CountInputDefects NUMBER,
  InputDefectList TTypeDefectListArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeInputMat,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeInputMat,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeInputMat,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeInputMat,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeOutputMatTarget
TYPE TTypeInputMatCoordArr IS TABLE OF TTypeInputMatCoord INDEX BY BINARY_INTEGER;
TYPE TTypeOutputMatTarget IS RECORD
(
  MatId TTypeMatId2,
  LENGTH NUMBER,
  THICKNESS NUMBER,
  WIDTH NUMBER,
  WEIGHT NUMBER,
  INNERDIAMETER NUMBER,
  OUTERDIAMETER NUMBER,
  CountInputMatRelation NUMBER,
  MatRelationList TTypeInputMatCoordArr,
  UsageOfInput VARCHAR2(10),
  CutSection VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeOutputMatTarget,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeOutputMatTarget,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeOutputMatTarget,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeOutputMatTarget,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeOutputMat
TYPE TTypeOutputMat IS RECORD
(
  MatId TTypeMatId,
  KindOfOutput VARCHAR2(10),
  ProdStart TTypeTimeStamp,
  ProdEnd TTypeTimeStamp,
  ProdDuration NUMBER,
  SHIFT_ID VARCHAR2(1),
  CREW_ID VARCHAR2(1),
  Dummy VARCHAR2(1),
  STEELGRADE VARCHAR2(20),
  LENGTH NUMBER,
  LENGTHVALUEKIND VARCHAR2(1),
  THICKNESS NUMBER,
  WIDTH NUMBER,
  WIDTHVALUEKIND VARCHAR2(1),
  WEIGHT NUMBER,
  WEIGHTVALUEKIND VARCHAR2(1),
  WINDINGSENSEEXIT VARCHAR2(1),
  FLAGBLOCK VARCHAR2(1),
  BLOCKREASON VARCHAR2(5),
  QUALCODE VARCHAR2(10),
  QUALREASON VARCHAR2(5),
  INNERDIAMETER NUMBER,
  OUTERDIAMETER NUMBER,
  Entry_Speed NUMBER,
  F_Entry_Speed NUMBER,
  SPM_Speed NUMBER,
  Exit_Speed NUMBER,
  Tension_PayOffReel NUMBER,
  Tension_EntryLooper NUMBER,
  Tension_CleaningSection NUMBER,
  Tension_FuranceEntry NUMBER,
  Tension_HeatingSection NUMBER,
  Tension_SoakingSection NUMBER,
  Tension_JetCooSection NUMBER,
  Tension_OverEdge NUMBER,
  Tension_CoolingTower NUMBER,
  Tension_InterLooper NUMBER,
  Tension_SPMEntry NUMBER,
  Tension_SPMExit NUMBER,
  Tension_tensionleveller NUMBER,
  Tension_Coater NUMBER,
  Tension_ExitLooper NUMBER,
  Tension_SideTrimmer NUMBER,
  Tension_InspectionRoom NUMBER,
  Tension_tensionreeel NUMBER,
  Temper_PreCleaning NUMBER,
  Conduct_PreCleaning NUMBER,
  Temper_electricalcleaning NUMBER,
  Conduct_electricalcleaning NUMBER,
  Density_electricalcleaning NUMBER,
  Temper_Rinse1 NUMBER,
  Conduct_Rinse1 NUMBER,
  Temper_Rinse2 NUMBER,
  Conduct_Rinse2 NUMBER,
  Temper_Rinse3 NUMBER,
  Conduct_Rinse3 NUMBER,
  Temper_Dryer NUMBER,
  Strip_TemperPreSection NUMBER,
  Strip_TemperHeatingSection NUMBER,
  Strip_TemperSoakingSection NUMBER,
  Strip_TemperSlowCooSection NUMBER,
  Strip_TemperRapidCooSection NUMBER,
  Strip_TemperExit NUMBER,
  Strip_TemperZincPot NUMBER,
  Zone_TemperPreheatSection NUMBER,
  Zone_TemperHeatingSection NUMBER,
  Zone_TemperSoakingSection NUMBER,
  Zone_TemperSlowCooSection NUMBER,
  Zone_TemperRapidCooSection NUMBER,
  Zone_TemperExit NUMBER,
  O2_PreheatingSection NUMBER,
  H2_PreheatingSection NUMBER,
  Dew_PreheatingSection NUMBER,
  O2_HeatingSection NUMBER,
  H2_HeatingSection NUMBER,
  Dew_HeatingSection NUMBER,
  O2_SoakingSection NUMBER,
  H2_SoakingSection NUMBER,
  Dew_SoakingSection NUMBER,
  O2_CoolingSection NUMBER,
  H2_CoolingSection NUMBER,
  Dew_SlowCooSection NUMBER,
  O2_RapCooSection NUMBER,
  H2_RapCooSection NUMBER,
  DewPoint_RapCooSection NUMBER,
  O2_ExitSection NUMBER,
  H2_ExitSection NUMBER,
  DewPoint_ExitSection NUMBER,
  Galvaniz_CoatType NUMBER,
  Galvaniz_CoatWeiTopSetpoint NUMBER,
  Galvaniz_CoatWeiBotSetpoint NUMBER,
  Galvaniz_CoatWeiTopActual NUMBER,
  Galvaniz_CoatWeiBotActual NUMBER,
  Galvaniz_CoatingThickness NUMBER,
  Pressure_AirUpperSide NUMBER,
  Pressure_AirLowSide NUMBER,
  AirKnife_HoAdjUpperSide NUMBER,
  AirKnife_HoAdjLowSide NUMBER,
  Distance_AirKnife2AirKnife NUMBER,
  Zinc_LevelActual NUMBER,
  Alloy_Thickness NUMBER,
  SkinPass_Actualmode NUMBER,
  SkinPass_ElongSetpoint NUMBER,
  SkinPass_ElongActual NUMBER,
  SkinPass_RollForce NUMBER,
  SkinPass_BendingForce NUMBER,
  SkinPass_DiffForce NUMBER,
  SkinPass_tilting NUMBER,
  SkinPass_AntiCrimpRollEntry NUMBER,
  SkinPass_AntiCrimpingRolExit NUMBER,
  Coater_ActualMode NUMBER,
  Pressure_CoaterTopOperation NUMBER,
  Pressure_CoaterTopDrive NUMBER,
  Pressure_CoaterBotOperation NUMBER,
  Pressure_CoaterBotDrive NUMBER,
  Speed_CoaterTopAppRoll NUMBER,
  Speed_CoaterBotBackupRoll NUMBER,
  Tension_LevelActMode NUMBER,
  Tension_LevelElongSetpoint NUMBER,
  Tension_LevelElongActual NUMBER,
  Tension_LevelC1Insertiondepth NUMBER,
  Tension_LevelC2Insertiondepth NUMBER,
  Tension_LevelC3Insertiondepth NUMBER,
  Oil_ActualMode NUMBER,
  Oil_TopActual NUMBER,
  Oil_BottomActual NUMBER,
  Marking_ModeActual NUMBER,
  Side_TrimmerBadGap NUMBER,
  Side_TrimmerBadPenetration NUMBER,
  Side_TrimmerKnifeGapChop NUMBER,
  Coil_WidthActual NUMBER,
  Coil_ThicknessActual NUMBER,
  Oil_TopSetpoint NUMBER,
  Oil_BottomSetpoint NUMBER,
  Side_TrimmerMode NUMBER,
  CountOutputDefects NUMBER,
  OutputDefectList TTypeDefectListArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeOutputMat,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeOutputMat,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeOutputMat,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeOutputMat,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeImageList
TYPE TTypeImageList IS RECORD
(
  MatId TTypeMatId
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeImageList,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeImageList,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeImageList,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeImageList,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeLocationList
TYPE TTypeImageListArr IS TABLE OF TTypeImageList INDEX BY BINARY_INTEGER;
TYPE TTypeLocationList IS RECORD
(
  Location TTypeLocation,
  CountImage NUMBER,
  ImageList TTypeImageListArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeLocationList,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeLocationList,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeLocationList,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeLocationList,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeProcessInstructions
TYPE TTypeOutputMatTargetArr IS TABLE OF TTypeOutputMatTarget INDEX BY BINARY_INTEGER;
TYPE TTypeProcessInstructions IS RECORD
(
  InputMat TTypeInputMat,
  CountOutputMat NUMBER,
  OutputMatList TTypeOutputMatTargetArr,
  PO_NUM VARCHAR2(20),
  HEAT_CYCLE VARCHAR2(10),
  SORTING_GRADE VARCHAR2(10),
  LINE_SPEED_MAX VARCHAR2(10),
  PROCESS_CODE VARCHAR2(10),
  OXYDATION VARCHAR2(10),
  PRIORITY VARCHAR2(10),
  PROCESSED VARCHAR2(10),
  MOBIL_COOLING NUMBER,
  GALV_COAT_TOP NUMBER,
  GALV_COAT_TOP_MAX NUMBER,
  GALV_COAT_TOP_MIN NUMBER,
  GALV_THICK_TOP NUMBER,
  GALV_COAT_BOT NUMBER,
  GALV_COAT_BOT_MAX NUMBER,
  GALV_COAT_BOT_MIN NUMBER,
  GALV_THICK_BOT NUMBER,
  GALV_COAT_CODE VARCHAR2(4),
  GALV_COAT_TYPE NUMBER,
  AL_PERCENTAGE NUMBER,
  SPM_MODE NUMBER,
  SPM_WET_SYSTEM NUMBER,
  SPM_ELONGATION NUMBER,
  SPM_ELONGATIONMAX NUMBER,
  SPM_ELONGATIONMIN NUMBER,
  SPM_YIELD_POINT NUMBER,
  TLEV_MODE NUMBER,
  TLEV_ELONGATION NUMBER,
  TLEV_ELONGATIONMAX NUMBER,
  TLEV_ELONGATIONMIN NUMBER,
  CR_MODE NUMBER,
  CR_PRODUCT_TYPE VARCHAR2(2),
  CR_COAT_TOP_PP NUMBER,
  CR_COAT_TOP_AFP NUMBER,
  ST_MODE NUMBER,
  WIDTH_EXIT NUMBER,
  THICKNESS_EXIT NUMBER,
  THICKNESS_EXIT_MIN NUMBER,
  THICKNESS_EXIT_MAX NUMBER,
  WIDTH_EXIT_MIN NUMBER,
  WIDTH_EXIT_MAX NUMBER,
  OIL_MODE NUMBER,
  OIL_TYPE NUMBER,
  OIL_AMOUNT_TOP NUMBER,
  OIL_AMOUNT_BOT NUMBER,
  SAMPLE_HEAD NUMBER,
  SAMPLE_MIDDLE NUMBER,
  SAMPLE_TAIL NUMBER,
  STRAP_CNT NUMBER,
  STRAP_TYPE NUMBER,
  PCOIL_DIAM_INSIDE NUMBER,
  WINDINGSENSEEXIT VARCHAR2(1),
  SLEEVE_CODE_OUT NUMBER,
  PROD_STEELGRADE VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TTypeProcessInstructions,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeProcessInstructions,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeProcessInstructions,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeProcessInstructions,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: HeaderTlg
TYPE THeaderTlg IS RECORD
(
  Header TTypeHeader
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT THeaderTlg,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN THeaderTlg,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT THeaderTlg,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN THeaderTlg,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ReqLineSeqCAL2MES
TYPE TReqLineSeqCAL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  Reqtype VARCHAR2(3),
  ReqCategory VARCHAR2(20),
  ReqKey VARCHAR2(40),
  SubLine VARCHAR2(10),
  EventCode VARCHAR2(20),
  Remark VARCHAR2(512)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TReqLineSeqCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqLineSeqCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqLineSeqCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqLineSeqCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ReqProcDataCAL2MES
TYPE TReqProcDataCAL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  Reqtype VARCHAR2(3),
  ReqCategory VARCHAR2(20),
  ReqKey VARCHAR2(40),
  MatId TTypeMatId,
  SubLine VARCHAR2(10),
  EventCode VARCHAR2(20),
  Remark VARCHAR2(512)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TReqProcDataCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqProcDataCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqProcDataCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqProcDataCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: SampleReportCAL2MES
TYPE TSampleReportCAL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  MatId TTypeMatId,
  SAMPLEID VARCHAR2(20),
  LENGTH NUMBER,
  LENGTHVALUEKIND VARCHAR2(1),
  WEIGHT NUMBER,
  WEIGHTVALUEKIND VARCHAR2(1),
  SAMPLEAREA VARCHAR2(1),
  SAMPLEPOSITION VARCHAR2(1)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TSampleReportCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TSampleReportCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TSampleReportCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TSampleReportCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ReqRollDataCAL2MES
TYPE TReqRollDataCAL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  Stand_No NUMBER,
  RollType VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TReqRollDataCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqRollDataCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqRollDataCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqRollDataCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: RollDataMES2CAL
TYPE TTypeRollSetArr IS TABLE OF TTypeRollSet INDEX BY BINARY_INTEGER;
TYPE TRollDataMES2CAL IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  EventCode VARCHAR2(20),
  LineId VARCHAR2(10),
  STAND_NO NUMBER,
  RollType VARCHAR2(3),
  CountRoll NUMBER,
  RollSetList TTypeRollSetArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TRollDataMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRollDataMES2CAL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TRollDataMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TRollDataMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: LinSeqMES2CAL
TYPE TTypeMatIdArr IS TABLE OF TTypeMatId INDEX BY BINARY_INTEGER;
TYPE TLinSeqMES2CAL IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  EventCode VARCHAR2(10),
  LineId VARCHAR2(10),
  LineSequenceId VARCHAR2(20),
  CountMatId NUMBER,
  MatId TTypeMatIdArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TLinSeqMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TLinSeqMES2CAL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TLinSeqMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TLinSeqMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: LineEntryCAL2MES
TYPE TLineEntryCAL2MES IS RECORD
(
  Header TTypeHeader,
  Eventmode VARCHAR2(3),
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  MatId TTypeMatId,
  EventCode VARCHAR2(10),
  SubLine VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TLineEntryCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TLineEntryCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TLineEntryCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TLineEntryCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: RemoveCoilCAL2MES
TYPE TRemoveCoilCAL2MES IS RECORD
(
  Header TTypeHeader,
  Eventmode VARCHAR2(3),
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  MatId TTypeMatId,
  EventCode VARCHAR2(10),
  SubLine VARCHAR2(10),
  Remove_Reason VARCHAR2(50)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TRemoveCoilCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRemoveCoilCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TRemoveCoilCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TRemoveCoilCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ChargingCAL2MES
TYPE TChargingCAL2MES IS RECORD
(
  Header TTypeHeader,
  Eventmode VARCHAR2(3),
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  MatId TTypeMatId,
  EventCode VARCHAR2(10),
  SubLine VARCHAR2(10),
  Shift_ID VARCHAR2(1),
  Crew_ID VARCHAR2(1),
  WINDINGSENSEENTRY VARCHAR2(1)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TChargingCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TChargingCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TChargingCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TChargingCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: DisplaceCAL2MES
TYPE TDisplaceCAL2MES IS RECORD
(
  Header TTypeHeader,
  Eventmode VARCHAR2(3),
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  MatId TTypeMatId,
  EventCode VARCHAR2(10),
  SubLine VARCHAR2(10),
  Shift_ID VARCHAR2(1),
  Crew_ID VARCHAR2(1),
  CompleteCoil VARCHAR2(1),
  LocalId VARCHAR2(40),
  Length NUMBER,
  LengthValueKind VARCHAR2(1),
  LengthOffSet NUMBER,
  DisplaceReason VARCHAR2(50),
  WEIGHT NUMBER,
  WEIGHTVALUEKIND VARCHAR2(1),
  InnerDiameter NUMBER,
  OuterDiameter NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TDisplaceCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TDisplaceCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TDisplaceCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TDisplaceCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ShiftConsumeCAL2MES
TYPE TShiftConsumeCAL2MES IS RECORD
(
  Header TTypeHeader,
  Eventmode VARCHAR2(3),
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  MatId TTypeMatId,
  EventCode VARCHAR2(10),
  SubLine VARCHAR2(10),
  SHIFT_ID VARCHAR2(1),
  CREW_ID VARCHAR2(1),
  StartTime TTypeTimeStamp,
  EndTime TTypeTimeStamp,
  Power NUMBER,
  Demin_Water NUMBER,
  Industry_Water NUMBER,
  Steam NUMBER,
  Instrument_Air NUMBER,
  Compressed_Air NUMBER,
  Natural_Gas NUMBER,
  N2 NUMBER,
  H2 NUMBER,
  Spare1 NUMBER,
  Spare2 NUMBER,
  Spare3 NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TShiftConsumeCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TShiftConsumeCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TShiftConsumeCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TShiftConsumeCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: RollChangeCAL2MES
TYPE TTypeRollValueArr IS TABLE OF TTypeRollValue INDEX BY BINARY_INTEGER;
TYPE TRollChangeCAL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  EventCode VARCHAR2(20),
  SHIFT_ID VARCHAR2(1),
  CREW_ID VARCHAR2(1),
  LineId VARCHAR2(10),
  STAND_NO NUMBER,
  RollType VARCHAR2(32),
  CountRoll NUMBER,
  RollValueList TTypeRollValueArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TRollChangeCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRollChangeCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TRollChangeCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TRollChangeCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ProdReportCAL2MES
TYPE TTypeInputMatFPDOArr IS TABLE OF TTypeInputMatFPDO INDEX BY BINARY_INTEGER;
TYPE TTypeOutputMatArr IS TABLE OF TTypeOutputMat INDEX BY BINARY_INTEGER;
TYPE TProdReportCAL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  ProdCode VARCHAR2(10),
  CountInputMat NUMBER,
  InputMat TTypeInputMatFPDOArr,
  CountOutputMat NUMBER,
  OutputMat TTypeOutputMatArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TProdReportCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TProdReportCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TProdReportCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TProdReportCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: DelayReportCAL2MES
TYPE TDelayReportCAL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  DelayCode1 VARCHAR2(20),
  DelayCode2 VARCHAR2(20),
  DelayStart TTypeTimeStamp,
  DelayEnd TTypeTimeStamp,
  SHIFT_ID VARCHAR2(1),
  CREW_ID VARCHAR2(1),
  INFO_TEXT VARCHAR2(60)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TDelayReportCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TDelayReportCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TDelayReportCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TDelayReportCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: StockImageCAL2MES
TYPE TTypeLocationListArr IS TABLE OF TTypeLocationList INDEX BY BINARY_INTEGER;
TYPE TStockImageCAL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  CountLocation NUMBER,
  LocationList TTypeLocationListArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TStockImageCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TStockImageCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TStockImageCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TStockImageCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingCAL2MES
TYPE TPingCAL2MES IS RECORD
(
  Header TTypeHeader
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TPingCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingAckCAL2MES
TYPE TPingAckCAL2MES IS RECORD
(
  Header TTypeHeader,
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TPingAckCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingAckCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingAckCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingAckCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ProcDataAckCAL2MES
TYPE TProcDataAckCAL2MES IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  InfoCode VARCHAR2(10),
  InfoText VARCHAR2(80),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TProcDataAckCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TProcDataAckCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TProcDataAckCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TProcDataAckCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: LineSeqAckCAL2MES
TYPE TLineSeqAckCAL2MES IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  InfoCode VARCHAR2(10),
  InfoText VARCHAR2(80),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TLineSeqAckCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TLineSeqAckCAL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TLineSeqAckCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TLineSeqAckCAL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ProcessDataMES2CAL
TYPE TTypeProcessInstructionsArr IS TABLE OF TTypeProcessInstructions INDEX BY BINARY_INTEGER;
TYPE TProcessDataMES2CAL IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  EventCode VARCHAR2(10),
  LineId VARCHAR2(10),
  LineSequenceId VARCHAR2(20),
  CountProcessInstructions NUMBER,
  ProcessInstructions TTypeProcessInstructionsArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TProcessDataMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TProcessDataMES2CAL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TProcessDataMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TProcessDataMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ReqStImageMES2CAL
TYPE TReqStImageMES2CAL IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  LocationScope TTypeLocation
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TReqStImageMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqStImageMES2CAL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqStImageMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqStImageMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingMES2CAL
TYPE TPingMES2CAL IS RECORD
(
  Header TTypeHeader
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TPingMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingMES2CAL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingAckMES2CAL
TYPE TPingAckMES2CAL IS RECORD
(
  Header TTypeHeader,
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TPingAckMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingAckMES2CAL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingAckMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingAckMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: GeneralAckMES2CAL
TYPE TGeneralAckMES2CAL IS RECORD
(
  Header TTypeHeader,
  CoilID VARCHAR2(20),
  AckState VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TGeneralAckMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TGeneralAckMES2CAL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TGeneralAckMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TGeneralAckMES2CAL,
  pi_path IN VARCHAR2 :=''
)
;

END;
/
show errors
