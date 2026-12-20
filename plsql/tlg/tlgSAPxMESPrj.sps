CREATE OR REPLACE PACKAGE tlgSAPxMESPrj
AS
-- ===========================================================================
-- PACKAGE:     tlgSAPxMESPrj
-- 
-- DESCRIPTION: TAM (Telegram Access Model) Library
-- 
-- HISTORY:     Generated on Thu Oct 31 14:11:40 CST 2013
-- 
-- ===========================================================================

-- Constants for telegram types
TLG_MatMasterRcv                 CONSTANT tc_util.TTlgType := 'MatMasterRcv';
LEN_MatMasterRcv                 CONSTANT INTEGER            := 1256;
TLG_ClassRcv                     CONSTANT tc_util.TTlgType := 'ClassRcv';
LEN_ClassRcv                     CONSTANT INTEGER            := 1157;
TLG_CustomerRcv                  CONSTANT tc_util.TTlgType := 'CustomerRcv';
LEN_CustomerRcv                  CONSTANT INTEGER            := 1715;
TLG_CustOrdRcv                   CONSTANT tc_util.TTlgType := 'CustOrdRcv';
LEN_CustOrdRcv                   CONSTANT INTEGER            := 2619;
TLG_CustordChangeSnd             CONSTANT tc_util.TTlgType := 'CustordChangeSnd';
LEN_CustordChangeSnd             CONSTANT INTEGER            := 2790;
TLG_CustordChangeAnw             CONSTANT tc_util.TTlgType := 'CustordChangeAnw';
LEN_CustordChangeAnw             CONSTANT INTEGER            := 3014;
TLG_CustOrdCloseRcv              CONSTANT tc_util.TTlgType := 'CustOrdCloseRcv';
LEN_CustOrdCloseRcv              CONSTANT INTEGER            := 812;
TLG_POCreateSnd                  CONSTANT tc_util.TTlgType := 'POCreateSnd';
LEN_POCreateSnd                  CONSTANT INTEGER            := 1793;
TLG_POCreateAnw                  CONSTANT tc_util.TTlgType := 'POCreateAnw';
LEN_POCreateAnw                  CONSTANT INTEGER            := 1357;
TLG_POConfSnd                    CONSTANT tc_util.TTlgType := 'POConfSnd';
LEN_POConfSnd                    CONSTANT INTEGER            := 1096;
TLG_POConfAnw                    CONSTANT tc_util.TTlgType := 'POConfAnw';
LEN_POConfAnw                    CONSTANT INTEGER            := 1834;
TLG_POConfCancelSnd              CONSTANT tc_util.TTlgType := 'POConfCancelSnd';
LEN_POConfCancelSnd              CONSTANT INTEGER            := 823;
TLG_POConfCancelAnw              CONSTANT tc_util.TTlgType := 'POConfCancelAnw';
LEN_POConfCancelAnw              CONSTANT INTEGER            := 1834;
TLG_POTechCompleteSnd            CONSTANT tc_util.TTlgType := 'POTechCompleteSnd';
LEN_POTechCompleteSnd            CONSTANT INTEGER            := 812;
TLG_POTechCompleteAnw            CONSTANT tc_util.TTlgType := 'POTechCompleteAnw';
LEN_POTechCompleteAnw            CONSTANT INTEGER            := 1921;
TLG_DummyCreateSnd               CONSTANT tc_util.TTlgType := 'DummyCreateSnd';
LEN_DummyCreateSnd               CONSTANT INTEGER            := 902;
TLG_DummyCreateAnw               CONSTANT tc_util.TTlgType := 'DummyCreateAnw';
LEN_DummyCreateAnw               CONSTANT INTEGER            := 1345;
TLG_PurchOrderRcv                CONSTANT tc_util.TTlgType := 'PurchOrderRcv';
LEN_PurchOrderRcv                CONSTANT INTEGER            := 1213;
TLG_PurchOrderCreateSnd          CONSTANT tc_util.TTlgType := 'PurchOrderCreateSnd';
LEN_PurchOrderCreateSnd          CONSTANT INTEGER            := 1235;
TLG_PurchOrderCreateAnw          CONSTANT tc_util.TTlgType := 'PurchOrderCreateAnw';
LEN_PurchOrderCreateAnw          CONSTANT INTEGER            := 1345;
TLG_GoodsMvmtRcv                 CONSTANT tc_util.TTlgType := 'GoodsMvmtRcv';
LEN_GoodsMvmtRcv                 CONSTANT INTEGER            := 1277;
TLG_GoodsMvmtCreateSnd           CONSTANT tc_util.TTlgType := 'GoodsMvmtCreateSnd';
LEN_GoodsMvmtCreateSnd           CONSTANT INTEGER            := 1083;
TLG_GoodsMvmtCreateAnw           CONSTANT tc_util.TTlgType := 'GoodsMvmtCreateAnw';
LEN_GoodsMvmtCreateAnw           CONSTANT INTEGER            := 1345;
TLG_MatAnnounceRcv               CONSTANT tc_util.TTlgType := 'MatAnnounceRcv';
LEN_MatAnnounceRcv               CONSTANT INTEGER            := 1223;
TLG_BatchCharsRcv                CONSTANT tc_util.TTlgType := 'BatchCharsRcv';
LEN_BatchCharsRcv                CONSTANT INTEGER            := 974;
TLG_BatchCharsGetDetailReq       CONSTANT tc_util.TTlgType := 'BatchCharsGetDetailReq';
LEN_BatchCharsGetDetailReq       CONSTANT INTEGER            := 825;
TLG_BatchCharsGetDetailRcv       CONSTANT tc_util.TTlgType := 'BatchCharsGetDetailRcv';
LEN_BatchCharsGetDetailRcv       CONSTANT INTEGER            := 1526;
TLG_BatchCharsSnd                CONSTANT tc_util.TTlgType := 'BatchCharsSnd';
LEN_BatchCharsSnd                CONSTANT INTEGER            := 974;
TLG_BatchCharsChangeAnw          CONSTANT tc_util.TTlgType := 'BatchCharsChangeAnw';
LEN_BatchCharsChangeAnw          CONSTANT INTEGER            := 1345;
TLG_ConsumpSnd                   CONSTANT tc_util.TTlgType := 'ConsumpSnd';
LEN_ConsumpSnd                   CONSTANT INTEGER            := 962;
TLG_DeliveryOrderRcv             CONSTANT tc_util.TTlgType := 'DeliveryOrderRcv';
LEN_DeliveryOrderRcv             CONSTANT INTEGER            := 1100;
TLG_PickConfSnd                  CONSTANT tc_util.TTlgType := 'PickConfSnd';
LEN_PickConfSnd                  CONSTANT INTEGER            := 1100;
TLG_PickConfAnw                  CONSTANT tc_util.TTlgType := 'PickConfAnw';
LEN_PickConfAnw                  CONSTANT INTEGER            := 1345;
TLG_LoadInstrRcv                 CONSTANT tc_util.TTlgType := 'LoadInstrRcv';
LEN_LoadInstrRcv                 CONSTANT INTEGER            := 977;
TLG_LoadConfSnd                  CONSTANT tc_util.TTlgType := 'LoadConfSnd';
LEN_LoadConfSnd                  CONSTANT INTEGER            := 977;
TLG_LoadConfAnw                  CONSTANT tc_util.TTlgType := 'LoadConfAnw';
LEN_LoadConfAnw                  CONSTANT INTEGER            := 1345;

