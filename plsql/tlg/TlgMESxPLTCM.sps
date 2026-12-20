CREATE OR REPLACE PACKAGE TlgMESxPLTCM
AS
-- ===========================================================================
-- PACKAGE:     TlgMESxPLTCM
-- 
-- DESCRIPTION: TAM (Telegram Access Model) Library
-- 
-- HISTORY:     Generated on Thu Oct 24 13:04:16 CST 2013
-- 
-- ===========================================================================

-- Constants for telegram types
TLG_ReqPDIPLTCM2MES              CONSTANT tc_util.TTlgType := 'ReqPDIPLTCM2MES';
LEN_ReqPDIPLTCM2MES              CONSTANT INTEGER            := 101;
TLG_ReqSeqPLTCM2MES              CONSTANT tc_util.TTlgType := 'ReqSeqPLTCM2MES';
LEN_ReqSeqPLTCM2MES              CONSTANT INTEGER            := 91;
TLG_HeaderTlg                    CONSTANT tc_util.TTlgType := 'HeaderTlg';
LEN_HeaderTlg                    CONSTANT INTEGER            := 61;
TLG_ProRepPLTCM2MES              CONSTANT tc_util.TTlgType := 'ProRepPLTCM2MES';
LEN_ProRepPLTCM2MES              CONSTANT INTEGER            := 713;
TLG_ReqRolPLTCM2MES              CONSTANT tc_util.TTlgType := 'ReqRolPLTCM2MES';
LEN_ReqRolPLTCM2MES              CONSTANT INTEGER            := 95;
TLG_LinEntPLTCM2MES              CONSTANT tc_util.TTlgType := 'LinEntPLTCM2MES';
LEN_LinEntPLTCM2MES              CONSTANT INTEGER            := 96;
TLG_LabResMES2PLTCM              CONSTANT tc_util.TTlgType := 'LabResMES2PLTCM';
LEN_LabResMES2PLTCM              CONSTANT INTEGER            := 130;
TLG_HeaChkMES2PLTCM              CONSTANT tc_util.TTlgType := 'HeaChkMES2PLTCM';
LEN_HeaChkMES2PLTCM              CONSTANT INTEGER            := 61;
TLG_AckLENMES2PLTCM              CONSTANT tc_util.TTlgType := 'AckLENMES2PLTCM';
LEN_AckLENMES2PLTCM              CONSTANT INTEGER            := 74;
TLG_AckRmCMES2PLTCM              CONSTANT tc_util.TTlgType := 'AckRmCMES2PLTCM';
LEN_AckRmCMES2PLTCM              CONSTANT INTEGER            := 74;
TLG_AckChaMES2PLTCM              CONSTANT tc_util.TTlgType := 'AckChaMES2PLTCM';
LEN_AckChaMES2PLTCM              CONSTANT INTEGER            := 74;
TLG_AckDisMES2PLTCM              CONSTANT tc_util.TTlgType := 'AckDisMES2PLTCM';
LEN_AckDisMES2PLTCM              CONSTANT INTEGER            := 74;
TLG_AckIISMES2PLTCM              CONSTANT tc_util.TTlgType := 'AckIISMES2PLTCM';
LEN_AckIISMES2PLTCM              CONSTANT INTEGER            := 74;
TLG_ChargePLTCM2MES              CONSTANT tc_util.TTlgType := 'ChargePLTCM2MES';
LEN_ChargePLTCM2MES              CONSTANT INTEGER            := 110;
TLG_DelRepPLTCM2MES              CONSTANT tc_util.TTlgType := 'DelRepPLTCM2MES';
LEN_DelRepPLTCM2MES              CONSTANT INTEGER            := 190;
TLG_DisplacPLTCM2MES             CONSTANT tc_util.TTlgType := 'DisplacPLTCM2MES';
LEN_DisplacPLTCM2MES             CONSTANT INTEGER            := 145;
TLG_ShiConPLTCM2MES              CONSTANT tc_util.TTlgType := 'ShiConPLTCM2MES';
LEN_ShiConPLTCM2MES              CONSTANT INTEGER            := 265;
TLG_ARPConPLTCM2MES              CONSTANT tc_util.TTlgType := 'ARPConPLTCM2MES';
LEN_ARPConPLTCM2MES              CONSTANT INTEGER            := 253;
TLG_AckPDOMES2PLTCM              CONSTANT tc_util.TTlgType := 'AckPDOMES2PLTCM';
LEN_AckPDOMES2PLTCM              CONSTANT INTEGER            := 74;
TLG_RolChaPLTCM2MES              CONSTANT tc_util.TTlgType := 'RolChaPLTCM2MES';
LEN_RolChaPLTCM2MES              CONSTANT INTEGER            := 172;
TLG_AckDTMMES2PLTCM              CONSTANT tc_util.TTlgType := 'AckDTMMES2PLTCM';
LEN_AckDTMMES2PLTCM              CONSTANT INTEGER            := 74;
TLG_AckConMES2PLTCM              CONSTANT tc_util.TTlgType := 'AckConMES2PLTCM';
LEN_AckConMES2PLTCM              CONSTANT INTEGER            := 74;
TLG_AckARPMES2PLTCM              CONSTANT tc_util.TTlgType := 'AckARPMES2PLTCM';
LEN_AckARPMES2PLTCM              CONSTANT INTEGER            := 74;
TLG_AckRoCMES2PLTCM              CONSTANT tc_util.TTlgType := 'AckRoCMES2PLTCM';
LEN_AckRoCMES2PLTCM              CONSTANT INTEGER            := 74;
TLG_RolDatMES2PLTCM              CONSTANT tc_util.TTlgType := 'RolDatMES2PLTCM';
LEN_RolDatMES2PLTCM              CONSTANT INTEGER            := 180;
TLG_RLSPDIMES2PLTCM              CONSTANT tc_util.TTlgType := 'RLSPDIMES2PLTCM';
LEN_RLSPDIMES2PLTCM              CONSTANT INTEGER            := 410;
TLG_RemCoiPLTCM2MES              CONSTANT tc_util.TTlgType := 'RemCoiPLTCM2MES';
LEN_RemCoiPLTCM2MES              CONSTANT INTEGER            := 108;
TLG_StoImgPLTCM2MES              CONSTANT tc_util.TTlgType := 'StoImgPLTCM2MES';
LEN_StoImgPLTCM2MES              CONSTANT INTEGER            := 130;
TLG_IIInspPLTCM2MES              CONSTANT tc_util.TTlgType := 'IIInspPLTCM2MES';
LEN_IIInspPLTCM2MES              CONSTANT INTEGER            := 264;
TLG_HeaChkPLTCM2MES              CONSTANT tc_util.TTlgType := 'HeaChkPLTCM2MES';
LEN_HeaChkPLTCM2MES              CONSTANT INTEGER            := 61;
TLG_RLSSeqMES2PLTCM              CONSTANT tc_util.TTlgType := 'RLSSeqMES2PLTCM';
LEN_RLSSeqMES2PLTCM              CONSTANT INTEGER            := 85;
TLG_ReqSTIMES2PLTCM              CONSTANT tc_util.TTlgType := 'ReqSTIMES2PLTCM';
LEN_ReqSTIMES2PLTCM              CONSTANT INTEGER            := 81;
TLG_AckPDIMES2PLTCM              CONSTANT tc_util.TTlgType := 'AckPDIMES2PLTCM';
LEN_AckPDIMES2PLTCM              CONSTANT INTEGER            := 71;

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

