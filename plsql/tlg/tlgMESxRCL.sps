CREATE OR REPLACE PACKAGE tlgMESxRCL
AS
-- ===========================================================================
-- PACKAGE:     tlgMESxRCL
-- 
-- DESCRIPTION: TAM (Telegram Access Model) Library
-- 
-- HISTORY:     Generated on Mon Nov 25 15:55:19 CST 2013
-- 
-- ===========================================================================

-- Constants for telegram types
TLG_ReqPrcDataRCL2MES            CONSTANT tc_util.TTlgType := 'ReqPrcDataRCL2MES';
LEN_ReqPrcDataRCL2MES            CONSTANT INTEGER            := 346;
TLG_PrcStaRCL2MES                CONSTANT tc_util.TTlgType := 'PrcStaRCL2MES';
LEN_PrcStaRCL2MES                CONSTANT INTEGER            := 2636;
TLG_SftCsptRCL2MES               CONSTANT tc_util.TTlgType := 'SftCsptRCL2MES';
LEN_SftCsptRCL2MES               CONSTANT INTEGER            := 2017;
TLG_SmpRptRCL2MES                CONSTANT tc_util.TTlgType := 'SmpRptRCL2MES';
LEN_SmpRptRCL2MES                CONSTANT INTEGER            := 1381;
TLG_ProdRptRCL2MES               CONSTANT tc_util.TTlgType := 'ProdRptRCL2MES';
LEN_ProdRptRCL2MES               CONSTANT INTEGER            := 18979;
TLG_DlyRptRCL2MES                CONSTANT tc_util.TTlgType := 'DlyRptRCL2MES';
LEN_DlyRptRCL2MES                CONSTANT INTEGER            := 509;
TLG_StkImgRCL2MES                CONSTANT tc_util.TTlgType := 'StkImgRCL2MES';
LEN_StkImgRCL2MES                CONSTANT INTEGER            := 5042;
TLG_PingRCL2MES                  CONSTANT tc_util.TTlgType := 'PingRCL2MES';
LEN_PingRCL2MES                  CONSTANT INTEGER            := 69;
TLG_PingAckRCL2MES               CONSTANT tc_util.TTlgType := 'PingAckRCL2MES';
LEN_PingAckRCL2MES               CONSTANT INTEGER            := 79;
TLG_GeneralAckRCL2MES            CONSTANT tc_util.TTlgType := 'GeneralAckRCL2MES';
LEN_GeneralAckRCL2MES            CONSTANT INTEGER            := 172;
TLG_ReqStkImgMES2RCL             CONSTANT tc_util.TTlgType := 'ReqStkImgMES2RCL';
LEN_ReqStkImgMES2RCL             CONSTANT INTEGER            := 120;
TLG_LineSeqMES2RCL               CONSTANT tc_util.TTlgType := 'LineSeqMES2RCL';
LEN_LineSeqMES2RCL               CONSTANT INTEGER            := 1727;
TLG_PrcDataMES2RCL               CONSTANT tc_util.TTlgType := 'PrcDataMES2RCL';
LEN_PrcDataMES2RCL               CONSTANT INTEGER            := 7418;
TLG_CoilIOMES2RCL                CONSTANT tc_util.TTlgType := 'CoilIOMES2RCL';
LEN_CoilIOMES2RCL                CONSTANT INTEGER            := 1086;
TLG_PingMES2RCL                  CONSTANT tc_util.TTlgType := 'PingMES2RCL';
LEN_PingMES2RCL                  CONSTANT INTEGER            := 69;
TLG_PingAckMES2RCL               CONSTANT tc_util.TTlgType := 'PingAckMES2RCL';
LEN_PingAckMES2RCL               CONSTANT INTEGER            := 79;
TLG_GeneralAckMES2RCL            CONSTANT tc_util.TTlgType := 'GeneralAckMES2RCL';
LEN_GeneralAckMES2RCL            CONSTANT INTEGER            := 172;
TLG_HeaderTlg                    CONSTANT tc_util.TTlgType := 'HeaderTlg';
LEN_HeaderTlg                    CONSTANT INTEGER            := 69;

