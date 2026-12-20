CREATE OR REPLACE PACKAGE TlgMESxRSMS
AS
-- ===========================================================================
-- PACKAGE:     TlgMESxRSMS
-- 
-- DESCRIPTION: TAM (Telegram Access Model) Library
-- 
-- HISTORY:     Generated on Wed Nov 13 17:16:19 CST 2013
-- 
-- ===========================================================================

-- Constants for telegram types
TLG_RollDataRSMS2MES             CONSTANT tc_util.TTlgType := 'RollDataRSMS2MES';
LEN_RollDataRSMS2MES             CONSTANT INTEGER            := 358;
TLG_HeaderTlg                    CONSTANT tc_util.TTlgType := 'HeaderTlg';
LEN_HeaderTlg                    CONSTANT INTEGER            := 69;
TLG_PingRSMS2MES                 CONSTANT tc_util.TTlgType := 'PingRSMS2MES';
LEN_PingRSMS2MES                 CONSTANT INTEGER            := 69;
TLG_PingAckRSMS2MES              CONSTANT tc_util.TTlgType := 'PingAckRSMS2MES';
LEN_PingAckRSMS2MES              CONSTANT INTEGER            := 79;
TLG_GeneralAckRSMS2MES           CONSTANT tc_util.TTlgType := 'GeneralAckRSMS2MES';
LEN_GeneralAckRSMS2MES           CONSTANT INTEGER            := 172;
TLG_RollChangeMES2RSMS           CONSTANT tc_util.TTlgType := 'RollChangeMES2RSMS';
LEN_RollChangeMES2RSMS           CONSTANT INTEGER            := 328;
TLG_ReqRollDataMES2RSMS          CONSTANT tc_util.TTlgType := 'ReqRollDataMES2RSMS';
LEN_ReqRollDataMES2RSMS          CONSTANT INTEGER            := 97;
TLG_PingMES2RSMS                 CONSTANT tc_util.TTlgType := 'PingMES2RSMS';
LEN_PingMES2RSMS                 CONSTANT INTEGER            := 69;
TLG_PingAckMES2RSMS              CONSTANT tc_util.TTlgType := 'PingAckMES2RSMS';
LEN_PingAckMES2RSMS              CONSTANT INTEGER            := 79;
TLG_GeneralAckMES2RSMS           CONSTANT tc_util.TTlgType := 'GeneralAckMES2RSMS';
LEN_GeneralAckMES2RSMS           CONSTANT INTEGER            := 172;

vgBuf_ tc_CSVBuf.TBuffer;
-- user type: TypeTimeStamp
TYPE TTypeTimeStamp IS RECORD
(
  -- Original name: TimeStamp
  vTimeStamp DATE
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

-- user type: TypeRollSet
TYPE TTypeRollSet IS RECORD
(
  RollID NUMBER,
  RollPosition VARCHAR2(1),
  ROLL_DIAMETER NUMBER,
  ROUGHNESS NUMBER,
  CROWN NUMBER,
  HARDNESS NUMBER,
  SHIM NUMBER,
  ROLLED_LENGTH NUMBER,
  ROLLED_TONS NUMBER,
  A1 NUMBER,
  A2 NUMBER,
  A3 NUMBER,
  A4 NUMBER,
  A5 NUMBER,
  ROLL_PROPERTY_CLASS NUMBER,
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

-- user type: TypeRollValue
TYPE TTypeRollValue IS RECORD
(
  RollID VARCHAR2(20),
  SHIFT_ID VARCHAR2(1),
  CREW_ID VARCHAR2(1),
  RollPosition VARCHAR2(10),
  ROLL_DIAMETER NUMBER,
  ROUGHNESS NUMBER,
  MOUNT_TIME VARCHAR2(14),
  DISMOUNT_TIME VARCHAR2(14),
  ROLLED_LENGTH NUMBER,
  ROLLED_TONS NUMBER,
  REASON_CODE VARCHAR2(80)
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

-- telegram: RollDataRSMS2MES
TYPE TTypeRollSetArr IS TABLE OF TTypeRollSet INDEX BY BINARY_INTEGER;
TYPE TRollDataRSMS2MES IS RECORD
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
  pio_rec IN OUT TRollDataRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRollDataRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TRollDataRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TRollDataRSMS2MES,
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

-- telegram: PingRSMS2MES
TYPE TPingRSMS2MES IS RECORD
(
  Header TTypeHeader
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TPingRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingAckRSMS2MES
TYPE TPingAckRSMS2MES IS RECORD
(
  Header TTypeHeader,
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TPingAckRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingAckRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingAckRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingAckRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: GeneralAckRSMS2MES
TYPE TGeneralAckRSMS2MES IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  InfoCode VARCHAR2(10),
  InfoText VARCHAR2(80),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TGeneralAckRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TGeneralAckRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TGeneralAckRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TGeneralAckRSMS2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: RollChangeMES2RSMS
TYPE TTypeRollValueArr IS TABLE OF TTypeRollValue INDEX BY BINARY_INTEGER;
TYPE TRollChangeMES2RSMS IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  EventCode VARCHAR2(20),
  LineId VARCHAR2(10),
  STAND_NO NUMBER,
  RollType VARCHAR2(32),
  CountRoll NUMBER,
  RollValueList TTypeRollValueArr
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TRollChangeMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TRollChangeMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TRollChangeMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TRollChangeMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ReqRollDataMES2RSMS
TYPE TReqRollDataMES2RSMS IS RECORD
(
  Header TTypeHeader,
  EventTime TTypeTimeStamp,
  LineId VARCHAR2(10),
  Stand_No NUMBER,
  RollType VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TReqRollDataMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqRollDataMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqRollDataMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqRollDataMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingMES2RSMS
TYPE TPingMES2RSMS IS RECORD
(
  Header TTypeHeader
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TPingMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PingAckMES2RSMS
TYPE TPingAckMES2RSMS IS RECORD
(
  Header TTypeHeader,
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TPingAckMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPingAckMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPingAckMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPingAckMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: GeneralAckMES2RSMS
TYPE TGeneralAckMES2RSMS IS RECORD
(
  Header TTypeHeader,
  AckState VARCHAR2(3),
  InfoCode VARCHAR2(10),
  InfoText VARCHAR2(80),
  TelegramSeqNo VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_CSVBuf.TBuffer,
  pio_rec IN OUT TGeneralAckMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TGeneralAckMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_CSVBuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TGeneralAckMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TGeneralAckMES2RSMS,
  pi_path IN VARCHAR2 :=''
)
;

END;
/
show errors