-- user type: TypeHeader
TYPE TTypeHeader IS RECORD
(
  TelegramType VARCHAR2(15),
  TelegramLength VARCHAR2(6),
  Sender VARCHAR2(8),
  Receiver VARCHAR2(8),
  TelegramSeqNo VARCHAR2(10),
  -- Original name: TimeStamp
  vTimeStamp TTypeTimeStamp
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

-- telegram: ReqPDIPLTCM2MES
TYPE TReqPDIPLTCM2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20),
  COIL_ID VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TReqPDIPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqPDIPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqPDIPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqPDIPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ReqSeqPLTCM2MES
TYPE TReqSeqPLTCM2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TReqSeqPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqSeqPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqSeqPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqSeqPLTCM2MES,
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

-- telegram: ProRepPLTCM2MES
TYPE TProRepPLTCM2MESInputMat IS RECORD
(
  EntryCoilId VARCHAR2(10),
  FlagConsumed VARCHAR2(1),
  EntryLength NUMBER,
  EntryWidth NUMBER,
  EntryWeight NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TProRepPLTCM2MESInputMat,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TProRepPLTCM2MESInputMat,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TProRepPLTCM2MESInputMat,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TProRepPLTCM2MESInputMat,
  pi_path IN VARCHAR2 :=''
)
;