vgBuf_ tc_csvbuf.TBuffer;
-- user type: TypeTimeStamp
TYPE TTypeTimeStamp IS RECORD
(
  -- Original name: TimeStamp
  vTimeStamp DATE
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeTimeStamp,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeTimeStamp,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeProcess,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeProcess,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeHeader,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeHeader,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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
  LocalId VARCHAR2(40),
  InternalID VARCHAR2(40)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeMatId,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeMatId,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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
  ParameterValueString VARCHAR2(80),
  ParameterValueNumber NUMBER,
  ParameterDate TTypeTimeStamp,
  UnitOfMeasurement VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeParameterList,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeParameterList,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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

-- user type: TypeLocation
TYPE TTypeLocation IS RECORD
(
  Field VARCHAR2(20),
  -- Original name: Row
  vRow VARCHAR2(10),
  Slot VARCHAR2(10),
  Layer INT
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeLocation,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeLocation,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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
  DefectWidthStartPos NUMBER,
  DefectWidth NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeDefectList,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeDefectList,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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

-- user type: TypeOutputMat
TYPE TTypeOutputMat IS RECORD
(
  MatId TTypeMatId,
  KindOfOutput VARCHAR2(10),
  ProdStart TTypeTimeStamp,
  ProdEnd TTypeTimeStamp,
  ProdDuration NUMBER,
  CountOutputParameter NUMBER,
  ParameterList tc_csvbuf.TBufferArr,
  CountOutputDefects NUMBER,
  OutputDefectList tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeOutputMat,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeOutputMat,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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

-- user type: TypeInputMat
TYPE TTypeInputMat IS RECORD
(
  MatId TTypeMatId,
  FlagConsumed VARCHAR2(1),
  UsageOfInput VARCHAR2(10),
  CountInputParameter NUMBER,
  ParameterList tc_csvbuf.TBufferArr,
  CountInputDefects NUMBER,
  InputDefectList tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeInputMat,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeInputMat,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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

-- user type: TypeImageList
TYPE TTypeImageList IS RECORD
(
  MatId TTypeMatId,
  CountLocationProperties NUMBER,
  PropertyList tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeImageList,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeImageList,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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
TYPE TTypeLocationList IS RECORD
(
  Location TTypeLocation,
  CountImage NUMBER,
  ImageList TTypeImageList
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeLocationList,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeLocationList,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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

-- user type: TypeInputMatCoord
TYPE TTypeInputMatCoord IS RECORD
(
  OutputMatStartX NUMBER,
  OutputMatEndX NUMBER,
  OutputMatStartY NUMBER,
  OutputMatEndY NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeInputMatCoord,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeInputMatCoord,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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

-- user type: TypeOutputMatTarget
TYPE TTypeOutputMatTarget IS RECORD
(
  MatId TTypeMatId,
  CountOutputParameter NUMBER,
  ParameterList tc_csvbuf.TBufferArr,
  CountInputMatRelation NUMBER,
  MatRelationList tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeOutputMatTarget,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeOutputMatTarget,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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

-- user type: TypeProcessInstructions
TYPE TTypeProcessInstructions IS RECORD
(
  InputMat TTypeInputMat,
  CountOutputMat NUMBER,
  OutputMatList TTypeOutputMatTarget,
  CountProdParameter NUMBER,
  ProdParameterList tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeProcessInstructions,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeProcessInstructions,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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

-- telegram: ReqPrcDataRCL2MES
TYPE TReqPrcDataRCL2MES IS RECORD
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
  Remark VARCHAR2(80)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TReqPrcDataRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqPrcDataRCL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqPrcDataRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqPrcDataRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PrcStaRCL2MES
TYPE TPrcStaRCL2MES IS RECORD
(
  Header TTypeHeader,
  Eventmode VARCHAR2(3),
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  Process TTypeProcess,
  MatId TTypeMatId,
  EventCode VARCHAR2(10),
  SubLine VARCHAR2(10),
  CountEventParameter NUMBER,
  ParameterList tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TPrcStaRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPrcStaRCL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPrcStaRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPrcStaRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: SftCsptRCL2MES
TYPE TSftCsptRCL2MES IS RECORD
(
  Header TTypeHeader,
  EventMode VARCHAR2(3),
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  EventCode VARCHAR2(15),
  SubLine VARCHAR2(10),
  CountEventParameter NUMBER,
  ParameterList tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TSftCsptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TSftCsptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TSftCsptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TSftCsptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: SmpRptRCL2MES
TYPE TSmpRptRCL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  MatId TTypeMatId,
  CountSampleParameter NUMBER,
  ParameterList tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TSmpRptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TSmpRptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TSmpRptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TSmpRptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ProdRptRCL2MES
TYPE TProdRptRCL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  ProdCode VARCHAR2(10),
  CountInputMat NUMBER,
  InputMat tc_csvbuf.TBufferArr,
  CountOutputMat NUMBER,
  OutputMat TTypeOutputMat
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TProdRptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TProdRptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TProdRptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TProdRptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: DlyRptRCL2MES
TYPE TDlyRptRCL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  DelayCode1 VARCHAR2(20),
  DelayCode2 VARCHAR2(20),
  DelayStart TTypeTimeStamp,
  DelayEnd TTypeTimeStamp,
  CountDelayParameter NUMBER,
  ParameterList tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TDlyRptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TDlyRptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TDlyRptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TDlyRptRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: StkImgRCL2MES
TYPE TStkImgRCL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  CountLocation NUMBER,
  LocationList tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TStkImgRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TStkImgRCL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TStkImgRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TStkImgRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingRCL2MES
TYPE TPingRCL2MES IS RECORD
(
  Header TTypeHeader
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TPingRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingRCL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingAckRCL2MES
TYPE TPingAckRCL2MES IS RECORD
(
  Header TTypeHeader,
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TPingAckRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingAckRCL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingAckRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingAckRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: GeneralAckRCL2MES
TYPE TGeneralAckRCL2MES IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  InfoCode VARCHAR2(10),
  InfoText VARCHAR2(80),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TGeneralAckRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TGeneralAckRCL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TGeneralAckRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TGeneralAckRCL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ReqStkImgMES2RCL
TYPE TReqStkImgMES2RCL IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  LocationScope TTypeLocation
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TReqStkImgMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqStkImgMES2RCL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqStkImgMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqStkImgMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: LineSeqMES2RCL
TYPE TLineSeqMES2RCL IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  EventCode VARCHAR2(10),
  LineId VARCHAR2(10),
  LineSequenceId VARCHAR2(20),
  CountMatId NUMBER,
  MatId tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TLineSeqMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TLineSeqMES2RCL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TLineSeqMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TLineSeqMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PrcDataMES2RCL
TYPE TPrcDataMES2RCL IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  EventCode VARCHAR2(10),
  LineId VARCHAR2(10),
  LineSequenceId VARCHAR2(20),
  CountProcessInstructions NUMBER,
  ProcessInstructions TTypeProcessInstructions
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TPrcDataMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPrcDataMES2RCL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPrcDataMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPrcDataMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: CoilIOMES2RCL
TYPE TCoilIOMES2RCL IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  CountLocation NUMBER,
  LocationList TTypeLocationList
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TCoilIOMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TCoilIOMES2RCL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TCoilIOMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TCoilIOMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingMES2RCL
TYPE TPingMES2RCL IS RECORD
(
  Header TTypeHeader
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TPingMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingMES2RCL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingAckMES2RCL
TYPE TPingAckMES2RCL IS RECORD
(
  Header TTypeHeader,
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TPingAckMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingAckMES2RCL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingAckMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingAckMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: GeneralAckMES2RCL
TYPE TGeneralAckMES2RCL IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  InfoCode VARCHAR2(10),
  InfoText VARCHAR2(80),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TGeneralAckMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TGeneralAckMES2RCL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TGeneralAckMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TGeneralAckMES2RCL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: HeaderTlg
TYPE THeaderTlg IS RECORD
(
  Header TTypeHeader
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT THeaderTlg,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN THeaderTlg,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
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

END;
/
show errors
