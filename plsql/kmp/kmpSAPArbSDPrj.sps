CREATE OR REPLACE PACKAGE kmpSAPArbSDPrj AS
-- =========================================================================
--              Copyright (C) 2013 PSI Metals
--
-- PACKAGE:     kmpSAPArbSDPrj
--
-- DESCRIPTION: package to handle business functionality
--              to telegrams from SAP
--
-- HISTORY:     VAMAMES 2013-11-19 10:03 generated
--
-- last update $Author: LCMiao $ $Date:: 2013-11-26 19:39:11 +0800 #$ $Revision: 1225 $
--
-- =========================================================================


-- Global constants
-- -----------------
SIBBSYSTEM   CONSTANT DDSAP_SIBBDEF.DDSYSTEM%TYPE := 'SAP';

-- Procedures overview
-- -------------------
--  PROCEDURE bookCustOrdCloseRcv
--  PROCEDURE bookCustOrdRcv
--  PROCEDURE bookDeliveryOrderRcv
--  PROCEDURE bookLoadInstrRcv

-- =========================================================================
--
-- PROCEDURE:    bookCustOrdRcv
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               CustOrdRcv
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE bookCustOrdRcv(
  pi_ControlID                  IN ERP_CONTROL.CONTROLID%TYPE
 ,pi_HandleType                 IN VARCHAR2
 ,pi_tTAPPAR                    IN kmpERPDefPrj.typTabTAPPAR
 ,pi_tTAUP                      IN tabTAUP.typTabRow
 ,pi_tTAPSOI                    IN kmpERPDefPrj.typTabTAPSOI
)
;

-- =========================================================================
--
-- PROCEDURE:    bookDeliveryOrderRcv
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               DeliveryOrderRcv
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE bookDeliveryOrderRcv(
  pi_ControlID                  IN ERP_CONTROL.CONTROLID%TYPE
 ,pi_HandleType                 IN VARCHAR2
 ,pi_tDORDERITEM                IN kmpERPDefPrj.typTabDORDERITEM
 ,pi_tDORDER                    IN kmpERPDefPrj.typTabDORDER
)
;

-- =========================================================================
--
-- PROCEDURE:    bookLoadInstrRcv
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               LoadInstrRcv
--
-- HISTORY:      fully generated
-- @param        generated
-- @throws       gloERR4ERP.raiseERPError
--
-- =========================================================================
PROCEDURE bookLoadInstrRcv(
  pi_ControlID                  IN ERP_CONTROL.CONTROLID%TYPE
 ,pi_HandleType                 IN VARCHAR2
 ,pi_tSAP_LOADINSTR_VD          IN kmpERPDefPrj.typTabSAP_LOADINSTR_VD
)
;

-- =========================================================================
END kmpSAPArbSDPrj;
