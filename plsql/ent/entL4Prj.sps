CREATE OR REPLACE PACKAGE entL4Prj AS
-- =========================================================================
--
-- Copyright (C) 2009 PSI BT
--
-- PACKAGE:     entL4Prj
--
-- DESCRIPTION: utilities to deal with tables in the L4 schema.
--
--  %details%
--
-- USAGE EXAMPLE:
--
-- HISTORY:     cw 2012-12-06 created
--
-- last update $Author: LCMiao $ $Date:: 2013-11-25 18:16:31 +0800 #$ $Revision: 1188 $
--
-- =========================================================================

-- global constants
-- ----------------
ERPSOITYPE_SOI                CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'SOI';
ERPSOITYPE_SL                 CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'SL';

PARAMETER_ERPSOITYPE          CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'ERPSOITYPE';
PARAMETER_ERPSOI              CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'ERPSOI';
PARAMETER_ERPSL               CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'ERPSL';

PARAMETER_ERPWERK             CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'PLANT_ID';
PARAMETER_ERPTEXT             CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'ERPTEXT';
PARAMETER_ERPPRIO             CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'ERPPRIO';
PARAMETER_ERPSOTYPE           CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'ERPSOTYPE';

PARAMETER_SOIUNIT             CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'SOIUNIT';
PARAMETER_SOIQUANTITY         CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'SOIQUANTITY';
PARAMETER_SOIUT               CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'SOIUT';
PARAMETER_SOILT               CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'SOILT';
PARAMETER_SOICRST             CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'SOICRST';
PARAMETER_SOIRELST            CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'SOIRELST';
PARAMETER_SOIVERSION          CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'SOIVERSION';

PARAMETER_SLQUANTITY          CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'SLQUANTITY';
PARAMETER_SLCRST              CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'SLCRST';
PARAMETER_SLRELST             CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'SLRELST';
PARAMETER_SLVERSION           CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'SLVERSION';

PARAMETER_CUSTOMER            CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'CUSTOMER';
PARAMETER_CUSTOMERSHORTNAME   CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'CUSTOMERSHORTNAME';
PARAMETER_CUSTOMERNAME        CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'CUSTOMERNAME';
PARAMETER_CUSTOMERADDR        CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'CUSTOMERADDR';
PARAMETER_CUSTOMERCOUNTRY     CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'CUSTOMERCOUNTRY';
PARAMETER_CUSTOMERMAIL        CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'CUSTOMERMAIL';
PARAMETER_CUSTOMERPHONE       CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'CUSTOMERPHONE';

PARAMETER_RECIPIENT           CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'RECIPIENT';
PARAMETER_RECIPIENTSHORTNAME  CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'RECIPIENTSHORTNAME';
PARAMETER_RECIPIENTNAME       CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'RECIPIENTNAME';
PARAMETER_RECIPIENTADDR       CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'RECIPIENTADDR';
PARAMETER_RECIPIENTCOUNTRY    CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'RECIPIENTCOUNTRY';
PARAMETER_RECIPIENTMAIL       CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'RECIPIENTMAIL';
PARAMETER_RECIPIENTPHONE      CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'RECIPIENTPHONE';

PARAMETER_KVGR2               CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'KVGR2';

PARAMETER_PROD_SPEC           CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'FL_PRODUCTSPECIFICATION';
PARAMETER_EQ_ID               CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'EQ_ID';
PARAMETER_IQ_ID               CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'IQ_ID';
PARAMETER_STS                 CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'STS';
PARAMETER_STS_VERS            CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'STS_VERS';
PARAMETER_STS_EXT             CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'STS_EXT';
PARAMETER_STG                 CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'STG';
PARAMETER_STG_EXT             CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'STG_EXT';

PARAMETER_TEST_ID             CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'TEST_ID';
PARAMETER_TEST_USAGE          CONSTANT  PPC_SOI_PAR_VALUES.PAR_ID%TYPE := 'TEST_USAGE';
PARAMETER_A2C_TEST            CONSTANT  PPC_MD_PARAMETERS.PAR_ID%TYPE  := 'A2C_TEST';

-- global types
-- ------------

-- global variables
-- -----------------

