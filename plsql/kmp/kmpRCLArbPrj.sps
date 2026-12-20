CREATE OR REPLACE PACKAGE kmpRCLArbPrj
AS
-- ===========================================================================
-- PACKAGE:     kmpRCLArbPrj
--
-- DESCRIPTION: TAM (Telegram Access Model) Library
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================

-- ===========================================================================
-- PROCEDURE:   processTlgReqPrcDataRCL2MES
--
-- DESCRIPTION: Request process data
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgReqPrcDataRCL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgPrcStaRCL2MES
--
-- DESCRIPTION: Process state
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgPrcStaRCL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgSftCsptRCL2MES
--
-- DESCRIPTION: Shift consumption
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgSftCsptRCL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgSmpRptRCL2MES
--
-- DESCRIPTION: Sample report
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgSmpRptRCL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgProdRptRCL2MES
--
-- DESCRIPTION: Production report
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgProdRptRCL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgDlyRptRCL2MES
--
-- DESCRIPTION: Delay report
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgDlyRptRCL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgStkImgRCL2MES
--
-- DESCRIPTION: Stock image
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgStkImgRCL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgPingRCL2MES
--
-- DESCRIPTION: Health check
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgPingRCL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgPingAckRCL2MES
--
-- DESCRIPTION: acknowledge for health check
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgPingAckRCL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgGeneralAckRCL2MES
--
-- DESCRIPTION: Logical acknowledge
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgGeneralAckRCL2MES(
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
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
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
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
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
