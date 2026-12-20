CREATE OR REPLACE PACKAGE kmpSAPGenMMPrj AS
-- =========================================================================
--              Copyright (C) 2013 PSI Metals
--
-- PACKAGE:     kmpSAPGenMMPrj
--
-- DESCRIPTION: package to handle business functionality
--              to telegrams from SAP
--
-- HISTORY:     VAMAMES 2013-11-22 16:00 generated
--
-- last update $Author: LCMiao $ $Date:: 2013-11-25 18:23:23 +0800 #$ $Revision: 1192 $
--
-- =========================================================================


-- Global constants
-- -----------------
SIBBSYSTEM   CONSTANT DDSAP_SIBBDEF.DDSYSTEM%TYPE := 'SAP';

-- Procedures overview
-- -------------------
--  PROCEDURE insForBCharsGetDetailReq
--  PROCEDURE addToBCharsGetDetailReq
--  PROCEDURE insForBatchCharsSnd
--  PROCEDURE addToBatchCharsSnd
--  PROCEDURE insForConsumpSnd
--  PROCEDURE addToConsumpSnd
--  PROCEDURE insForGoodsMvmtCreateSnd
--  PROCEDURE addToGoodsMvmtCreateSnd
--  PROCEDURE insForPurchOrderCreateSnd
--  PROCEDURE addToPurchOrderCreateSnd

-- =========================================================================
--
-- PROCEDURE:    insForBCharsGetDetailReq
--
-- DESCRIPTION:  insert to SAPT_tables for telegram BCharsGetDetailReq
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE insForBCharsGetDetailReq(
  pi_ControlID  IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN  DDSAP_ACTION.ACTION%TYPE
 ,pi_MesgBuf    IN  gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    addToBCharsGetDetailReq
--
-- DESCRIPTION:  add to SAPT_tables for telegram BCharsGetDetailReq
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE addToBCharsGetDetailReq(
  pi_ControlID  IN     ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN     DDSAP_ACTION.ACTION%TYPE
 ,pio_MesgBuf   IN OUT gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    insForBatchCharsSnd
--
-- DESCRIPTION:  insert to SAPT_tables for telegram BatchCharsSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE insForBatchCharsSnd(
  pi_ControlID  IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN  DDSAP_ACTION.ACTION%TYPE
 ,pi_MesgBuf    IN  gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    addToBatchCharsSnd
--
-- DESCRIPTION:  add to SAPT_tables for telegram BatchCharsSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE addToBatchCharsSnd(
  pi_ControlID  IN     ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN     DDSAP_ACTION.ACTION%TYPE
 ,pio_MesgBuf   IN OUT gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    insForConsumpSnd
--
-- DESCRIPTION:  insert to SAPT_tables for telegram ConsumpSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE insForConsumpSnd(
  pi_ControlID  IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN  DDSAP_ACTION.ACTION%TYPE
 ,pi_MesgBuf    IN  gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    addToConsumpSnd
--
-- DESCRIPTION:  add to SAPT_tables for telegram ConsumpSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE addToConsumpSnd(
  pi_ControlID  IN     ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN     DDSAP_ACTION.ACTION%TYPE
 ,pio_MesgBuf   IN OUT gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    insForGoodsMvmtCreateSnd
--
-- DESCRIPTION:  insert to SAPT_tables for telegram GoodsMvmtCreateSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE insForGoodsMvmtCreateSnd(
  pi_ControlID  IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN  DDSAP_ACTION.ACTION%TYPE
 ,pi_MesgBuf    IN  gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    addToGoodsMvmtCreateSnd
--
-- DESCRIPTION:  add to SAPT_tables for telegram GoodsMvmtCreateSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE addToGoodsMvmtCreateSnd(
  pi_ControlID  IN     ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN     DDSAP_ACTION.ACTION%TYPE
 ,pio_MesgBuf   IN OUT gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    insForPurchOrderCreateSnd
--
-- DESCRIPTION:  insert to SAPT_tables for telegram PurchOrderCreateSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE insForPurchOrderCreateSnd(
  pi_ControlID  IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN  DDSAP_ACTION.ACTION%TYPE
 ,pi_MesgBuf    IN  gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    addToPurchOrderCreateSnd
--
-- DESCRIPTION:  add to SAPT_tables for telegram PurchOrderCreateSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE addToPurchOrderCreateSnd(
  pi_ControlID  IN     ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN     DDSAP_ACTION.ACTION%TYPE
 ,pio_MesgBuf   IN OUT gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
END kmpSAPGenMMPrj;
/