TYPE TProRepPLTCM2MESInputMatArr IS TABLE OF TProRepPLTCM2MESInputMat INDEX BY BINARY_INTEGER;
TYPE TProRepPLTCM2MESSamples IS RECORD
(
  SampleLength NUMBER,
  SampleWeight NUMBER,
  SAMPLEID VARCHAR2(14),
  SAMPLEAREA VARCHAR2(1),
  SAMPLEPOSITION VARCHAR2(1)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TProRepPLTCM2MESSamples,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TProRepPLTCM2MESSamples,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TProRepPLTCM2MESSamples,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TProRepPLTCM2MESSamples,
  pi_path IN VARCHAR2 :=''
)
;

TYPE TProRepPLTCM2MESSamplesArr IS TABLE OF TProRepPLTCM2MESSamples INDEX BY BINARY_INTEGER;
TYPE TProRepPLTCM2MESDefects IS RECORD
(
  Area VARCHAR2(1),
  DefectCode VARCHAR2(5),
  DefectSide VARCHAR2(1),
  DefectSeverity VARCHAR2(1),
  DefectLengthStartPos NUMBER,
  DefectLengthEndPos NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TProRepPLTCM2MESDefects,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TProRepPLTCM2MESDefects,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TProRepPLTCM2MESDefects,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TProRepPLTCM2MESDefects,
  pi_path IN VARCHAR2 :=''
)
;

TYPE TProRepPLTCM2MESDefectsArr IS TABLE OF TProRepPLTCM2MESDefects INDEX BY BINARY_INTEGER;
TYPE TProRepPLTCM2MESIISDefect IS RECORD
(
  defType VARCHAR2(5),
  defStart NUMBER,
  defend NUMBER,
  defSide VARCHAR2(1),
  Intensity VARCHAR2(3),
  DefectPeriod NUMBER,
  Comment VARCHAR2(80)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TProRepPLTCM2MESIISDefect,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TProRepPLTCM2MESIISDefect,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TProRepPLTCM2MESIISDefect,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TProRepPLTCM2MESIISDefect,
  pi_path IN VARCHAR2 :=''
)
;

TYPE TProRepPLTCM2MESIISDefectArr IS TABLE OF TProRepPLTCM2MESIISDefect INDEX BY BINARY_INTEGER;
TYPE TProRepPLTCM2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20),
  Shift_ID VARCHAR2(1),
  Crew_ID VARCHAR2(1),
  ProdStart TTypeTimeStamp,
  ProdEnd TTypeTimeStamp,
  ProdDuration VARCHAR2(12),
  CountInputMat VARCHAR2(4),
  InputMat TProRepPLTCM2MESInputMatArr,
  Headcutlength NUMBER,
  Headcutweight NUMBER,
  CountSamples NUMBER,
  Samples TProRepPLTCM2MESSamplesArr,
  ExitCoil_ID VARCHAR2(10),
  ExitLength NUMBER,
  ExitWidth NUMBER,
  ExitThickness NUMBER,
  ExitWeight NUMBER,
  WEIGHTVALUEKIND VARCHAR2(1),
  ExitInnerDiameter NUMBER,
  ExitOuterDiameter NUMBER,
  FlagBlock VARCHAR2(1),
  BlockReason1 VARCHAR2(5),
  BlockReason2 VARCHAR2(5),
  BlockReason3 VARCHAR2(5),
  BlockReason4 VARCHAR2(5),
  BlockReason5 VARCHAR2(5),
  BlockReason6 VARCHAR2(5),
  BlockReason7 VARCHAR2(5),
  BlockReason8 VARCHAR2(5),
  BlockReason9 VARCHAR2(5),
  BlockReason10 VARCHAR2(5),
  BlockReason11 VARCHAR2(5),
  BlockReason12 VARCHAR2(5),
  BlockReason13 VARCHAR2(5),
  BlockReason14 VARCHAR2(5),
  BlockReason15 VARCHAR2(5),
  BlockReason16 VARCHAR2(5),
  BlockReason17 VARCHAR2(5),
  BlockReason18 VARCHAR2(5),
  BlockReason19 VARCHAR2(5),
  BlockReason20 VARCHAR2(5),
  Breakage VARCHAR2(1),
  NumDefects NUMBER,
  Defects TProRepPLTCM2MESDefectsArr,
  CPL_BEGIN TTypeTimeStamp,
  CPL_END TTypeTimeStamp,
  CPL_WIDTH NUMBER,
  H1PCL NUMBER,
  PL_SPEED_MAX NUMBER,
  PL_SPEED_MIN NUMBER,
  PL_SPEED_AVE NUMBER,
  ROLLING_BEGIN TTypeTimeStamp,
  ROLLING_END TTypeTimeStamp,
  THICK_SETP NUMBER,
  THICK_MIN NUMBER,
  THICK_MAX NUMBER,
  THICK_LMAX NUMBER,
  THICK_LMIN NUMBER,
  TCM_SPEED_MAX NUMBER,
  TCM_SPEED_MIN NUMBER,
  TCM_SPEED_AVE NUMBER,
  FLATNESS NUMBER,
  ftAbsCoiler NUMBER,
  hClass_IND0 NUMBER,
  hClass_IND1 NUMBER,
  hClass_IND2 NUMBER,
  hClass_IND3 NUMBER,
  hClass_IND4 NUMBER,
  flatClass_IND0 NUMBER,
  flatClass_IND1 NUMBER,
  flatClass_IND2 NUMBER,
  flatClass_IND3 NUMBER,
  flatClass_IND4 NUMBER,
  mainPipePreADH NUMBER,
  mainPipeTmpADH NUMBER,
  mainCompAirADH NUMBER,
  mainDemiPreADH NUMBER,
  levelOfADH NUMBER,
  Date_Time TTypeTimeStamp,
  InssampleLength NUMBER,
  roughnessUp NUMBER,
  roughnessBot NUMBER,
  roughnessUpSp NUMBER,
  roughnessBotSp NUMBER,
  cleannessUp NUMBER,
  cleannessBot NUMBER,
  periodDis_IND0 NUMBER,
  periodDis_IND1 NUMBER,
  periodDis_IND2 NUMBER,
  periodDis_IND3 NUMBER,
  periodDis_IND4 NUMBER,
  CountIISDefect NUMBER,
  IISDefect TProRepPLTCM2MESIISDefectArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TProRepPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TProRepPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TProRepPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TProRepPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ReqRolPLTCM2MES
