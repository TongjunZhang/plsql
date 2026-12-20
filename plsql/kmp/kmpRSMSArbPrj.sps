CREATE OR REPLACE PACKAGE kmpRSMSArbPrj
AS
-- ===========================================================================
-- PACKAGE:     kmpRSMSArbPrj
--
-- DESCRIPTION: TAM (Telegram Access Model) Library
--
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================

-- ===========================================================================
-- PROCEDURE:   processTlgRollDataRSMS2MES
--
-- DESCRIPTION: Request process data
--
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgRollDataRSMS2MES(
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
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgHeaderTlg(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgPingRSMS2MES
--
-- DESCRIPTION: state of processing
--
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgPingRSMS2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgPingAckRSMS2MES
--
-- DESCRIPTION: Production report
--
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgPingAckRSMS2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgGeneralAckRSMS2MES
--
-- DESCRIPTION: Delay report
--
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgGeneralAckRSMS2MES(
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
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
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
