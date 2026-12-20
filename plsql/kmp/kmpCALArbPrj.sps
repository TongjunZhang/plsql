CREATE OR REPLACE PACKAGE kmpCALArbPrj
AS
-- ===========================================================================
-- PACKAGE:     kmpCALArbPrj
--
-- DESCRIPTION: TAM (Telegram Access Model) Library
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================

-- ===========================================================================
-- PROCEDURE:   processTlgHeaderTlg
--
-- DESCRIPTION:

--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgHeaderTlg(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgReqLineSeqCAL2MES
--
-- DESCRIPTION: Request process data
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgReqLineSeqCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgReqProcDataCAL2MES
--
-- DESCRIPTION: Request process data
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgReqProcDataCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgSampleReportCAL2PES
--
-- DESCRIPTION: L2 sends taking of a sample to be registered by PSImetals and usually forwarded to the laboratory for testing.
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgSampleReportCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgReqRollDataCAL2MES
--
-- DESCRIPTION: line sequence
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgReqRollDataCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgLineEntryCAL2MES
--
-- DESCRIPTION: State of line
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgLineEntryCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgRemoveCoilCAL2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgRemoveCoilCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgChargingCAL2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgChargingCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgDisplaceCAL2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgDisplaceCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgShiftConsumeCAL2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgShiftConsumeCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgRollChangeCAL2MES
--
-- DESCRIPTION: state of processing
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgRollChangeCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgProdReportCAL2MES
--
-- DESCRIPTION: Production report
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgProdReportCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgDelayReportCAL2MES
--
-- DESCRIPTION: Delay report
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgDelayReportCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgStockImageCAL2MES
--
-- DESCRIPTION: Stock image
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgStockImageCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgPingCAL2MES
--
-- DESCRIPTION: Alive request to the receiving station; should be responded by an PingAck telegram
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgPingCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgPingAckCAL2MES
--
-- DESCRIPTION: Ping acknowledge. Indicates a fundamental proof of life of the sending system, not just of the technical communication channel.
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgPingAckCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgProcDataAckCAL2MES
--
-- DESCRIPTION: Logical acknowledge
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgProcDataAckCAL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgLineSeqAckCAL2MES
--
-- DESCRIPTION: Logical acknowledge
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgLineSeqAckCAL2MES(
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
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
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
