CREATE OR REPLACE PACKAGE kmpSAPArbMMPrj AS
-- =========================================================================
--              Copyright (C) 2013 PSI Metals
--
-- PACKAGE:     kmpSAPArbMMPrj
--
-- DESCRIPTION: package to handle business functionality
--              to telegrams from SAP
--
-- HISTORY:     VAMAMES 2013-11-20 15:21 generated
--
-- last update $Author: LCMiao $ $Date:: 2013-11-25 18:23:02 +0800 #$ $Revision: 1191 $
--
-- =========================================================================


-- Global constants
-- -----------------
SIBBSYSTEM   CONSTANT DDSAP_SIBBDEF.DDSYSTEM%TYPE := 'SAP';

-- Procedures overview
-- -------------------
--  PROCEDURE bookBatchCharsRcv
--  PROCEDURE bookGoodsMvmtRcv
--  PROCEDURE bookMatAnnounceRcv
--  PROCEDURE bookPurchOrderRcv

-- =========================================================================
--
-- PROCEDURE:    bookBatchCharsRcv
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               BatchCharsRcv
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE bookBatchCharsRcv(
  pi_ControlID                  IN ERP_CONTROL.CONTROLID%TYPE
 ,pi_HandleType                 IN VARCHAR2
 ,pi_tMAT                       IN tabMAT.typTabRow
)
;

-- =========================================================================
--
-- PROCEDURE:    bookGoodsMvmtRcv
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               GoodsMvmtRcv
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE bookGoodsMvmtRcv(
  pi_ControlID                  IN ERP_CONTROL.CONTROLID%TYPE
 ,pi_HandleType                 IN VARCHAR2
)
;

-- =========================================================================
--
-- PROCEDURE:    bookMatAnnounceRcv
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               MatAnnounceRcv
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE bookMatAnnounceRcv(
  pi_ControlID                  IN ERP_CONTROL.CONTROLID%TYPE
 ,pi_HandleType                 IN VARCHAR2
 ,pi_tMAT                       IN tabMAT.typTabRow
 ,pi_tMATMERKMAL                IN kmpERPDefPrj.typTabMATPAR
 ,pi_tMATDEFECT                 IN kmpERPDefPrj.typTabMATDEFECT
)
;

-- =========================================================================
--
-- PROCEDURE:    bookPurchOrderRcv
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               PurchOrderRcv
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE bookPurchOrderRcv(
  pi_ControlID                  IN ERP_CONTROL.CONTROLID%TYPE
 ,pi_HandleType                 IN VARCHAR2
)
;

-- =========================================================================
END kmpSAPArbMMPrj;
/
