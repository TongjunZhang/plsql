CREATE OR REPLACE PACKAGE kmpSAPGenPPPrj AS
-- =========================================================================
--              Copyright (C) 2013 PSI Metals
--
-- PACKAGE:     kmpSAPGenPPPrj
--
-- DESCRIPTION: package to handle business functionality
--              to telegrams from SAP
--
-- HISTORY:     VAMAMES 2013-11-27 19:48 generated
--
-- last update $Author: LCMiao $ $Date:: 2013-11-27 21:34:25 +0800 #$ $Revision: 1235 $
--
-- =========================================================================


-- Global constants
-- -----------------
SIBBSYSTEM   CONSTANT DDSAP_SIBBDEF.DDSYSTEM%TYPE := 'SAP';

-- Procedures overview
-- -------------------
--  PROCEDURE insForDummyCreateSnd
--  PROCEDURE addToDummyCreateSnd
--  PROCEDURE insForPOConfCancelSnd
--  PROCEDURE addToPOConfCancelSnd
--  PROCEDURE insForPOConfSnd
--  PROCEDURE addToPOConfSnd
--  PROCEDURE insForPOCreateSnd
--  PROCEDURE addToPOCreateSnd
--  PROCEDURE insForPOTechCompleteSnd
--  PROCEDURE addToPOTechCompleteSnd

-- =========================================================================
--
-- PROCEDURE:    insForDummyCreateSnd
--
-- DESCRIPTION:  insert to SAPT_tables for telegram DummyCreateSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE insForDummyCreateSnd(
  pi_ControlID  IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN  DDSAP_ACTION.ACTION%TYPE
 ,pi_MesgBuf    IN  gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    addToDummyCreateSnd
--
-- DESCRIPTION:  add to SAPT_tables for telegram DummyCreateSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE addToDummyCreateSnd(
  pi_ControlID  IN     ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN     DDSAP_ACTION.ACTION%TYPE
 ,pio_MesgBuf   IN OUT gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    insForPOConfCancelSnd
--
-- DESCRIPTION:  insert to SAPT_tables for telegram POConfCancelSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE insForPOConfCancelSnd(
  pi_ControlID  IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN  DDSAP_ACTION.ACTION%TYPE
 ,pi_MesgBuf    IN  gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    addToPOConfCancelSnd
--
-- DESCRIPTION:  add to SAPT_tables for telegram POConfCancelSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE addToPOConfCancelSnd(
  pi_ControlID  IN     ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN     DDSAP_ACTION.ACTION%TYPE
 ,pio_MesgBuf   IN OUT gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    insForPOConfSnd
--
-- DESCRIPTION:  insert to SAPT_tables for telegram POConfSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE insForPOConfSnd(
  pi_ControlID  IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN  DDSAP_ACTION.ACTION%TYPE
 ,pi_MesgBuf    IN  gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    addToPOConfSnd
--
-- DESCRIPTION:  add to SAPT_tables for telegram POConfSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE addToPOConfSnd(
  pi_ControlID  IN     ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN     DDSAP_ACTION.ACTION%TYPE
 ,pio_MesgBuf   IN OUT gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    insForPOCreateSnd
--
-- DESCRIPTION:  insert to SAPT_tables for telegram POCreateSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE insForPOCreateSnd(
  pi_ControlID  IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN  DDSAP_ACTION.ACTION%TYPE
 ,pi_MesgBuf    IN  gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    addToPOCreateSnd
--
-- DESCRIPTION:  add to SAPT_tables for telegram POCreateSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE addToPOCreateSnd(
  pi_ControlID  IN     ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN     DDSAP_ACTION.ACTION%TYPE
 ,pio_MesgBuf   IN OUT gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    insForPOTechCompleteSnd
--
-- DESCRIPTION:  insert to SAPT_tables for telegram POTechCompleteSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE insForPOTechCompleteSnd(
  pi_ControlID  IN  ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN  DDSAP_ACTION.ACTION%TYPE
 ,pi_MesgBuf    IN  gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
--
-- PROCEDURE:    addToPOTechCompleteSnd
--
-- DESCRIPTION:  add to SAPT_tables for telegram POTechCompleteSnd
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE addToPOTechCompleteSnd(
  pi_ControlID  IN     ERP_CONTROL.CONTROLID%TYPE
 ,pi_Action     IN     DDSAP_ACTION.ACTION%TYPE
 ,pio_MesgBuf   IN OUT gloIpcSAPPrj.typMesgBuf_GEN_TLG_SAP
)
;

-- =========================================================================
END kmpSAPGenPPPrj;
/
