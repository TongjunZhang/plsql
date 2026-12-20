CREATE OR REPLACE PACKAGE kmpLIMSArbPrj
AS
-- ===========================================================================
-- PACKAGE:     kmpLIMSArbPrj
--
-- DESCRIPTION: TAM (Telegram Access Model) Library
--
-- HISTORY:     Generated on Tue Dec 03 10:25:21 CST 2013
--
-- ===========================================================================

-- ===========================================================================
-- PROCEDURE:   processTlgSampleReceipt2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Tue Dec 03 10:25:21 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgSampleReceipt2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgTestResults2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Tue Dec 03 10:25:21 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgTestResults2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgHeaderTlg
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Tue Dec 03 10:25:21 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgHeaderTlg(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   ErrorHandler
--
-- DESCRIPTION: Allgemeiner Fehlerhandler
--
-- HISTORY:     Generated on Tue Dec 03 10:25:21 CST 2013
--
-- ===========================================================================
PROCEDURE ErrorHandler(
  pi_SQLCode IN INTEGER,
  pi_ErrMesg IN VARCHAR2,
  pi_TlgType IN gloTlg.typTlgType,
  pi_Data IN gloTlg.typTlgData,
  pi_DTCreated IN DATE
)
;

END;
/
show errors