TYPE TReqRolPLTCM2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20),
  RollType VARCHAR2(3),
  StandNo NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TReqRolPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqRolPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqRolPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqRolPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: LinEntPLTCM2MES
TYPE TLinEntPLTCM2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20),
  Shift_ID VARCHAR2(3),
  Crew_ID VARCHAR2(1),
  COIL_ID VARCHAR2(1)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TLinEntPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TLinEntPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TLinEntPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TLinEntPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: LabResMES2PLTCM
TYPE TLabResMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  exCoilId VARCHAR2(10),
  tensileStrength NUMBER,
  yieldStress NUMBER,
  elongation NUMBER,
  rValue NUMBER,
  drValue NUMBER,
  nValue NUMBER,
  bh2 NUMBER,
  agingIndex NUMBER,
  bending VARCHAR2(1),
  roughness NUMBER,
  peaks NUMBER,
  cupping NUMBER,
  hardness NUMBER,
  oilAmount NUMBER,
  grainSize NUMBER,
  grainStretch VARCHAR2(1),
  cementite NUMBER,
  inclusion NUMBER,
  ironRem NUMBER,
  oilRem NUMBER,
  ironDeg NUMBER,
  cDeg NUMBER,
  cAnn NUMBER,
  alkCon NUMBER,
  spaCon NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TLabResMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TLabResMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TLabResMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TLabResMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: HeaChkMES2PLTCM
TYPE THeaChkMES2PLTCM IS RECORD
(
  Header TTypeHeader
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT THeaChkMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN THeaChkMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT THeaChkMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN THeaChkMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: AckLENMES2PLTCM
TYPE TAckLENMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TAckLENMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TAckLENMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TAckLENMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TAckLENMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: AckRmCMES2PLTCM
TYPE TAckRmCMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TAckRmCMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TAckRmCMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TAckRmCMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TAckRmCMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: AckChaMES2PLTCM
TYPE TAckChaMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TAckChaMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TAckChaMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TAckChaMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TAckChaMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: AckDisMES2PLTCM
TYPE TAckDisMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TAckDisMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TAckDisMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TAckDisMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TAckDisMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: AckIISMES2PLTCM
TYPE TAckIISMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TAckIISMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TAckIISMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TAckIISMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TAckIISMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ChargePLTCM2MES
TYPE TChargePLTCM2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20),
  Shift_ID VARCHAR2(3),
  Crew_ID VARCHAR2(1),
  COIL_ID VARCHAR2(1),
  DTBegin TTypeTimeStamp
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TChargePLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TChargePLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TChargePLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TChargePLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: DelRepPLTCM2MES
TYPE TDelRepPLTCM2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20),
  Shift_ID VARCHAR2(1),
  Crew_ID VARCHAR2(1),
  DelayStart TTypeTimeStamp,
  DelayEnd TTypeTimeStamp,
  DelayCode1 VARCHAR2(5),
  DelayCode2 VARCHAR2(4),
  INFO_TEXT VARCHAR2(60)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TDelRepPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TDelRepPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TDelRepPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TDelRepPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: DisplacPLTCM2MES