vgBuf_ tc_csvbuf2.TBuffer;
-- user type: SAPHEADER
TYPE TSAPHEADER IS RECORD
(
  TLGNAME VARCHAR2(30),
  TLGID VARCHAR2(30),
  DATESEND VARCHAR2(10),
  TIMESEND VARCHAR2(8),
  SENDER VARCHAR2(10),
  RECEIVER VARCHAR2(10),
  STATUS VARCHAR2(3),
  ERRORID VARCHAR2(25),
  ERRINFO VARCHAR2(255),
  FREEUSE1 VARCHAR2(80),
  FREEUSE2 VARCHAR2(80),
  FREEUSE3 VARCHAR2(80),
  FREEUSE4 VARCHAR2(80),
  FREEUSE5 VARCHAR2(80),
  XCONTROLID VARCHAR2(12)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TSAPHEADER,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TSAPHEADER,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TSAPHEADER,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TSAPHEADER,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_MAT_CHAR
TYPE TZ_MAT_CHAR IS RECORD
(
  MATERIAL VARCHAR2(18),
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_MAT_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_MAT_CHAR,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_MAT_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_MAT_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_MATDET
TYPE TZ_MATDET IS RECORD
(
  MATERIAL VARCHAR2(18),
  PLANT VARCHAR2(4),
  PUR_GROUP VARCHAR2(3),
  ISSUE_UNIT VARCHAR2(3),
  MATERIAL_EXT VARCHAR2(40),
  MATERIAL_VERS VARCHAR2(10),
  STORAGE_LOCATION VARCHAR2(4),
  MATL_DESC VARCHAR2(40),
  MATL_TYPE VARCHAR2(4),
  MATL_GROUP VARCHAR2(9),
  BASE_UOM VARCHAR2(3),
  SIZE_DIM VARCHAR2(32),
  DELETION_FLAG VARCHAR2(1),
  ZDENSITY VARCHAR2(32),
  LAB_DESIGN VARCHAR2(3),
  GRADE VARCHAR2(20),
  XCHAR VARCHAR2(1),
  STDPD VARCHAR2(18),
  CREATED_ON VARCHAR2(10),
  CREATED_BY VARCHAR2(12),
  LAST_CHNGE VARCHAR2(10),
  CHANGED_BY VARCHAR2(12),
  Division VARCHAR2(2)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_MATDET,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_MATDET,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_MATDET,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_MATDET,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_CHARVALUE
TYPE TZ_CHARVALUE IS RECORD
(
  ATNAM VARCHAR2(30),
  LANGU_ISO VARCHAR2(2),
  ATWTB VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  -- Original name: FUNCTION
  vFunction VARCHAR2(1)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_CHARVALUE,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_CHARVALUE,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_CHARVALUE,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_CHARVALUE,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_CHAR
TYPE TZ_CHAR IS RECORD
(
  ATNAM VARCHAR2(30),
  ATBEZ VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(3),
  PAR_GROUP VARCHAR2(2),
  ATCOD VARCHAR2(2)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_CHAR,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_CUSTOMER_CHAR
TYPE TZ_CUSTOMER_CHAR IS RECORD
(
  KUNNR VARCHAR2(10),
  ATNAM VARCHAR2(30),
  ATBEZ VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_CUSTOMER_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_CUSTOMER_CHAR,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_CUSTOMER_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_CUSTOMER_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_CUSTOMER
TYPE TZ_CUSTOMER IS RECORD
(
  KUNNR VARCHAR2(10),
  NAME1 VARCHAR2(100),
  NAME2 VARCHAR2(100),
  KTOKD VARCHAR2(4),
  STCD1 VARCHAR2(40),
  LAND1 VARCHAR2(3),
  ORT01 VARCHAR2(40),
  PSTLZ VARCHAR2(10),
  STRAS1 VARCHAR2(40),
  STRAS2 VARCHAR2(40),
  STRAS3 VARCHAR2(40),
  TELFX VARCHAR2(40),
  TELF1 VARCHAR2(40),
  TELBX VARCHAR2(255),
  LOEVM VARCHAR2(1)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_CUSTOMER,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_CUSTOMER,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_CUSTOMER,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_CUSTOMER,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_CUSTORD_ITEM_CHAR
TYPE TZ_CUSTORD_ITEM_CHAR IS RECORD
(
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(8),
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  EINHT VARCHAR2(3),
  ATCOD VARCHAR2(2),
  ZSPECIAL NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_CUSTORD_ITEM_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_CUSTORD_ITEM_CHAR,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_CUSTORD_ITEM_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_CUSTORD_ITEM_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: ZPSI205
TYPE TZPSI205 IS RECORD
(
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(8),
  ETENR VARCHAR2(4),
  EDATU VARCHAR2(10),
  EZEIT VARCHAR2(8),
  MBDAT VARCHAR2(10),
  ZDDQPROD VARCHAR2(10),
  ZDDQPRODFC VARCHAR2(10),
  ZDDQSSC VARCHAR2(10),
  ZSSCPERIOD NUMBER,
  ZDDQBSPO VARCHAR2(10),
  WADAT VARCHAR2(10),
  WMENG NUMBER,
  VRKME VARCHAR2(3),
  BMENG NUMBER,
  LIFSP VARCHAR2(2)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZPSI205,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZPSI205,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZPSI205,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZPSI205,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_CUSTORD_ITEM
TYPE TZPSI205Arr IS TABLE OF TZPSI205 INDEX BY BINARY_INTEGER;
TYPE TZ_CUSTORD_ITEM_CHARArr IS TABLE OF TZ_CUSTORD_ITEM_CHAR INDEX BY BINARY_INTEGER;
TYPE TZ_CUSTORD_ITEM IS RECORD
(
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(8),
  ERDAT VARCHAR2(10),
  ERZET VARCHAR2(8),
  ERNAM VARCHAR2(12),
  AEDAT VARCHAR2(10),
  MATNR VARCHAR2(18),
  CLASS VARCHAR2(20),
  WMENG NUMBER,
  EDATU VARCHAR2(10),
  VSMENG NUMBER,
  UNTTO NUMBER,
  UEBTO NUMBER,
  VRKME VARCHAR2(3),
  CUOBJ VARCHAR2(10),
  ROUTE VARCHAR2(6),
  CountZVBEP INT,
  ZVBEP TZPSI205Arr,
  CountORDERITEM_CHARS INT,
  ORDERITEM_CHARS TZ_CUSTORD_ITEM_CHARArr,
  ZFunction VARCHAR2(1),
  GBSTA VARCHAR2(1),
  ABGRU VARCHAR2(1),
  LPRIO NUMBER,
  WERKS VARCHAR2(4),
  LGORT VARCHAR2(5),
  VSTEL VARCHAR2(6),
  ZEXPROCESS VARCHAR2(2),
  ZFEARESULT VARCHAR2(2),
  ZFEAREASON VARCHAR2(1024),
  ZTRIALREF VARCHAR2(20),
  ZGNWTYP VARCHAR2(1),
  KUNWE VARCHAR2(10),
  ZSOISTATUS VARCHAR2(2),
  KDMAT VARCHAR2(35),
  ARKTX VARCHAR2(40),
  POSEX VARCHAR2(6),
  ZSSCWIPWGT NUMBER,
  MEINS VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_CUSTORD_ITEM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_CUSTORD_ITEM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_CUSTORD_ITEM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_CUSTORD_ITEM,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_CUSTORD_HEADER
TYPE TZ_CUSTORD_HEADER IS RECORD
(
  VBELN VARCHAR2(10),
  VBTYP VARCHAR2(1),
  AUART VARCHAR2(4),
  ERNAM VARCHAR2(12),
  ERDAT VARCHAR2(10),
  AEDAT VARCHAR2(10),
  VKORG VARCHAR2(4),
  VTWEG VARCHAR2(2),
  SPART VARCHAR2(2),
  VKBUR VARCHAR2(4),
  VSBED VARCHAR2(2),
  KUNNR VARCHAR2(10),
  VDATU VARCHAR2(10),
  GUEBG VARCHAR2(10),
  GUEEN VARCHAR2(10),
  BSTNK VARCHAR2(20),
  BSARK VARCHAR2(4),
  BSTDK VARCHAR2(10),
  ZFunction VARCHAR2(1),
  SPSTG VARCHAR2(1),
  ABSTK VARCHAR2(1),
  GBSTK VARCHAR2(1),
  ZTECH VARCHAR2(1),
  LIFSK VARCHAR2(1),
  CMPSA VARCHAR2(1),
  KUNWE VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_CUSTORD_HEADER,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_CUSTORD_HEADER,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_CUSTORD_HEADER,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_CUSTORD_HEADER,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: BAPIRET2
TYPE TBAPIRET2 IS RECORD
(
  -- Original name: TYPE
  vType VARCHAR2(1),
  ID VARCHAR2(20),
  -- Original name: NUMBER
  vNumber VARCHAR2(3),
  MESSAGE VARCHAR2(220),
  LOG_NO VARCHAR2(20),
  LOG_MSG_NO VARCHAR2(6),
  MESSAGE_V1 VARCHAR2(50),
  MESSAGE_V2 VARCHAR2(50),
  MESSAGE_V3 VARCHAR2(50),
  MESSAGE_V4 VARCHAR2(50),
  -- Original name: PARAMETER
  vParameter VARCHAR2(32),
  -- Original name: ROW
  vRow NUMBER,
  FIELD VARCHAR2(30),
  SYSTEM VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TBAPIRET2,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TBAPIRET2,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TBAPIRET2,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TBAPIRET2,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: BAPI_ORDER_KEY
TYPE TBAPI_ORDER_KEY IS RECORD
(
  ORDER_NUMBER VARCHAR2(12)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TBAPI_ORDER_KEY,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TBAPI_ORDER_KEY,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TBAPI_ORDER_KEY,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TBAPI_ORDER_KEY,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_COMPONENT_CHAR
TYPE TZ_COMPONENT_CHAR IS RECORD
(
  ORDER_NUMBER VARCHAR2(12),
  ORDER_ITEM_NUMBER VARCHAR2(4),
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_COMPONENT_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_COMPONENT_CHAR,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_COMPONENT_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_COMPONENT_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_COMPONENT
TYPE TZ_COMPONENT IS RECORD
(
  ORDER_NUMBER VARCHAR2(12),
  ORDER_ITEM_NUMBER VARCHAR2(4),
  MATERIAL VARCHAR2(40),
  BATCH VARCHAR2(10),
  PLANT VARCHAR2(4),
  STORAGE_LOCATION VARCHAR2(4),
  QUANTITY NUMBER,
  BASE_UNIT VARCHAR2(3),
  RESERV_NO VARCHAR2(10),
  RES_ITEM VARCHAR2(4),
  OPERATION_NUMBER VARCHAR2(4),
  SUB_NUMBER VARCHAR2(4)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_COMPONENT,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_COMPONENT,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_COMPONENT,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_COMPONENT,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_OPERATION_CHAR
TYPE TZ_OPERATION_CHAR IS RECORD
(
  ORDER_NUMBER VARCHAR2(12),
  OPERATION_NUMBER VARCHAR2(4),
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_OPERATION_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_OPERATION_CHAR,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_OPERATION_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_OPERATION_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_OPERATION
TYPE TZ_OPERATION IS RECORD
(
  ORDER_NUMBER VARCHAR2(12),
  PLANT VARCHAR2(20),
  ROUTING_NO VARCHAR2(10),
  OPERATION_NUMBER VARCHAR2(4),
  SUB_NUMBER VARCHAR2(4),
  -- Original name: RESOURCE
  vResource VARCHAR2(8),
  SEQUENCE_NO VARCHAR2(6),
  CONF_NO NUMBER,
  QUANTITY NUMBER,
  SCRAP NUMBER,
  UNIT VARCHAR2(3),
  -- Original name: DURATION
  vDuration NUMBER,
  DURATION_UNIT VARCHAR2(3),
  START_DATE VARCHAR2(10),
  START_TIME VARCHAR2(8),
  FINISH_DATE VARCHAR2(10),
  FINISH_TIME VARCHAR2(8),
  DESCRIPTION VARCHAR2(40),
  DESCRIPTION2 VARCHAR2(40),
  ACTIVITY_TYPE_1 VARCHAR2(6),
  ACTIVITY_TYPE_2 VARCHAR2(6),
  ACTIVITY_TYPE_3 VARCHAR2(6),
  ACTIVITY_TYPE_4 VARCHAR2(6),
  ACTIVITY_TYPE_5 VARCHAR2(6),
  ACTIVITY_TYPE_6 VARCHAR2(6),
  CONTROL_KEY VARCHAR2(4)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_OPERATION,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_OPERATION,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_OPERATION,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_OPERATION,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_ORDER_HEADER_CHAR
TYPE TZ_ORDER_HEADER_CHAR IS RECORD
(
  AUFNR VARCHAR2(12),
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_ORDER_HEADER_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_ORDER_HEADER_CHAR,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_ORDER_HEADER_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_ORDER_HEADER_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_PP_ORDER_CREATE
TYPE TZ_PP_ORDER_CREATE IS RECORD
(
  ORDER_NUMBER VARCHAR2(12),
  MATERIAL VARCHAR2(18),
  PLANT VARCHAR2(4),
  ORDER_TYPE VARCHAR2(4),
  BASIC_START_DATE VARCHAR2(10),
  BASIC_START_TIME VARCHAR2(8),
  BASIC_FINISH_DATE VARCHAR2(10),
  BASIC_FINISH_TIME VARCHAR2(8),
  QUANTITY NUMBER,
  QUANTITY_UOM VARCHAR2(3),
  SALES_ORDER VARCHAR2(10),
  SALES_ORDER_ITEM VARCHAR2(6)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_PP_ORDER_CREATE,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_PP_ORDER_CREATE,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_PP_ORDER_CREATE,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_PP_ORDER_CREATE,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: BAPI_ORDER_RETURN
TYPE TBAPI_ORDER_RETURN IS RECORD
(
  -- Original name: TYPE
  vType VARCHAR2(1),
  ID VARCHAR2(20),
  -- Original name: NUMBER
  vNumber VARCHAR2(3),
  MESSAGE VARCHAR2(220),
  LOG_NO VARCHAR2(20),
  LOG_MSG_NO VARCHAR2(6),
  MESSAGE_V1 VARCHAR2(50),
  MESSAGE_V2 VARCHAR2(50),
  MESSAGE_V3 VARCHAR2(50),
  MESSAGE_V4 VARCHAR2(50),
  -- Original name: PARAMETER
  vParameter VARCHAR2(32),
  -- Original name: ROW
  vRow NUMBER,
  FIELD VARCHAR2(30),
  SYSTEM VARCHAR2(10),
  ORDER_NUMBER VARCHAR2(12)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TBAPI_ORDER_RETURN,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TBAPI_ORDER_RETURN,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TBAPI_ORDER_RETURN,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TBAPI_ORDER_RETURN,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_PP_TIMETICKET
TYPE TZ_PP_TIMETICKET IS RECORD
(
  ORDER_NUMBER VARCHAR2(12),
  SEQUENCE_NO NUMBER,
  CONF_NO VARCHAR2(10),
  OPERATION_NUMBER VARCHAR2(4),
  SUB_NUMBER VARCHAR2(4),
  FIN_CONF VARCHAR2(1),
  CLEAR_RES VARCHAR2(1),
  POSTG_DATE VARCHAR2(10),
  CONF_TEXT VARCHAR2(40),
  PLANT VARCHAR2(4),
  -- Original name: RESOURCE
  vResource VARCHAR2(8),
  CONF_QUAN_UNIT VARCHAR2(3),
  CONF_QUAN_UNIT_ISO VARCHAR2(3),
  YIELD NUMBER,
  UNIT VARCHAR2(3),
  SCRAP NUMBER,
  CONF_ACTI_UNIT1 VARCHAR2(3),
  CONF_ACTI_UNIT1_ISO VARCHAR2(3),
  CONF_ACTIVITY1 NUMBER,
  CONF_ACTI_UNIT2 VARCHAR2(3),
  CONF_ACTI_UNIT2_ISO VARCHAR2(3),
  CONF_ACTIVITY2 NUMBER,
  CONF_ACTI_UNIT3 VARCHAR2(3),
  CONF_ACTI_UNIT3_ISO VARCHAR2(3),
  CONF_ACTIVITY3 NUMBER,
  CONF_ACTI_UNIT4 VARCHAR2(3),
  CONF_ACTI_UNIT4_ISO VARCHAR2(3),
  CONF_ACTIVITY4 NUMBER,
  CONF_ACTI_UNIT5 VARCHAR2(3),
  CONF_ACTI_UNIT5_ISO VARCHAR2(3),
  CONF_ACTIVITY5 NUMBER,
  CONF_ACTI_UNIT6 VARCHAR2(3),
  CONF_ACTI_UNIT6_ISO VARCHAR2(3),
  CONF_ACTIVITY6 NUMBER,
  START_DATE VARCHAR2(10),
  START_TIME VARCHAR2(8),
  FIN_DATE VARCHAR2(10),
  FIN_TIME VARCHAR2(8)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_PP_TIMETICKET,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_PP_TIMETICKET,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_PP_TIMETICKET,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_PP_TIMETICKET,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: BAPI_CORU_RETURN
TYPE TBAPI_CORU_RETURN IS RECORD
(
  -- Original name: TYPE
  vType VARCHAR2(1),
  ID VARCHAR2(20),
  -- Original name: NUMBER
  vNumber VARCHAR2(3),
  MESSAGE VARCHAR2(220),
  LOG_NO VARCHAR2(20),
  LOG_MSG_NO VARCHAR2(6),
  MESSAGE_V1 VARCHAR2(50),
  MESSAGE_V2 VARCHAR2(50),
  MESSAGE_V3 VARCHAR2(50),
  MESSAGE_V4 VARCHAR2(50),
  -- Original name: PARAMETER
  vParameter VARCHAR2(32),
  -- Original name: ROW
  vRow NUMBER,
  FIELD VARCHAR2(30),
  SYSTEM VARCHAR2(10),
  FLG_LOCKED VARCHAR2(1),
  CONF_NO VARCHAR2(10),
  CONF_CNT VARCHAR2(8)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TBAPI_CORU_RETURN,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TBAPI_CORU_RETURN,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TBAPI_CORU_RETURN,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TBAPI_CORU_RETURN,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: BAPIRET1
TYPE TBAPIRET1 IS RECORD
(
  -- Original name: TYPE
  vType VARCHAR2(1),
  ID VARCHAR2(20),
  -- Original name: NUMBER
  vNumber VARCHAR2(3),
  MESSAGE VARCHAR2(220),
  LOG_NO VARCHAR2(20),
  LOG_MSG_NO VARCHAR2(6),
  MESSAGE_V1 VARCHAR2(50),
  MESSAGE_V2 VARCHAR2(50),
  MESSAGE_V3 VARCHAR2(50),
  MESSAGE_V4 VARCHAR2(50)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TBAPIRET1,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TBAPIRET1,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TBAPIRET1,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TBAPIRET1,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_GOODSRECEIPT
TYPE TZ_GOODSRECEIPT IS RECORD
(
  MATERIAL VARCHAR2(18),
  PLANT VARCHAR2(4),
  BATCH VARCHAR2(10),
  QUANTITY NUMBER,
  BASE_UOM VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_GOODSRECEIPT,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_GOODSRECEIPT,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_GOODSRECEIPT,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_GOODSRECEIPT,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_GOODSCONSUM
TYPE TZ_GOODSCONSUM IS RECORD
(
  MATERIAL VARCHAR2(18),
  PLANT VARCHAR2(4),
  BATCH VARCHAR2(10),
  QUANTITY NUMBER,
  BASE_UOM VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_GOODSCONSUM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_GOODSCONSUM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_GOODSCONSUM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_GOODSCONSUM,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_POITEM_CHAR
TYPE TZ_POITEM_CHAR IS RECORD
(
  EBELN VARCHAR2(10),
  EBELP NUMBER,
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  EINHT VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_POITEM_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_POITEM_CHAR,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_POITEM_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_POITEM_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_POITEM
TYPE TZ_POITEM IS RECORD
(
  EBELN VARCHAR2(10),
  EBELP NUMBER,
  PSTYP VARCHAR2(1),
  MATNR VARCHAR2(18),
  TXZ01 VARCHAR2(40),
  MENGE NUMBER,
  MEINS VARCHAR2(3),
  EEIND VARCHAR2(10),
  WERKS VARCHAR2(4),
  LGORT VARCHAR2(4),
  INSMK VARCHAR2(1),
  UEBTO NUMBER,
  UEBTK VARCHAR2(1),
  UNTTO NUMBER,
  AUFNR VARCHAR2(12),
  VBELN VARCHAR2(10),
  VBELP VARCHAR2(6),
  BANFN VARCHAR2(10),
  BNFPO VARCHAR2(5),
  LOEVM VARCHAR2(1),
  ELIKZ VARCHAR2(1)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_POITEM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_POITEM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_POITEM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_POITEM,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_POHEADER
TYPE TZ_POHEADER IS RECORD
(
  EBELN VARCHAR2(10),
  AEDAT VARCHAR2(10),
  LIFNR VARCHAR2(10),
  NAME1 VARCHAR2(40),
  BUKRS VARCHAR2(4),
  BSTYP VARCHAR2(1),
  BSART VARCHAR2(4),
  LOEVM VARCHAR2(1)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_POHEADER,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_POHEADER,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_POHEADER,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_POHEADER,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_PRCOMPONENT
TYPE TZ_PRCOMPONENT IS RECORD
(
  BANFN VARCHAR2(10),
  BNFPO VARCHAR2(5),
  ORDER_ITEM_NUMBER VARCHAR2(4),
  MATERIAL VARCHAR2(40),
  BATCH VARCHAR2(10),
  PLANT VARCHAR2(4),
  STORAGE_LOCATION VARCHAR2(4),
  QUANTITY NUMBER,
  BASE_UNIT VARCHAR2(3),
  VBELN VARCHAR2(10),
  VBELP VARCHAR2(8)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_PRCOMPONENT,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_PRCOMPONENT,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_PRCOMPONENT,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_PRCOMPONENT,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_PRITEM_CHAR
TYPE TZ_PRITEM_CHAR IS RECORD
(
  BANFN VARCHAR2(10),
  BNFPO VARCHAR2(5),
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  EINHT VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_PRITEM_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_PRITEM_CHAR,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_PRITEM_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_PRITEM_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_PRITEM
TYPE TZ_PRITEM_CHARArr IS TABLE OF TZ_PRITEM_CHAR INDEX BY BINARY_INTEGER;
TYPE TZ_PRCOMPONENTArr IS TABLE OF TZ_PRCOMPONENT INDEX BY BINARY_INTEGER;
TYPE TZ_PRITEM IS RECORD
(
  BANFN VARCHAR2(10),
  BNFPO VARCHAR2(5),
  BSART VARCHAR2(4),
  PSTYP VARCHAR2(1),
  MATNR VARCHAR2(18),
  TXZ01 VARCHAR2(40),
  MENGE NUMBER,
  MEINS VARCHAR2(3),
  EEIND VARCHAR2(10),
  WERKS VARCHAR2(4),
  PUR_GROUP VARCHAR2(3),
  VBELN VARCHAR2(10),
  VBELP VARCHAR2(8),
  KNTTP VARCHAR2(1),
  CountZ_PRITEM_CHAR INT,
  Z_PRITEM_CHAR TZ_PRITEM_CHARArr,
  CountPRCOMPONENT INT,
  PRCOMPONENT TZ_PRCOMPONENTArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_PRITEM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_PRITEM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_PRITEM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_PRITEM,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_PRHEADER
TYPE TZ_PRHEADER IS RECORD
(
  BANFN VARCHAR2(10),
  TEXT VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_PRHEADER,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_PRHEADER,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_PRHEADER,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_PRHEADER,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_BATCH_CHAR
TYPE TZ_BATCH_CHAR IS RECORD
(
  BATCH VARCHAR2(10),
  MATERIAL VARCHAR2(18),
  PLANT VARCHAR2(4),
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_BATCH_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_BATCH_CHAR,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_BATCH_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_BATCH_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_BATCH_GENEALOGY
TYPE TZ_BATCH_GENEALOGY IS RECORD
(
  BATCH VARCHAR2(10),
  MATERIAL VARCHAR2(18),
  PLANT VARCHAR2(4),
  OLDBATCH VARCHAR2(10),
  OLDMATERIAL VARCHAR2(18),
  OLDPLANT VARCHAR2(4)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_BATCH_GENEALOGY,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_BATCH_GENEALOGY,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_BATCH_GENEALOGY,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_BATCH_GENEALOGY,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: BAPI2017GM_ITEM_CREATE
TYPE TBAPI2017GM_ITEM_CREATE IS RECORD
(
  MATERIAL VARCHAR2(18),
  PLANT VARCHAR2(4),
  STGE_LOC VARCHAR2(4),
  BATCH VARCHAR2(10),
  MOVE_TYPE VARCHAR2(3),
  STCK_TYPE VARCHAR2(1),
  SPEC_STOCK VARCHAR2(1),
  SALES_ORD VARCHAR2(10),
  S_ORD_ITEM VARCHAR2(6),
  PO_NUMBER VARCHAR2(10),
  PO_ITEM VARCHAR2(4),
  PSTYP VARCHAR2(1),
  NO_MORE_GR VARCHAR2(1),
  ITEM_TEXT VARCHAR2(50),
  ORDERID VARCHAR2(12),
  RESERV_NO VARCHAR2(10),
  RES_ITEM VARCHAR2(4),
  MOVE_MAT VARCHAR2(18),
  MOVE_PLANT VARCHAR2(4),
  MOVE_STLOC VARCHAR2(4),
  MOVE_BATCH VARCHAR2(10),
  MVT_IND VARCHAR2(1),
  REF_DATE VARCHAR2(10),
  VAL_SALES_ORD VARCHAR2(10),
  VAL_S_ORD_ITEM VARCHAR2(6),
  QUANTITY NUMBER,
  BASE_UOM VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TBAPI2017GM_ITEM_CREATE,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TBAPI2017GM_ITEM_CREATE,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TBAPI2017GM_ITEM_CREATE,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TBAPI2017GM_ITEM_CREATE,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: BAPI2017_GM_HEAD_01
TYPE TBAPI2017_GM_HEAD_01 IS RECORD
(
  PSTNG_DATE VARCHAR2(10),
  DOC_DATE VARCHAR2(10),
  HEADER_TXT VARCHAR2(25)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TBAPI2017_GM_HEAD_01,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TBAPI2017_GM_HEAD_01,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TBAPI2017_GM_HEAD_01,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TBAPI2017_GM_HEAD_01,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: BAPI2017_GM_CODE
TYPE TBAPI2017_GM_CODE IS RECORD
(
  GM_CODE VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TBAPI2017_GM_CODE,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TBAPI2017_GM_CODE,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TBAPI2017_GM_CODE,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TBAPI2017_GM_CODE,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_DEFECT
TYPE TZ_DEFECT IS RECORD
(
  MATERIAL VARCHAR2(18),
  BATCH VARCHAR2(10),
  PLANT VARCHAR2(4),
  COUNT_DEFECT NUMBER,
  FEKAT VARCHAR2(1),
  FEGRP VARCHAR2(8),
  FECOD VARCHAR2(4),
  DEFECTVAL VARCHAR2(4),
  XPOS_START NUMBER,
  XPOS_END NUMBER,
  YPOS_START NUMBER,
  YPOS_END NUMBER
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_DEFECT,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_DEFECT,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_DEFECT,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_DEFECT,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_MAT_ANNOUNCE_ITEM
TYPE TZ_MAT_ANNOUNCE_ITEM IS RECORD
(
  MATERIAL VARCHAR2(18),
  PLANT VARCHAR2(4),
  BATCH VARCHAR2(10),
  SALES_ORD VARCHAR2(10),
  S_ORD_ITEM VARCHAR2(6),
  VENDOR VARCHAR2(10),
  PO_NUMBER VARCHAR2(10),
  PO_ITEM VARCHAR2(4),
  QUANTITY NUMBER,
  BASE_UOM VARCHAR2(3),
  SHIPPING_DATE VARCHAR2(10),
  SHIPPING_TIME VARCHAR2(8),
  GR_DATE VARCHAR2(10),
  EX_BATCH VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_MAT_ANNOUNCE_ITEM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_MAT_ANNOUNCE_ITEM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_MAT_ANNOUNCE_ITEM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_MAT_ANNOUNCE_ITEM,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_CONSUMP_CHAR
TYPE TZ_CONSUMP_CHAR IS RECORD
(
  ATNAM VARCHAR2(30),
  ATWRT VARCHAR2(30),
  ATWTB VARCHAR2(30),
  ATNUM NUMBER,
  ATFLV NUMBER,
  ATFLB NUMBER,
  UNIT VARCHAR2(3)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_CONSUMP_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_CONSUMP_CHAR,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_CONSUMP_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_CONSUMP_CHAR,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_DELIVERYORDER_ITEM
TYPE TZ_DELIVERYORDER_ITEM IS RECORD
(
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(6),
  WERKS VARCHAR2(4),
  LGORT VARCHAR2(4),
  MATNR VARCHAR2(18),
  CHARG VARCHAR2(10),
  BRGEW NUMBER,
  NTGEW NUMBER,
  MEINS VARCHAR2(3),
  LFIMG NUMBER,
  VRKME VARCHAR2(3),
  ZSTATUS VARCHAR2(1)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_DELIVERYORDER_ITEM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_DELIVERYORDER_ITEM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_DELIVERYORDER_ITEM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_DELIVERYORDER_ITEM,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_DELIVERYORDER_HEAD
TYPE TZ_DELIVERYORDER_HEAD IS RECORD
(
  VBELN VARCHAR2(10),
  KUNNR VARCHAR2(10),
  KUNAG VARCHAR2(10),
  VKORG VARCHAR2(4),
  VSTEL VARCHAR2(4),
  VSBED VARCHAR2(2),
  ABLAB VARCHAR2(25),
  ROUTE VARCHAR2(6),
  LFDAT VARCHAR2(10),
  LFTM VARCHAR2(8),
  LFART VARCHAR2(4),
  BOLNR VARCHAR2(35),
  ZSTATUS VARCHAR2(1),
  ZNOTE VARCHAR2(60)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_DELIVERYORDER_HEAD,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_DELIVERYORDER_HEAD,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_DELIVERYORDER_HEAD,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_DELIVERYORDER_HEAD,
  pi_path IN VARCHAR2 :=''
)
;

-- user type: Z_LOADINSTR_ITEM
TYPE TZ_LOADINSTR_ITEM IS RECORD
(
  TKNUM VARCHAR2(10),
  VBELN VARCHAR2(10),
  POSNR VARCHAR2(6),
  WERKS VARCHAR2(4),
  LGORT VARCHAR2(4),
  MATNR VARCHAR2(18),
  CHARG VARCHAR2(10),
  BRGEW NUMBER,
  MEINS VARCHAR2(3),
  LFIMG NUMBER,
  VRKME VARCHAR2(3),
  VSART VARCHAR2(2),
  SIGNI VARCHAR2(20),
  ZPosition VARCHAR2(1),
  DPLBG VARCHAR2(10),
  UPLBG VARCHAR2(8),
  DPLEN VARCHAR2(10),
  UPLEN VARCHAR2(8),
  TDLNR VARCHAR2(10),
  ROUTE VARCHAR2(6),
  TPLST VARCHAR2(4)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TZ_LOADINSTR_ITEM,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TZ_LOADINSTR_ITEM,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pio_rec IN OUT TZ_LOADINSTR_ITEM,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  pi_rec IN TZ_LOADINSTR_ITEM,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: MatMasterRcv
TYPE TZ_MATDETArr IS TABLE OF TZ_MATDET INDEX BY BINARY_INTEGER;
TYPE TZ_MAT_CHARArr IS TABLE OF TZ_MAT_CHAR INDEX BY BINARY_INTEGER;
TYPE TMatMasterRcv IS RECORD
(
  HEADER TSAPHEADER,
  CountMATERIAL INT,
  MATERIAL TZ_MATDETArr,
  CountMATCHARS INT,
  MATCHARS TZ_MAT_CHARArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TMatMasterRcv,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TMatMasterRcv,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TMatMasterRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TMatMasterRcv,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ClassRcv
TYPE TZ_CHARArr IS TABLE OF TZ_CHAR INDEX BY BINARY_INTEGER;
TYPE TZ_CHARVALUEArr IS TABLE OF TZ_CHARVALUE INDEX BY BINARY_INTEGER;
TYPE TClassRcv IS RECORD
(
  HEADER TSAPHEADER,
  CLASS VARCHAR2(18),
  CLASSDESC VARCHAR2(40),
  KLART VARCHAR2(3),
  DELETION_FLAG VARCHAR2(1),
  CountChars INT,
  Chars TZ_CHARArr,
  CountCharValueList INT,
  CharValueList TZ_CHARVALUEArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TClassRcv,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TClassRcv,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TClassRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TClassRcv,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: CustomerRcv
TYPE TZ_CUSTOMER_CHARArr IS TABLE OF TZ_CUSTOMER_CHAR INDEX BY BINARY_INTEGER;
TYPE TCustomerRcv IS RECORD
(
  HEADER TSAPHEADER,
  CUSTOMER TZ_CUSTOMER,
  CountCUSTOMER_CHAR INT,
  CUSTOMER_CHAR TZ_CUSTOMER_CHARArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TCustomerRcv,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TCustomerRcv,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TCustomerRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TCustomerRcv,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: CustOrdRcv
TYPE TZ_CUSTORD_HEADERArr IS TABLE OF TZ_CUSTORD_HEADER INDEX BY BINARY_INTEGER;
TYPE TZ_CUSTORD_ITEMArr IS TABLE OF TZ_CUSTORD_ITEM INDEX BY BINARY_INTEGER;
TYPE TCustOrdRcv IS RECORD
(
  HEADER TSAPHEADER,
  CountORDER_HEADER INT,
  ORDER_HEADER TZ_CUSTORD_HEADERArr,
  CountORDER_ITEM INT,
  ORDER_ITEM TZ_CUSTORD_ITEMArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TCustOrdRcv,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TCustOrdRcv,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TCustOrdRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TCustOrdRcv,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: CustordChangeSnd
TYPE TCustordChangeSnd IS RECORD
(
  HEADER TSAPHEADER,
  CountORDER_HEADER INT,
  ORDER_HEADER TZ_CUSTORD_HEADERArr,
  CountORDER_ITEM INT,
  ORDER_ITEM TZ_CUSTORD_ITEMArr,
  CountORDER_CHARS INT,
  ORDER_CHARS TZ_CUSTORD_ITEM_CHARArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TCustordChangeSnd,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TCustordChangeSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TCustordChangeSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TCustordChangeSnd,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: CustordChangeAnw
TYPE TBAPIRET2Arr IS TABLE OF TBAPIRET2 INDEX BY BINARY_INTEGER;
TYPE TCustordChangeAnw IS RECORD
(
  HEADER TSAPHEADER,
  CountITEM INT,
  ITEM TZ_CUSTORD_ITEMArr,
  CountRETURN INT,
  -- Original name: RETURN
  vReturn TBAPIRET2Arr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TCustordChangeAnw,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TCustordChangeAnw,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TCustordChangeAnw,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TCustordChangeAnw,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: CustOrdCloseRcv
TYPE TBAPI_ORDER_KEYArr IS TABLE OF TBAPI_ORDER_KEY INDEX BY BINARY_INTEGER;
TYPE TCustOrdCloseRcv IS RECORD
(
  HEADER TSAPHEADER,
  SCOPE_COMPL_TECH VARCHAR2(1),
  IND_REOPEN VARCHAR2(1),
  CountORDERS INT,
  ORDERS TBAPI_ORDER_KEYArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TCustOrdCloseRcv,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TCustOrdCloseRcv,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TCustOrdCloseRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TCustOrdCloseRcv,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: POCreateSnd
TYPE TZ_PP_ORDER_CREATEArr IS TABLE OF TZ_PP_ORDER_CREATE INDEX BY BINARY_INTEGER;
TYPE TZ_ORDER_HEADER_CHARArr IS TABLE OF TZ_ORDER_HEADER_CHAR INDEX BY BINARY_INTEGER;
TYPE TZ_OPERATION_CHARArr IS TABLE OF TZ_OPERATION_CHAR INDEX BY BINARY_INTEGER;
TYPE TZ_COMPONENTArr IS TABLE OF TZ_COMPONENT INDEX BY BINARY_INTEGER;
TYPE TZ_COMPONENT_CHARArr IS TABLE OF TZ_COMPONENT_CHAR INDEX BY BINARY_INTEGER;
TYPE TPOCreateSnd IS RECORD
(
  HEADER TSAPHEADER,
  CountORDERDATA INT,
  ORDERDATA TZ_PP_ORDER_CREATEArr,
  CountORDER_HEADER_CHAR INT,
  ORDER_HEADER_CHAR TZ_ORDER_HEADER_CHARArr,
  OPERATION TZ_OPERATION,
  CountOPERATION_CHAR INT,
  OPERATION_CHAR TZ_OPERATION_CHARArr,
  CountCOMPONENT INT,
  COMPONENT TZ_COMPONENTArr,
  CountCOMPONENT_CHAR INT,
  COMPONENT_CHAR TZ_COMPONENT_CHARArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TPOCreateSnd,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPOCreateSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPOCreateSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPOCreateSnd,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: POCreateAnw
TYPE TBAPI_ORDER_RETURNArr IS TABLE OF TBAPI_ORDER_RETURN INDEX BY BINARY_INTEGER;
TYPE TPOCreateAnw IS RECORD
(
  HEADER TSAPHEADER,
  CountDETAIL_RETURN INT,
  DETAIL_RETURN TBAPI_ORDER_RETURNArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TPOCreateAnw,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPOCreateAnw,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPOCreateAnw,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPOCreateAnw,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: POConfSnd
TYPE TZ_PP_TIMETICKETArr IS TABLE OF TZ_PP_TIMETICKET INDEX BY BINARY_INTEGER;
TYPE TPOConfSnd IS RECORD
(
  HEADER TSAPHEADER,
  CountTIMETICKETS INT,
  TIMETICKETS TZ_PP_TIMETICKETArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TPOConfSnd,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPOConfSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPOConfSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPOConfSnd,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: POConfAnw
TYPE TBAPI_CORU_RETURNArr IS TABLE OF TBAPI_CORU_RETURN INDEX BY BINARY_INTEGER;
TYPE TPOConfAnw IS RECORD
(
  HEADER TSAPHEADER,
  -- Original name: RETURN
  vReturn TBAPIRET1,
  CountTT_RETURN INT,
  TT_RETURN TBAPI_CORU_RETURNArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TPOConfAnw,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPOConfAnw,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPOConfAnw,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPOConfAnw,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: POConfCancelSnd
TYPE TPOConfCancelSnd IS RECORD
(
  HEADER TSAPHEADER,
  ORDER_NUMBER VARCHAR2(12),
  CONF_NO VARCHAR2(10),
  CONF_CNT VARCHAR2(8)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TPOConfCancelSnd,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPOConfCancelSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPOConfCancelSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPOConfCancelSnd,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: POConfCancelAnw
TYPE TPOConfCancelAnw IS RECORD
(
  HEADER TSAPHEADER,
  -- Original name: RETURN
  vReturn TBAPIRET1,
  CountTT_RETURN INT,
  TT_RETURN TBAPI_CORU_RETURNArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TPOConfCancelAnw,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPOConfCancelAnw,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPOConfCancelAnw,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPOConfCancelAnw,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: POTechCompleteSnd
TYPE TPOTechCompleteSnd IS RECORD
(
  HEADER TSAPHEADER,
  SCOPE_COMPL_TECH VARCHAR2(1),
  IND_REOPEN VARCHAR2(1),
  CountORDERS INT,
  ORDERS TBAPI_ORDER_KEYArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TPOTechCompleteSnd,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPOTechCompleteSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPOTechCompleteSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPOTechCompleteSnd,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: POTechCompleteAnw
TYPE TPOTechCompleteAnw IS RECORD
(
  HEADER TSAPHEADER,
  -- Original name: RETURN
  vReturn TBAPIRET2,
  CountDETAIL_RETURN INT,
  DETAIL_RETURN TBAPI_ORDER_RETURNArr,
  CountORDERS INT,
  ORDERS TBAPI_ORDER_KEYArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TPOTechCompleteAnw,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPOTechCompleteAnw,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPOTechCompleteAnw,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPOTechCompleteAnw,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: DummyCreateSnd
TYPE TZ_GOODSCONSUMArr IS TABLE OF TZ_GOODSCONSUM INDEX BY BINARY_INTEGER;
TYPE TZ_GOODSRECEIPTArr IS TABLE OF TZ_GOODSRECEIPT INDEX BY BINARY_INTEGER;
TYPE TDummyCreateSnd IS RECORD
(
  HEADER TSAPHEADER,
  DUMMYORDER VARCHAR2(1),
  CountZ_GOODSCONSUM INT,
  Z_GOODSCONSUM TZ_GOODSCONSUMArr,
  CountZ_GOODSRECEIPT INT,
  Z_GOODSRECEIPT TZ_GOODSRECEIPTArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TDummyCreateSnd,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TDummyCreateSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TDummyCreateSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TDummyCreateSnd,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: DummyCreateAnw
TYPE TDummyCreateAnw IS RECORD
(
  HEADER TSAPHEADER,
  CountRETURN INT,
  -- Original name: RETURN
  vReturn TBAPIRET2Arr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TDummyCreateAnw,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TDummyCreateAnw,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TDummyCreateAnw,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TDummyCreateAnw,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PurchOrderRcv
TYPE TZ_POHEADERArr IS TABLE OF TZ_POHEADER INDEX BY BINARY_INTEGER;
TYPE TZ_POITEMArr IS TABLE OF TZ_POITEM INDEX BY BINARY_INTEGER;
TYPE TZ_POITEM_CHARArr IS TABLE OF TZ_POITEM_CHAR INDEX BY BINARY_INTEGER;
TYPE TPurchOrderRcv IS RECORD
(
  HEADER TSAPHEADER,
  CountPOHEADER INT,
  POHEADER TZ_POHEADERArr,
  CountPOITEM INT,
  POITEM TZ_POITEMArr,
  CountPOITEMCHAR INT,
  POITEMCHAR TZ_POITEM_CHARArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TPurchOrderRcv,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPurchOrderRcv,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPurchOrderRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPurchOrderRcv,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PurchOrderCreateSnd
TYPE TZ_PRHEADERArr IS TABLE OF TZ_PRHEADER INDEX BY BINARY_INTEGER;
TYPE TZ_PRITEMArr IS TABLE OF TZ_PRITEM INDEX BY BINARY_INTEGER;
TYPE TPurchOrderCreateSnd IS RECORD
(
  HEADER TSAPHEADER,
  CountPRHEADER INT,
  PRHEADER TZ_PRHEADERArr,
  CountPRITEM INT,
  PRITEM TZ_PRITEMArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TPurchOrderCreateSnd,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPurchOrderCreateSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPurchOrderCreateSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPurchOrderCreateSnd,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PurchOrderCreateAnw
TYPE TPurchOrderCreateAnw IS RECORD
(
  HEADER TSAPHEADER,
  CountRETURN INT,
  -- Original name: RETURN
  vReturn TBAPIRET2Arr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TPurchOrderCreateAnw,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPurchOrderCreateAnw,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPurchOrderCreateAnw,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPurchOrderCreateAnw,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: GoodsMvmtRcv
TYPE TBAPI2017GM_ITEM_CREATEArr IS TABLE OF TBAPI2017GM_ITEM_CREATE INDEX BY BINARY_INTEGER;
TYPE TZ_BATCH_GENEALOGYArr IS TABLE OF TZ_BATCH_GENEALOGY INDEX BY BINARY_INTEGER;
TYPE TZ_BATCH_CHARArr IS TABLE OF TZ_BATCH_CHAR INDEX BY BINARY_INTEGER;
TYPE TGoodsMvmtRcv IS RECORD
(
  HEADER TSAPHEADER,
  CountGOODSMVT_ITEM INT,
  GOODSMVT_ITEM TBAPI2017GM_ITEM_CREATEArr,
  CountBATCHGENEALOGY INT,
  BATCHGENEALOGY TZ_BATCH_GENEALOGYArr,
  CountBATCHCHARS INT,
  BATCHCHARS TZ_BATCH_CHARArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TGoodsMvmtRcv,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TGoodsMvmtRcv,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TGoodsMvmtRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TGoodsMvmtRcv,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: GoodsMvmtCreateSnd
TYPE TGoodsMvmtCreateSnd IS RECORD
(
  HEADER TSAPHEADER,
  TESTRUN VARCHAR2(1),
  GOODSMVT_CODE TBAPI2017_GM_CODE,
  GOODSMVT_HEADER TBAPI2017_GM_HEAD_01,
  CountGOODSMVT_ITEM INT,
  GOODSMVT_ITEM TBAPI2017GM_ITEM_CREATEArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TGoodsMvmtCreateSnd,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TGoodsMvmtCreateSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TGoodsMvmtCreateSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TGoodsMvmtCreateSnd,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: GoodsMvmtCreateAnw
TYPE TGoodsMvmtCreateAnw IS RECORD
(
  HEADER TSAPHEADER,
  CountRETURN INT,
  -- Original name: RETURN
  vReturn TBAPIRET2Arr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TGoodsMvmtCreateAnw,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TGoodsMvmtCreateAnw,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TGoodsMvmtCreateAnw,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TGoodsMvmtCreateAnw,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: MatAnnounceRcv
TYPE TZ_MAT_ANNOUNCE_ITEMArr IS TABLE OF TZ_MAT_ANNOUNCE_ITEM INDEX BY BINARY_INTEGER;
TYPE TZ_DEFECTArr IS TABLE OF TZ_DEFECT INDEX BY BINARY_INTEGER;
TYPE TMatAnnounceRcv IS RECORD
(
  HEADER TSAPHEADER,
  CountANNOUNCE_ITEM INT,
  ANNOUNCE_ITEM TZ_MAT_ANNOUNCE_ITEMArr,
  CountBATCHCHARS INT,
  BATCHCHARS TZ_BATCH_CHARArr,
  CountDEFECTS INT,
  DEFECTS TZ_DEFECTArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TMatAnnounceRcv,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TMatAnnounceRcv,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TMatAnnounceRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TMatAnnounceRcv,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: BatchCharsRcv
TYPE TBatchCharsRcv IS RECORD
(
  HEADER TSAPHEADER,
  CountBATCHCHARS INT,
  BATCHCHARS TZ_BATCH_CHARArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TBatchCharsRcv,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TBatchCharsRcv,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TBatchCharsRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TBatchCharsRcv,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: BatchCharsGetDetailReq
TYPE TBatchCharsGetDetailReq IS RECORD
(
  HEADER TSAPHEADER,
  MATERIAL VARCHAR2(18),
  PLANT VARCHAR2(4),
  BATCH VARCHAR2(10)
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TBatchCharsGetDetailReq,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TBatchCharsGetDetailReq,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TBatchCharsGetDetailReq,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TBatchCharsGetDetailReq,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: BatchCharsGetDetailRcv
TYPE TBatchCharsGetDetailRcv IS RECORD
(
  HEADER TSAPHEADER,
  CountBATCHCHARS INT,
  BATCHCHARS TZ_BATCH_CHARArr,
  CountRETURN INT,
  -- Original name: RETURN
  vReturn TBAPIRET2Arr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TBatchCharsGetDetailRcv,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TBatchCharsGetDetailRcv,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TBatchCharsGetDetailRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TBatchCharsGetDetailRcv,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: BatchCharsSnd
TYPE TBatchCharsSnd IS RECORD
(
  HEADER TSAPHEADER,
  CountBATCHCHARS INT,
  BATCHCHARS TZ_BATCH_CHARArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TBatchCharsSnd,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TBatchCharsSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TBatchCharsSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TBatchCharsSnd,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: BatchCharsChangeAnw
TYPE TBatchCharsChangeAnw IS RECORD
(
  HEADER TSAPHEADER,
  CountRETURN INT,
  -- Original name: RETURN
  vReturn TBAPIRET2Arr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TBatchCharsChangeAnw,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TBatchCharsChangeAnw,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TBatchCharsChangeAnw,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TBatchCharsChangeAnw,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: ConsumpSnd
TYPE TZ_CONSUMP_CHARArr IS TABLE OF TZ_CONSUMP_CHAR INDEX BY BINARY_INTEGER;
TYPE TConsumpSnd IS RECORD
(
  HEADER TSAPHEADER,
  PSTNG_DATE VARCHAR2(10),
  DOC_DATE VARCHAR2(10),
  CountCONSUMPCHARS INT,
  CONSUMPCHARS TZ_CONSUMP_CHARArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TConsumpSnd,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TConsumpSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TConsumpSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TConsumpSnd,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: DeliveryOrderRcv
TYPE TZ_DELIVERYORDER_HEADArr IS TABLE OF TZ_DELIVERYORDER_HEAD INDEX BY BINARY_INTEGER;
TYPE TZ_DELIVERYORDER_ITEMArr IS TABLE OF TZ_DELIVERYORDER_ITEM INDEX BY BINARY_INTEGER;
TYPE TDeliveryOrderRcv IS RECORD
(
  HEADER TSAPHEADER,
  CountDELIVERYORDER_HEAD INT,
  DELIVERYORDER_HEAD TZ_DELIVERYORDER_HEADArr,
  CountDELIVERYORDER_ITEM INT,
  DELIVERYORDER_ITEM TZ_DELIVERYORDER_ITEMArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TDeliveryOrderRcv,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TDeliveryOrderRcv,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TDeliveryOrderRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TDeliveryOrderRcv,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PickConfSnd
TYPE TPickConfSnd IS RECORD
(
  HEADER TSAPHEADER,
  CountDELIVERYORDER_HEAD INT,
  DELIVERYORDER_HEAD TZ_DELIVERYORDER_HEADArr,
  CountDELIVERYORDER_ITEM INT,
  DELIVERYORDER_ITEM TZ_DELIVERYORDER_ITEMArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TPickConfSnd,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPickConfSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPickConfSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPickConfSnd,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: PickConfAnw
TYPE TPickConfAnw IS RECORD
(
  HEADER TSAPHEADER,
  CountRETURN INT,
  -- Original name: RETURN
  vReturn TBAPIRET2Arr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TPickConfAnw,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TPickConfAnw,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TPickConfAnw,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TPickConfAnw,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: LoadInstrRcv
TYPE TZ_LOADINSTR_ITEMArr IS TABLE OF TZ_LOADINSTR_ITEM INDEX BY BINARY_INTEGER;
TYPE TLoadInstrRcv IS RECORD
(
  Header TSAPHEADER,
  CountZ_LOADINSTR_ITEM INT,
  Z_LOADINSTR_ITEM TZ_LOADINSTR_ITEMArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TLoadInstrRcv,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TLoadInstrRcv,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TLoadInstrRcv,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TLoadInstrRcv,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: LoadConfSnd
TYPE TLoadConfSnd IS RECORD
(
  Header TSAPHEADER,
  CountZ_LOADINSTR_ITEM INT,
  Z_LOADINSTR_ITEM TZ_LOADINSTR_ITEMArr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TLoadConfSnd,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TLoadConfSnd,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TLoadConfSnd,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TLoadConfSnd,
  pi_path IN VARCHAR2 :=''
)
;

-- telegram: LoadConfAnw
TYPE TLoadConfAnw IS RECORD
(
  HEADER TSAPHEADER,
  CountRETURN INT,
  -- Original name: RETURN
  vReturn TBAPIRET2Arr
);

PROCEDURE load(
  pio_buf IN OUT tc_csvbuf2.TBuffer,
  pio_rec IN OUT TLoadConfAnw,
  pi_path IN VARCHAR2 :=''
)
;

FUNCTION serialize(
  pi_rec IN TLoadConfAnw,
  pi_path IN VARCHAR2 :=''
)
RETURN tc_csvbuf2.TBuffer
;


PROCEDURE load4GTO(
  pi_TGTOAttr IN TYPTGTOATTR,
  pio_rec IN OUT TLoadConfAnw,
  pi_path IN VARCHAR2 :=''
)
;

PROCEDURE serialize4GTO(
  po_TGTOAttr OUT TYPTGTOATTR,
  pi_rec IN TLoadConfAnw,
  pi_path IN VARCHAR2 :=''
)
;

END;
/
show errors