-- =========================================================================
--
-- FUNCTION:    getL4SoiNo
--
-- DESCRIPTION: get the internal sales order item number
--
-- @param       pi_L4SoId     Salse order ID
-- @param       pi_ErpSoiType sales order item type (SIO or SL)
-- @param       pi_ErpSoi     sales order item in ERP
-- @param       pi_ErpSl      schedule line in ERP
--
-- @return      internal sales order item number
--
-- @throws      none
--
-- HISTORY:     bg 2012-07-04 created
--
-- =========================================================================
FUNCTION getL4SoiNo (
   pi_L4SoId      IN PPC_SALES_ORDERS.L4_SO_ID%TYPE
  ,pi_ErpSoiType  IN PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
  ,pi_ErpSoi      IN PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
  ,pi_ErpSl       IN PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE DEFAULT NULL
  ,pi_Transaction IN PPC_SOI_PAR_VALUES.TRANSAKTION_NO%TYPE DEFAULT -1
)
RETURN PPC_SOI_PAR_VALUES.L4_SOI_NO%TYPE;
--
-- =========================================================================
--
-- FUNCTION:    getL4Soi
--
-- DESCRIPTION: get the SOI record for schedule line
--
-- @param       pi_SoId         L4_SO_ID of the schedule line
-- @param       pi_SoiNo        L4_SOI_NO of the schedule line
-- @param       pi_Transaction  transaction number
--
-- @return      SOI record
--
-- @throws      none
--
-- HISTORY:     bg 2012-07-04 created
--
-- =========================================================================
FUNCTION getL4Soi (
   pi_SoId        IN  PPC_SO_ITEMS.L4_SO_ID%TYPE
  ,pi_SoiNo       IN  PPC_SO_ITEMS.L4_SOI_NO%TYPE
  ,pi_Transaction IN  PPC_SO_ITEMS.TRANSAKTION_NO%TYPE
)
RETURN PPC_SO_ITEMS%ROWTYPE;
--
-- =========================================================================
--
-- FUNCTION:    getTransaction
--
-- DESCRIPTION: the transaction to the SL and SOI version
--
-- @param       pi_L4SoId     Salse order ID
-- @param       pi_L4SoiNo    internal sales order item number
-- @param       pi_ErpSoiType SOI type
-- @param       pi_SoiVersion sales order item version
-- @param       pi_SlVersion  schedule line version
--
-- @return      transaction_no
--
-- @throws      none
--
-- HISTORY:     bg 2012-07-17 created
--
-- =========================================================================
FUNCTION getTransaction (
   pi_L4SoId      IN  PPC_SOI_PAR_VALUES.L4_SO_ID%TYPE
  ,pi_L4SoiNo     IN  PPC_SOI_PAR_VALUES.L4_SOI_NO%TYPE
  ,pi_SoiVersion  IN  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
  ,pi_SlVersion   IN  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE DEFAULT NULL
  ,pi_ErpSoiType  IN  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE DEFAULT ERPSOITYPE_SL
)
RETURN PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE;
--
-- =========================================================================
--
-- FUNCTION:    getVersion
--
-- DESCRIPTION: the current SOI or SL version
--
-- @param       pi_L4SoId       Salse order ID
-- @param       pi_ErpSoiType   sales order item type (SIO or SL)
-- @param       pi_L4SoiNo      internal sales order item number
-- @param       pi_Transaction  special transaction no
--
-- @return      SOI or schedule line version
--
-- @throws      none
--
-- HISTORY:     bg 2012-07-04 created
--
-- =========================================================================
FUNCTION getVersion (
   pi_L4SoId      IN PPC_SOI_PAR_VALUES.L4_SO_ID%TYPE
  ,pi_L4SoiNo     IN PPC_SOI_PAR_VALUES.L4_SOI_NO%TYPE
  ,pi_ErpSoiType  IN PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
  ,pi_Transaction IN PPC_SOI_PAR_VALUES.TRANSAKTION_NO%TYPE := -1
)
RETURN PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE;

-- =========================================================================
--
-- PROCEDURE:   setSOICRST
--
-- DESCRIPTION: %description%.
--
--  %details%
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     cw 2012-12-06 created
--
-- @param pi_Par1   Description for parameter pi_Par1
-- @param pio_Par2  Description for parameter pio_Par2
-- @param po_Par3   Description for parameter po_Par3
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE setSOICRST (
   pi_L4SoId      IN  PPC_SOI_PAR_VALUES.L4_SO_ID%TYPE
  ,pi_L4SoiNo     IN  PPC_SOI_PAR_VALUES.L4_SOI_NO%TYPE
  ,pi_Transaction IN  PPC_SOI_PAR_VALUES.TRANSAKTION_NO%TYPE
  ,pi_Value       IN  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
);

-- =========================================================================
--
-- PROCEDURE:   setSLCRST
--
-- DESCRIPTION: %description%.
--
--  %details%
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     cw 2012-12-06 created
--
-- @param pi_Par1   Description for parameter pi_Par1
-- @param pio_Par2  Description for parameter pio_Par2
-- @param po_Par3   Description for parameter po_Par3
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE setSLCRST (
   pi_L4SoId      IN  PPC_SOI_PAR_VALUES.L4_SO_ID%TYPE
  ,pi_L4SoiNo     IN  PPC_SOI_PAR_VALUES.L4_SOI_NO%TYPE
  ,pi_Transaction IN  PPC_SOI_PAR_VALUES.TRANSAKTION_NO%TYPE
  ,pi_Value       IN  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
);