TYPE TDisplacPLTCM2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20),
  Shift_ID VARCHAR2(1),
  Crew_ID VARCHAR2(1),
  COIL_ID VARCHAR2(10),
  CompleteCoil VARCHAR2(1),
  LocalId VARCHAR2(10),
  CurrentLength NUMBER,
  DTDisplace TTypeTimeStamp,
  Displace_reason VARCHAR2(5)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TDisplacPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TDisplacPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TDisplacPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TDisplacPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ShiConPLTCM2MES
TYPE TShiConPLTCM2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20),
  Shift_ID VARCHAR2(1),
  Crew_ID VARCHAR2(1),
  StartTime TTypeTimeStamp,
  EndTime TTypeTimeStamp,
  Acid NUMBER,
  Power_PLTCM NUMBER,
  Power_ARP NUMBER,
  Power_RS NUMBER,
  Demin_Water NUMBER,
  Industry_Water NUMBER,
  Steam NUMBER,
  Instrument_Air NUMBER,
  Compressed_Air NUMBER,
  Spare1 NUMBER,
  Spare2 NUMBER,
  Spare3 NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TShiConPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TShiConPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TShiConPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TShiConPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ARPConPLTCM2MES
TYPE TARPConPLTCM2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20),
  Shift_ID VARCHAR2(1),
  Crew_ID VARCHAR2(1),
  StartTime TTypeTimeStamp,
  EndTime TTypeTimeStamp,
  Fresh_Acid NUMBER,
  Regen_Acid NUMBER,
  Power NUMBER,
  Rinse_Water NUMBER,
  Demin_Water NUMBER,
  Steam NUMBER,
  Coke_Gas NUMBER,
  Compressed_Air NUMBER,
  Spare1 NUMBER,
  Spare2 NUMBER,
  Spare3 NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TARPConPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TARPConPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TARPConPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TARPConPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: AckPDOMES2PLTCM
TYPE TAckPDOMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TAckPDOMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TAckPDOMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TAckPDOMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TAckPDOMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: RolChaPLTCM2MES
TYPE TRolChaPLTCM2MESRollData IS RECORD
(
  Roll_ID VARCHAR2(20),
  Roll_Diameter NUMBER,
  Roughness NUMBER,
  Mount_Time TTypeTimeStamp,
  Dismount_Time TTypeTimeStamp,
  Rolled_Length NUMBER,
  Rolled_Tons NUMBER,
  Reason_Code VARCHAR2(2)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TRolChaPLTCM2MESRollData,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRolChaPLTCM2MESRollData,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TRolChaPLTCM2MESRollData,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TRolChaPLTCM2MESRollData,
  pi_path IN VARCHAR2 :=''
)
;

TYPE TRolChaPLTCM2MESRollDataArr IS TABLE OF TRolChaPLTCM2MESRollData INDEX BY BINARY_INTEGER;
TYPE TRolChaPLTCM2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20),
  Shift_ID VARCHAR2(1),
  Crew_ID VARCHAR2(1),
  STAND_NO NUMBER,
  RollType VARCHAR2(3),
  NumRep NUMBER,
  RollData TRolChaPLTCM2MESRollDataArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TRolChaPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRolChaPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TRolChaPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TRolChaPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: AckDTMMES2PLTCM
