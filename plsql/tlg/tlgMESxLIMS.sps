CREATE OR REPLACE PACKAGE tlgMESxLIMS
AS
-- ===========================================================================
-- PACKAGE:     tlgMESxLIMS
-- 
-- DESCRIPTION: TAM (Telegram Access Model) Library
-- 
-- HISTORY:     Generated on Thu Dec 05 10:23:44 CST 2013
-- 
-- ===========================================================================

-- Constants for telegram types
TLG_SampleReceipt2MES            CONSTANT tc_util.TTlgType := 'SampleReceipt2MES';
LEN_SampleReceipt2MES            CONSTANT INTEGER            := 206;
TLG_TestResults2MES              CONSTANT tc_util.TTlgType := 'TestResults2MES';
LEN_TestResults2MES              CONSTANT INTEGER            := 241;
TLG_InsChar2MES                  CONSTANT tc_util.TTlgType := 'InsChar2MES';
LEN_InsChar2MES                  CONSTANT INTEGER            := 527;
TLG_ReqResults2LIMS              CONSTANT tc_util.TTlgType := 'ReqResults2LIMS';
LEN_ReqResults2LIMS              CONSTANT INTEGER            := 154;
TLG_SampleTaken2LIMS             CONSTANT tc_util.TTlgType := 'SampleTaken2LIMS';
LEN_SampleTaken2LIMS             CONSTANT INTEGER            := 341;
TLG_SampleMedium2LIMS            CONSTANT tc_util.TTlgType := 'SampleMedium2LIMS';
LEN_SampleMedium2LIMS            CONSTANT INTEGER            := 400;
TLG_InsChar2LIMS                 CONSTANT tc_util.TTlgType := 'InsChar2LIMS';
LEN_InsChar2LIMS                 CONSTANT INTEGER            := 498;
TLG_HeaderTlg                    CONSTANT tc_util.TTlgType := 'HeaderTlg';
LEN_HeaderTlg                    CONSTANT INTEGER            := 74;

vgBuf_ tc_csvbuf.TBuffer;
-- user type: TypeHeader
TYPE TTypeHeader IS RECORD
(
  TelegramType VARCHAR2(20),
  TelegramLength VARCHAR2(6),
  Sender VARCHAR2(8),
  Receiver VARCHAR2(8),
  TelegramSeqNo VARCHAR2(10),
  -- Original name: TimeStamp
  vTimeStamp DATE,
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

-- user type: TypeInsChar2MES
TYPE TTypeInsChar2MES IS RECORD
(
  MsgID NUMBER,
  RelID NUMBER,
  OperationNumber VARCHAR2(20),
  OperationText VARCHAR2(255),
  Direction VARCHAR2(16),
  Angle NUMBER,
  CharacteristicNumber VARCHAR2(8),
  CharacteristicText VARCHAR2(40),
  CharacteristicType VARCHAR2(3),
  ToleranceUpper NUMBER,
  ToleranceLower NUMBER,
  WorkCenterID VARCHAR2(10),
  InitialValue VARCHAR2(20),
  ResultValue VARCHAR2(16),
  ResultCode VARCHAR2(4),
  ResultCodeDesc VARCHAR2(40),
  unit VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeInsChar2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeInsChar2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeInsChar2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeInsChar2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: TypeInsChar2LIMS
TYPE TTypeInsChar2LIMS IS RECORD
(
  MsgID NUMBER,
  RelID NUMBER,
  OperationNumber VARCHAR2(20),
  OperationText VARCHAR2(255),
  Direction VARCHAR2(16),
  Angle NUMBER,
  CharacteristicNumber VARCHAR2(8),
  CharacteristicText VARCHAR2(40),
  CharacteristicType VARCHAR2(3),
  ToleranceUpper NUMBER,
  ToleranceLower NUMBER,
  WorkCenterID VARCHAR2(10),
  Accuracy VARCHAR2(1),
  Norm VARCHAR2(50),
  unit VARCHAR2(20)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTypeInsChar2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTypeInsChar2LIMS,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TTypeInsChar2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TTypeInsChar2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: SampleReceipt2MES
TYPE TSampleReceipt2MES IS RECORD
(
  MsgID NUMBER,
  RelID NUMBER,
  State VARCHAR2(1),
  Deq_Time DATE,
  Header TTypeHeader,
  SampleId VARCHAR2(10),
  Flag VARCHAR2(20),
  ReasonCode VARCHAR2(10),
  ReasonText VARCHAR2(40),
  LabOperator VARCHAR2(2),
  Remark VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TSampleReceipt2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TSampleReceipt2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TSampleReceipt2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TSampleReceipt2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: TestResults2MES
TYPE TTestResults2MES IS RECORD
(
  MsgID NUMBER,
  RelID NUMBER,
  State VARCHAR2(1),
  Deq_Time DATE,
  Header TTypeHeader,
  SampleId VARCHAR2(40),
  EventTime DATE,
  LabOperator VARCHAR2(64),
  CountInsChar NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TTestResults2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TTestResults2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TTestResults2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TTestResults2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: InsChar2MES
TYPE TInsChar2MES IS RECORD
(
  MsgID NUMBER,
  RelID NUMBER,
  InsCharData TTypeInsChar2MES
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TInsChar2MES,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TInsChar2MES,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TInsChar2MES,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TInsChar2MES,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ReqResults2LIMS
TYPE TReqResults2LIMS IS RECORD
(
  MsgID NUMBER,
  RelID NUMBER,
  State VARCHAR2(1),
  Deq_Time DATE,
  Header TTypeHeader,
  SampleId VARCHAR2(40)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TReqResults2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TReqResults2LIMS,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TReqResults2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TReqResults2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: SampleTaken2LIMS
TYPE TSampleTaken2LIMS IS RECORD
(
  MsgID NUMBER,
  RelID NUMBER,
  State VARCHAR2(1),
  Deq_Time DATE,
  Header TTypeHeader,
  SampleId VARCHAR2(40),
  EventTime DATE,
  Inspector VARCHAR2(20),
  LineId VARCHAR2(10),
  LocalId VARCHAR2(40),
  MatType VARCHAR2(2),
  SteelGrade VARCHAR2(10),
  FirstSamplingFlag VARCHAR2(1),
  -- Original name: Length
  vLength NUMBER,
  Width NUMBER,
  Thickness NUMBER,
  SamplePosition VARCHAR2(1),
  Comments VARCHAR2(50),
  CountInsChar NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TSampleTaken2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TSampleTaken2LIMS,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TSampleTaken2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TSampleTaken2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: SampleMedium2LIMS
TYPE TSampleMedium2LIMS IS RECORD
(
  MsgID NUMBER,
  RelID NUMBER,
  State VARCHAR2(1),
  Deq_Time DATE,
  Header TTypeHeader,
  SampleId VARCHAR2(40),
  EventTime DATE,
  IncomingInsFlag VARCHAR2(1),
  Inspector VARCHAR2(20),
  LineId VARCHAR2(10),
  MatId VARCHAR2(40),
  MatDesc VARCHAR2(80),
  PlaceCode VARCHAR2(2),
  PlaceDesc VARCHAR2(20),
  Comments VARCHAR2(50),
  CountInsChar NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TSampleMedium2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TSampleMedium2LIMS,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TSampleMedium2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TSampleMedium2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: InsChar2LIMS
TYPE TInsChar2LIMS IS RECORD
(
  MsgID NUMBER,
  RelID NUMBER,
  InsCharData TTypeInsChar2LIMS
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf.TBuffer,
  pio_rec IN OUT TInsChar2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TInsChar2LIMS,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TInsChar2LIMS,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TInsChar2LIMS,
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
