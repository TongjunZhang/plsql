CREATE OR REPLACE PACKAGE kmpPCKGLArbPrj
AS
-- ===========================================================================
-- PACKAGE:     kmpPCKGLArbPrj
--
-- DESCRIPTION: TAM (Telegram Access Model) Library
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================

-- ===========================================================================
-- PROCEDURE:   processTlgReqPrcDataPCKGL2MES
--
-- DESCRIPTION: Request process data
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgReqPrcDataPCKGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgPrcStaPCKGL2MES
--
-- DESCRIPTION: state of processing
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgPrcStaPCKGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgProdRptPCKGL2MES
--
-- DESCRIPTION: Production report
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgProdRptPCKGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgDlyRptPCKGL2MES
--
-- DESCRIPTION: Delay report
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgDlyRptPCKGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgStkImgPCKGL2MES
--
-- DESCRIPTION: Stock image
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgStkImgPCKGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgSftCsptPCKGL2MES
--
-- DESCRIPTION: Shift consumption
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgSftCsptPCKGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgPingPCKGL2MES
--
-- DESCRIPTION: Alive request to the receiving station; should be responded by an PingAck telegram
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgPingPCKGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgPingAckPCKGL2MES
--
-- DESCRIPTION: Ping acknowledge. Indicates a fundamental proof of life of the sending system, not just of the technical communication channel.
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgPingAckPCKGL2MES(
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
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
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
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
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