TYPE TAckDTMMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TAckDTMMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TAckDTMMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TAckDTMMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TAckDTMMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: AckConMES2PLTCM
TYPE TAckConMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TAckConMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TAckConMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TAckConMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TAckConMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: AckARPMES2PLTCM
TYPE TAckARPMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TAckARPMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TAckARPMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TAckARPMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TAckARPMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: AckRoCMES2PLTCM
TYPE TAckRoCMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TAckRoCMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TAckRoCMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TAckRoCMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TAckRoCMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: RolDatMES2PLTCM
TYPE TRolDatMES2PLTCMRollData IS RECORD
(
  Roll_ID VARCHAR2(20),
  ROLL_DIAMETER NUMBER,
  ROUGHNESS NUMBER,
  shapeX1 NUMBER,
  shapeX2 NUMBER,
  shapeX3 NUMBER,
  shapeX4 NUMBER,
  shapeX5 NUMBER,
  ROLL_PROPERTY_CLASS NUMBER,
  CROWN NUMBER,
  HARDNESS NUMBER,
  SHIM NUMBER,
  ROLLED_LENGTH NUMBER,
  ROLLED_TONS NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TRolDatMES2PLTCMRollData,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRolDatMES2PLTCMRollData,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TRolDatMES2PLTCMRollData,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TRolDatMES2PLTCMRollData,
  pi_path IN VARCHAR2 :=''
)
;

TYPE TRolDatMES2PLTCMRollDataArr IS TABLE OF TRolDatMES2PLTCMRollData INDEX BY BINARY_INTEGER;
TYPE TRolDatMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  Line VARCHAR2(10),
  Event NUMBER,
  STAND_NO VARCHAR2(1),
  RollType VARCHAR2(3),
  NumRep NUMBER,
  RollData TRolDatMES2PLTCMRollDataArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TRolDatMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRolDatMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TRolDatMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TRolDatMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: RLSPDIMES2PLTCM
TYPE TRLSPDIMES2PLTCMDefects IS RECORD
(
  DefectCode VARCHAR2(5),
  DefectSide VARCHAR2(1),
  DefectSeverity VARCHAR2(1),
  DefectLengthStartPos VARCHAR2(5),
  DefectLengthEndPod VARCHAR2(5)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TRLSPDIMES2PLTCMDefects,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRLSPDIMES2PLTCMDefects,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TRLSPDIMES2PLTCMDefects,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TRLSPDIMES2PLTCMDefects,
  pi_path IN VARCHAR2 :=''
)
;

TYPE TRLSPDIMES2PLTCMDefectsArr IS TABLE OF TRLSPDIMES2PLTCMDefects INDEX BY BINARY_INTEGER;
TYPE TRLSPDIMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20),
  Coil_Id VARCHAR2(10),
  WeightEntry NUMBER,
  InnerDiameter NUMBER,
  OuterDiameter NUMBER,
  WidthEntry NUMBER,
  ThicknessEntry NUMBER,
  LengthEntry NUMBER,
  PROFILE_X0 NUMBER,
  PROFILE_X1 NUMBER,
  PROFILE_X2 NUMBER,
  PROFILE_X3 NUMBER,
  PROFILE_X4 NUMBER,
  HHSMEXIT NUMBER,
  THSMFM NUMBER,
  THSMCOILER NUMBER,
  NumDefects NUMBER,
  Defects TRLSPDIMES2PLTCMDefectsArr,
  SteelGrade VARCHAR2(20),
  steelgradeInfo VARCHAR2(20),
  alloyComponentsAvai VARCHAR2(1),
  CaAl NUMBER,
  CaAs NUMBER,
  CaB NUMBER,
  CaC NUMBER,
  CaCa NUMBER,
  CaCr NUMBER,
  CaCu NUMBER,
  CaMn NUMBER,
  CaMo NUMBER,
  CaN NUMBER,
  CaNb NUMBER,
  CaNi NUMBER,
  CaP NUMBER,
  CaS NUMBER,
  CaSi NUMBER,
  CaSn NUMBER,
  CaTi NUMBER,
  CaV NUMBER,
  CaZr NUMBER,
  PreDevice NUMBER,
  manufactHS VARCHAR2(3),
  YieldStress NUMBER,
  ThicknessExit NUMBER,
  WidthExit NUMBER,
  Trimming NUMBER,
  NextProcessCode VARCHAR2(2),
  CutValue NUMBER,
  HowToCut NUMBER,
  CutInfoAbs NUMBER,
  InLineInspeciton NUMBER,
  eLongPcl NUMBER,
  Order_No VARCHAR2(20),
  SAMPLE_HEAD NUMBER,
  SAMPLE_MIDDLE NUMBER,
  SAMPLE_TAIL NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TRLSPDIMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRLSPDIMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TRLSPDIMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TRLSPDIMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: RemCoiPLTCM2MES
