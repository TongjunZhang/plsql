CREATE OR REPLACE PACKAGE tlgMESxPCKGL
AS
-- ===========================================================================
-- PACKAGE:     tlgMESxPCKGL
-- 
-- DESCRIPTION: TAM (Telegram Access Model) Library
-- 
-- HISTORY:     Generated on Wed Nov 20 15:42:36 CST 2013
-- 
-- ===========================================================================

-- Constants for telegram types
TLG_ReqPrcDataPCKGL2MES          CONSTANT tc_util.TTlgType := 'ReqPrcDataPCKGL2MES';
LEN_ReqPrcDataPCKGL2MES          CONSTANT INTEGER            := 688;
TLG_PrcStaPCKGL2MES              CONSTANT tc_util.TTlgType := 'PrcStaPCKGL2MES';
LEN_PrcStaPCKGL2MES              CONSTANT INTEGER            := 433;
TLG_ProdRptPCKGL2MES             CONSTANT tc_util.TTlgType := 'ProdRptPCKGL2MES';
LEN_ProdRptPCKGL2MES             CONSTANT INTEGER            := 3760;
TLG_DlyRptPCKGL2MES              CONSTANT tc_util.TTlgType := 'DlyRptPCKGL2MES';
LEN_DlyRptPCKGL2MES              CONSTANT INTEGER            := 2185;
TLG_StkImgPCKGL2MES              CONSTANT tc_util.TTlgType := 'StkImgPCKGL2MES';
LEN_StkImgPCKGL2MES              CONSTANT INTEGER            := 3138;
TLG_SftCsptPCKGL2MES             CONSTANT tc_util.TTlgType := 'SftCsptPCKGL2MES';
LEN_SftCsptPCKGL2MES             CONSTANT INTEGER            := 2105;
TLG_PingPCKGL2MES                CONSTANT tc_util.TTlgType := 'PingPCKGL2MES';
LEN_PingPCKGL2MES                CONSTANT INTEGER            := 69;
TLG_PingAckPCKGL2MES             CONSTANT tc_util.TTlgType := 'PingAckPCKGL2MES';
LEN_PingAckPCKGL2MES             CONSTANT INTEGER            := 79;
TLG_ReqStkImgMES2PCKGL           CONSTANT tc_util.TTlgType := 'ReqStkImgMES2PCKGL';
LEN_ReqStkImgMES2PCKGL           CONSTANT INTEGER            := 120;
TLG_LineSeqMES2PCKGL             CONSTANT tc_util.TTlgType := 'LineSeqMES2PCKGL';
LEN_LineSeqMES2PCKGL             CONSTANT INTEGER            := 2127;
TLG_PrcDataMES2PCKGL             CONSTANT tc_util.TTlgType := 'PrcDataMES2PCKGL';
LEN_PrcDataMES2PCKGL             CONSTANT INTEGER            := 5533;
TLG_PingMES2PCKGL                CONSTANT tc_util.TTlgType := 'PingMES2PCKGL';
LEN_PingMES2PCKGL                CONSTANT INTEGER            := 69;
TLG_PingAckMES2PCKGL             CONSTANT tc_util.TTlgType := 'PingAckMES2PCKGL';
LEN_PingAckMES2PCKGL             CONSTANT INTEGER            := 79;
TLG_GeneralAckMES2PCKGL          CONSTANT tc_util.TTlgType := 'GeneralAckMES2PCKGL';
LEN_GeneralAckMES2PCKGL          CONSTANT INTEGER            := 172;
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
  LocalId VARCHAR2(20)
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
  ParameterName VARCHAR2(20),
  ParameterValueString VARCHAR2(50),
  ParameterValueNumber NUMBER,
  ParameterDate TTypeTimeStamp,
  UnitOfMeasurement VARCHAR2(5)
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
  PackingStatus VARCHAR2(1)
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
  ImageList tc_csvbuf.TBufferArr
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

-- telegram: ReqPrcDataPCKGL2MES
TYPE TReqPrcDataPCKGL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  Reqtype VARCHAR2(3),
  ReqCategory VARCHAR2(20),
  ReqKey VARCHAR2(40),
  MatId TTypeMatId,
  Remark VARCHAR2(512)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TReqPrcDataPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqPrcDataPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqPrcDataPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqPrcDataPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PrcStaPCKGL2MES
TYPE TPrcStaPCKGL2MES IS RECORD
(
  Header TTypeHeader,
  Eventmode VARCHAR2(3),
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  MatId TTypeMatId,
  EventCode VARCHAR2(10),
  CountEventParameter NUMBER,
  ParameterList tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TPrcStaPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPrcStaPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPrcStaPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPrcStaPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ProdRptPCKGL2MES
TYPE TProdRptPCKGL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  ProdCode VARCHAR2(10),
  InputMat TTypeMatId,
  OutputMat TTypeOutputMat
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TProdRptPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TProdRptPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TProdRptPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TProdRptPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: DlyRptPCKGL2MES
TYPE TDlyRptPCKGL2MES IS RECORD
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
  pio_rec IN OUT TDlyRptPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TDlyRptPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TDlyRptPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TDlyRptPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: StkImgPCKGL2MES
TYPE TStkImgPCKGL2MES IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  LocationScope TTypeLocation,
  CountLocation NUMBER,
  LocationList tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TStkImgPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TStkImgPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TStkImgPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TStkImgPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: SftCsptPCKGL2MES
TYPE TSftCsptPCKGL2MES IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  Shift_ID VARCHAR2(1),
  Crew_ID VARCHAR2(1),
  CountEventParameter NUMBER,
  ParameterList tc_csvbuf.TBufferArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TSftCsptPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TSftCsptPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TSftCsptPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TSftCsptPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingPCKGL2MES
TYPE TPingPCKGL2MES IS RECORD
(
  Header TTypeHeader
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TPingPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingAckPCKGL2MES
TYPE TPingAckPCKGL2MES IS RECORD
(
  Header TTypeHeader,
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TPingAckPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingAckPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingAckPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingAckPCKGL2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ReqStkImgMES2PCKGL
TYPE TReqStkImgMES2PCKGL IS RECORD
(
  Header TTypeHeader,
  LineId VARCHAR2(10),
  LocationScope TTypeLocation
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TReqStkImgMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqStkImgMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqStkImgMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqStkImgMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: LineSeqMES2PCKGL
TYPE TLineSeqMES2PCKGL IS RECORD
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
  pio_rec IN OUT TLineSeqMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TLineSeqMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TLineSeqMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TLineSeqMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PrcDataMES2PCKGL
TYPE TPrcDataMES2PCKGL IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  LineSequenceId VARCHAR2(20),
  CountProcessInstructions NUMBER,
  ProcessInstructions TTypeProcessInstructions
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TPrcDataMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPrcDataMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPrcDataMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPrcDataMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingMES2PCKGL
TYPE TPingMES2PCKGL IS RECORD
(
  Header TTypeHeader
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TPingMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingAckMES2PCKGL
TYPE TPingAckMES2PCKGL IS RECORD
(
  Header TTypeHeader,
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TPingAckMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingAckMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingAckMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingAckMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: GeneralAckMES2PCKGL
TYPE TGeneralAckMES2PCKGL IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  InfoCode VARCHAR2(10),
  InfoText VARCHAR2(80),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TGeneralAckMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TGeneralAckMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TGeneralAckMES2PCKGL,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TGeneralAckMES2PCKGL,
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
