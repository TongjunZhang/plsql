CREATE OR REPLACE PACKAGE kmpSAPGenSDPrj AS
-- =========================================================================
--              Copyright (C) 2013 PSI Metals
--
-- PACKAGE:     kmpSAPGenSDPrj
--
-- DESCRIPTION: package to handle business functionality
--              to telegrams from SAP
--
-- HISTORY:     VAMAMES 2013-11-22 16:00 generated
--
-- last update $Author: LCMiao $ $Date:: 2013-11-26 19:39:11 +0800 #$ $Revision: 1225 $
--
-- =========================================================================


-- Global constants
-- -----------------
SIBBSYSTEM   CONSTANT DDSAP_SIBBDEF.DDSYSTEM%TYPE := 'SAP';

-- Procedures overview
-- -------------------
--  PROCEDURE insForCustordChangeSnd
--  PROCEDURE addToCustordChangeSnd
--  PROCEDURE insForLoadConfSnd
--  PROCEDURE addToLoadConfSnd
--  PROCEDURE insForPickConfSnd
--  PROCEDURE addToPickConfSnd

-- =========================================================================
--
-- PROCEDURE:    insForCustordChangeSnd
--
-- DESCRIPTION:  insert to SAPT_tables for telegram CustordChangeSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE insForCustordChangeSnd(
  pi_ControlID  IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN  DDSAP_ACTION.ACTION%TYPE
 ,pi_MesgBuf    IN  gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    addToCustordChangeSnd
--
-- DESCRIPTION:  add to SAPT_tables for telegram CustordChangeSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE addToCustordChangeSnd(
  pi_ControlID  IN     ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN     DDSAP_ACTION.ACTION%TYPE
 ,pio_MesgBuf   IN OUT gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    insForLoadConfSnd
--
-- DESCRIPTION:  insert to SAPT_tables for telegram LoadConfSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE insForLoadConfSnd(
  pi_ControlID  IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN  DDSAP_ACTION.ACTION%TYPE
 ,pi_MesgBuf    IN  gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    addToLoadConfSnd
--
-- DESCRIPTION:  add to SAPT_tables for telegram LoadConfSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE addToLoadConfSnd(
  pi_ControlID  IN     ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN     DDSAP_ACTION.ACTION%TYPE
 ,pio_MesgBuf   IN OUT gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    insForPickConfSnd
--
-- DESCRIPTION:  insert to SAPT_tables for telegram PickConfSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE insForPickConfSnd(
  pi_ControlID  IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN  DDSAP_ACTION.ACTION%TYPE
 ,pi_MesgBuf    IN  gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    addToPickConfSnd
--
-- DESCRIPTION:  add to SAPT_tables for telegram PickConfSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE addToPickConfSnd(
  pi_ControlID  IN     ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN     DDSAP_ACTION.ACTION%TYPE
 ,pio_MesgBuf   IN OUT gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
END kmpSAPGenSDPrj;
/