TYPE TRemCoiPLTCM2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20),
  Shift_ID VARCHAR2(1),
  Crew_ID VARCHAR2(1),
  COIL_ID VARCHAR2(10),
  Remove_Reason VARCHAR2(5)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TRemCoiPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRemCoiPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TRemCoiPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TRemCoiPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: StoImgPLTCM2MES
TYPE TStoImgPLTCM2MESLocations IS RECORD
(
  COIL_Id VARCHAR2(10),
  Field VARCHAR2(20),
  Row VARCHAR2(10),
  Slot VARCHAR2(10),
  Layer NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TStoImgPLTCM2MESLocations,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TStoImgPLTCM2MESLocations,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TStoImgPLTCM2MESLocations,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TStoImgPLTCM2MESLocations,
  pi_path IN VARCHAR2 :=''
)
;

TYPE TStoImgPLTCM2MESLocationsArr IS TABLE OF TStoImgPLTCM2MESLocations INDEX BY BINARY_INTEGER;
TYPE TStoImgPLTCM2MES IS RECORD
(
  Header TTypeHeader,
  CountLocation NUMBER,
  Locations TStoImgPLTCM2MESLocationsArr,
  Send_Time TTypeTimeStamp
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TStoImgPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TStoImgPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TStoImgPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TStoImgPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: IIInspPLTCM2MES
TYPE TIIInspPLTCM2MESDefects IS RECORD
(
  defType VARCHAR2(5),
  defStart NUMBER,
  defend NUMBER,
  defSide VARCHAR2(1),
  Intensity VARCHAR2(3),
  DefectPeriod NUMBER,
  Comment VARCHAR2(80)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TIIInspPLTCM2MESDefects,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TIIInspPLTCM2MESDefects,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TIIInspPLTCM2MESDefects,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TIIInspPLTCM2MESDefects,
  pi_path IN VARCHAR2 :=''
)
;

TYPE TIIInspPLTCM2MESDefectsArr IS TABLE OF TIIInspPLTCM2MESDefects INDEX BY BINARY_INTEGER;
TYPE TIIInspPLTCM2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Event VARCHAR2(20),
  COIL_Id VARCHAR2(10),
  date_Time TTypeTimeStamp,
  sampleLength NUMBER,
  lockFlag NUMBER,
  roughnessUp NUMBER,
  roughnessBot NUMBER,
  roughnessUpSp NUMBER,
  roughnessBotSp NUMBER,
  cleannessUp NUMBER,
  cleannessBot NUMBER,
  periodDis_IND0 NUMBER,
  periodDis_IND1 NUMBER,
  periodDis_IND2 NUMBER,
  periodDis_IND3 NUMBER,
  periodDis_IND4 NUMBER,
  NumDefects NUMBER,
  Defects TIIInspPLTCM2MESDefectsArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TIIInspPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TIIInspPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TIIInspPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TIIInspPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: HeaChkPLTCM2MES
TYPE THeaChkPLTCM2MES IS RECORD
(
  Header TTypeHeader
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT THeaChkPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN THeaChkPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT THeaChkPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN THeaChkPLTCM2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: RLSSeqMES2PLTCM
TYPE TRLSSeqMES2PLTCMCoil IS RECORD
(
  COIL_Id VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TRLSSeqMES2PLTCMCoil,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRLSSeqMES2PLTCMCoil,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TRLSSeqMES2PLTCMCoil,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TRLSSeqMES2PLTCMCoil,
  pi_path IN VARCHAR2 :=''
)
;

TYPE TRLSSeqMES2PLTCMCoilArr IS TABLE OF TRLSSeqMES2PLTCMCoil INDEX BY BINARY_INTEGER;
TYPE TRLSSeqMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  NumRep NUMBER,
  Coil TRLSSeqMES2PLTCMCoilArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TRLSSeqMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRLSSeqMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TRLSSeqMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TRLSSeqMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ReqSTIMES2PLTCM
TYPE TReqSTIMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  Field VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TReqSTIMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqSTIMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqSTIMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqSTIMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: AckPDIMES2PLTCM
TYPE TAckPDIMES2PLTCM IS RECORD
(
  Header TTypeHeader,
  COIL_ID VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TAckPDIMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TAckPDIMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TAckPDIMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TAckPDIMES2PLTCM,
  pi_path IN VARCHAR2 :=''
)
;

END;
/
show errors