-- =========================================================================
--
-- PROCEDURE:   setSOIRELST
--
-- DESCRIPTION: %description%.
--
--  %details%
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     cw 2012-12-06 created
--
-- @param pi_Par1   Description for parameter pi_Par1
-- @param pio_Par2  Description for parameter pio_Par2
-- @param po_Par3   Description for parameter po_Par3
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE setSOIRELST (
   pi_L4SoId      IN  PPC_SOI_PAR_VALUES.L4_SO_ID%TYPE
  ,pi_L4SoiNo     IN  PPC_SOI_PAR_VALUES.L4_SOI_NO%TYPE
  ,pi_Transaction IN  PPC_SOI_PAR_VALUES.TRANSAKTION_NO%TYPE
  ,pi_Value       IN  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
);

-- =========================================================================
--
-- PROCEDURE:   setSLRELST
--
-- DESCRIPTION: %description%.
--
--  %details%
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     cw 2012-12-06 created
--
-- @param pi_Par1   Description for parameter pi_Par1
-- @param pio_Par2  Description for parameter pio_Par2
-- @param po_Par3   Description for parameter po_Par3
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE setSLRELST (
   pi_L4SoId      IN  PPC_SOI_PAR_VALUES.L4_SO_ID%TYPE
  ,pi_L4SoiNo     IN  PPC_SOI_PAR_VALUES.L4_SOI_NO%TYPE
  ,pi_Transaction IN  PPC_SOI_PAR_VALUES.TRANSAKTION_NO%TYPE
  ,pi_Value       IN  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
);
--
-- =========================================================================
--
-- PROCEDURE:   insertSO
--
-- DESCRIPTION: insert DO
--
-- @param       pi_PPC_SO_ITEMS   SOI or SL record
--
-- HISTORY:     bg 20120-07-03 created
--
-- @throws      none
--
-- =========================================================================
PROCEDURE insertSO (
  pi_PPC_SALES_ORDERS   IN  PPC_SALES_ORDERS%ROWTYPE
);
--
-- =========================================================================
--
-- PROCEDURE:   insertSOI
--
-- DESCRIPTION: insert SOI and SL
--
-- @param       pi_PPC_SO_ITEMS   SOI or SL record
--
-- HISTORY:     bg 20120-07-03 created
--
-- @throws      none
--
-- =========================================================================
PROCEDURE insertSOI (
  pi_PPC_SO_ITEMS   IN  PPC_SO_ITEMS%ROWTYPE
);
--
-- =========================================================================
--
-- PROCEDURE:   insertSOIParameter
--
-- DESCRIPTION: insert SOI or sSL parameter
--
-- @param       pi_PPC_SOI_PAR_VALUES   SOI or SL paremeter record
-- @param       pi_Check  check synonyms
--
-- HISTORY:     bg 20120-07-03 created
--
-- @throws      none
--
-- =========================================================================
PROCEDURE insertSOIParameter (
  pi_PPC_SOI_PAR_VALUES   IN  PPC_SOI_PAR_VALUES%ROWTYPE
 ,pi_check                IN  BOOLEAN := FALSE
);

-- =========================================================================
--
-- FUNCTION:      getLovalueFromSAPChar
--
-- DESCRIPTION:   solve formats line 1.0000000E-1 in 0.1
--                or devide min and may like
--
-- HISTORY:       bg 2011-07-30 created
--
-- =========================================================================
FUNCTION getLovalueFromSAPChar (
  pi_Parameter  IN  VARCHAR2
 ,pi_NumStr     IN  VARCHAR2
)
RETURN VARCHAR2;
--
-- =========================================================================
--
-- FUNCTION:      getLovalueFromA2CChar
--
-- DESCRIPTION:   solve formats line 00.1 in 0.1
--                or devide min and may like
--
-- HISTORY:       bg 2013-03-14 created
--
-- =========================================================================
FUNCTION getLovalueFromA2CChar (
  pi_Parameter  IN  VARCHAR2
 ,pi_NumStr     IN  VARCHAR2
)
RETURN VARCHAR2;
--
-- =========================================================================
--
-- FUNCTION:      getSampleId
--
-- DESCRIPTION:   select sampleid
--
-- HISTORY:       nk 2013-04-18 created
--
-- =========================================================================
FUNCTION getSampleId (
  pi_AU_NR      IN  VARCHAR2
 ,pi_TEST_ID    IN  VARCHAR2
)
RETURN NUMBER;
--
-- =========================================================================

END entL4Prj;

