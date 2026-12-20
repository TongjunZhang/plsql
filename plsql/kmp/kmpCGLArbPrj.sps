CREATE OR REPLACE PACKAGE kmpCGLArbPrj
AS
-- ===========================================================================
-- PACKAGE:     kmpCGLArbPrj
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
-- PROCEDURE:   processTlgReqLineSeqCGL2MES
--
-- DESCRIPTION: Request process data
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgReqLineSeqCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgReqProcDataCGL2MES
--
-- DESCRIPTION: Request process data
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgReqProcDataCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgSampleReportCGL2PES
--
-- DESCRIPTION: L2 sends taking of a sample to be registered by PSImetals and usually forwarded to the laboratory for testing.
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgSampleReportCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgReqRollDataCGL2MES
--
-- DESCRIPTION: line sequence
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgReqRollDataCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgLineEntryCGL2MES
--
-- DESCRIPTION: State of line
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgLineEntryCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgRemoveCoilCGL2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgRemoveCoilCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgChargingCGL2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgChargingCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgDisplaceCGL2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgDisplaceCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgShiftConsumeCGL2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgShiftConsumeCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgRollChangeCGL2MES
--
-- DESCRIPTION: state of processing
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgRollChangeCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgProdReportCGL2MES
--
-- DESCRIPTION: Production report
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgProdReportCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgDelayReportCGL2MES
--
-- DESCRIPTION: Delay report
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgDelayReportCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgStockImageCGL2MES
--
-- DESCRIPTION: Stock image
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgStockImageCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgPingCGL2MES
--
-- DESCRIPTION: Alive request to the receiving station; should be responded by an PingAck telegram
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgPingCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgPingAckCGL2MES
--
-- DESCRIPTION: Ping acknowledge. Indicates a fundamental proof of life of the sending system, not just of the technical communication channel.
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgPingAckCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgProcDataAckCGL2MES
--
-- DESCRIPTION: Logical acknowledge
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgProcDataAckCGL2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgLineSeqAckCGL2MES
--
-- DESCRIPTION: Logical acknowledge
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgLineSeqAckCGL2MES(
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
