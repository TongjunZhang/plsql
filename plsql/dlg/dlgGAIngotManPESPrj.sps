CREATE OR REPLACE PACKAGE dlgGAIngotManPESPrj AS
-- ===========================================================================
-- Copyright (C) 2013 PSI Metals
--
-- PACKAGE:      dlgGAIngotManPESPrj
--
-- DESCRIPTION:
--
-- BESCHREIBUNG: Diese Package ist zustig
--
-- Remark:       Package responsible for generic actions of Quality
--
-- USAGE EXAMPLE:
--
-- HISTORY:     mpoh 7.8.2013 CREATED
--
-- last update $Author: jfan $ $Date: 2013-12-09 14:54:59 +0800 (周一, 09 十二月 2013) $ $Revision: 1352 $
--
-- ===========================================================================
--
-- Globale Konstanten
-- ------------------
--
-- Globale Typen
-- -------------
--
-- Globale Variablen
-- -----------------
--
-- =========================================================================
--
-- PROCEDURE:   checkReceipt
--
-- DESCRIPTION: Check receipt.
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     sp 2012-09-11 created
--
-- @param pi_DlgContext      dialog context -> see comment to TypRDlgContext
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE checkIngotReceipt (
  pi_DlgContext IN TypRDlgContext4Metals
);

-- =========================================================================
--
-- PROCEDURE:   handleReceipt
--
-- DESCRIPTION: Perform handler of ingot receipt action.
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     sp 2012-09-11 created
--
-- @param pi_DlgContext      dialog context -> see comment to TypRDlgContext
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE handleIngotReceipt (
  pi_DlgContext IN      TypRDlgContext4Metals,
  pio_DlgResult IN OUT  TypTDlgResult4Metals
);

-- =========================================================================
--
-- PROCEDURE:   checkDrossIngotReceipt
--
-- DESCRIPTION: Check receipt.
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     sp 2012-09-11 created
--
-- @param pi_DlgContext      dialog context -> see comment to TypRDlgContext
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE checkDrossIngotReceipt (
  pi_DlgContext IN TypRDlgContext4Metals
);

-- =========================================================================
--
-- PROCEDURE:   handleDrossIngotReceipt
--
-- DESCRIPTION: Perform handler of dross ingot receipt action.
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     sp 2012-09-11 created
--
-- @param pi_DlgContext      dialog context -> see comment to TypRDlgContext
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE handleDrossIngotReceipt (
  pi_DlgContext IN      TypRDlgContext4Metals,
  pio_DlgResult IN OUT  TypTDlgResult4Metals
);
-- ===========================================================================
END dlgGAIngotManPESPrj;
/


