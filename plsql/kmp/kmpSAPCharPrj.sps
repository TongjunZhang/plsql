CREATE OR REPLACE PACKAGE kmpSAPCharPrj AS
-- =========================================================================
--
-- Copyright (C) 2009 PSI BT
--
-- PACKAGE:     kmpSAPCharPrj
--
-- DESCRIPTION: Characteristic handling with SAP integration
--
--              insForBatchChar
--              insForPoHdChar
--              setForPoHdChar
--              getPoHdPar
--              getPoHdAnalysisPar
--              insForPoOpChar
--              getPoOpPar
--              insForLineOpChar
--              getPoLineOpPar
--              processSAPT_Z_BATCH_CHAR2MAT
--              processSAPT_Z_BATCH_CHAR2MATs
--              processMAT2SAPT_Z_BATCH_CHAR
--              processBATCHANALYS2TAPCHEMELEM
--              setSAPT_ZPSI110
--              setSAPT_ZPSI209
--              setSAPT_ZPSI210
--
-- HISTORY:     bg 2011-07-19  created
--
-- =========================================================================

-- global constants
-- ----------------
vgDDRecList        gloDefDDSAPPrj.typRecordList;
vgTgtStr           VARCHAR2(4000);


-- global types
-- ------------

-- global variables
-- -----------------
--
-- =========================================================================
--
-- PROCEDURE:    insForBatchChar
--
-- DESCRIPTION:  convert MAT columns fields into PPAR
--
-- EXCEPTIONS:   NONE
--
-- HISTORY:      bg 2010-08-05 created
--
-- =========================================================================
PROCEDURE insForBatchChar(
  pi_tMAT     IN      tabMAT.typTabRow
 ,pio_tPPAR   IN OUT  tabPPAR.typTabRow
 ,pi_ObjName  IN      DDSAP_ATTR.OBJNAME%TYPE -- := gloDefERPPrj.OBJ_BATCHCHAR
)
;
-- =========================================================================
--
-- PROCEDURE:    processBatchCharDown
--
-- DESCRIPTION:  sets SAP batch characteristics to MAT structure
--
-- EXCEPTIONS:   none
--
-- HISTORY:      clu 2013-11-22  created
--
--==========================================================================
PROCEDURE processBatchCharDown(
  pi_tSAPT_Z_BATCH_CHAR       IN     tabSAPT_Z_BATCH_CHAR.typTabRow
 ,pio_MAT                    IN OUT MAT%ROWTYPE
)
;
-- =========================================================================
--
-- PROCEDURE:    processMAT2SAPT_Z_BATCH_CHAR
--
-- DESCRIPTION:  convert MAT and MATMERKMAL into SAPT_Z_BATCH_CHAR
--
-- EXCEPTIONS:   NONE
--
-- HISTORY:      clu 2013-11-22 created
--
-- =========================================================================
PROCEDURE processMAT2SAPT_Z_BATCH_CHAR(
  pi_MAT                        IN     MAT%ROWTYPE
 ,pi_tMATMERKMAL                IN     tabMATMERKMAL.typTabRow
 ,pio_tSAPT_Z_BATCH_CHAR        IN OUT tabSAPT_Z_BATCH_CHAR.typTabRow
 ,pi_ObjName                    IN     DDSAP_ATTR.OBJNAME%TYPE
)
;
-- =========================================================================
--
-- PROCEDURE:    setForPoHdChar
--
-- DESCRIPTION:  convert PO characteristics into SAPT_Z_ORDER_HEADER_CHAR
--
-- EXCEPTIONS:   NONE
--
-- HISTORY:      nk 2012-11-28 created
--
-- =========================================================================
PROCEDURE setForPoHdChar(
  pi_FAU                        IN     FAU%ROWTYPE
 ,pio_tSAPT_Z_ORDER_HEADER_CHAR IN OUT tabSAPT_Z_ORDER_HEADER_CHAR.typTabRow
 ,pi_ObjName                    IN     DDSAP_ATTR.OBJNAME%TYPE := gloDefERPPrj.OBJ_SAPPOHDCHAR
)
;
--
-- =========================================================================
--
-- PROCEDURE:    setForPoHdChar
--
-- DESCRIPTION:  convert PO characteristics into SAPT_Z_ORDER_HEADER_CHAR
--
-- EXCEPTIONS:   NONE
--
-- HISTORY:      nk 2013-02-01 created
--
-- =========================================================================
PROCEDURE setForPoHdChar(
  pi_FAG                        IN     FAG%ROWTYPE
 ,pio_tSAPT_Z_ORDER_HEADER_CHAR IN OUT tabSAPT_Z_ORDER_HEADER_CHAR.typTabRow
 ,pi_ObjName                    IN     DDSAP_ATTR.OBJNAME%TYPE := gloDefERPPrj.OBJ_SAPPOHDCHAR
)
;
-- =========================================================================
--
-- PROCEDURE:    setForPoHdChar
--
-- DESCRIPTION:  convert PO characteristics into SAPT_Z_ORDER_HEADER_CHAR
--
-- EXCEPTIONS:   NONE
--
-- HISTORY:      clu 2013-11-27 created
--
-- =========================================================================
PROCEDURE setForPoOPChar(
  pi_FAG                        IN     FAG%ROWTYPE
 ,pio_tSAPT_Z_OPERATION_CHAR    IN OUT tabSAPT_Z_OPERATION_CHAR.typTabRow
 ,pi_ObjName                    IN     DDSAP_ATTR.OBJNAME%TYPE := gloDefERPPrj.OBJ_SAPPOHDCHAR
)
;
--
-- =========================================================================
END kmpSAPCharPrj;

