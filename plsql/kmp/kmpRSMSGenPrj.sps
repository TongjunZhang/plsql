CREATE OR REPLACE PACKAGE kmpRSMSGenPrj
AS
-- ===========================================================================
-- PACKAGE:     kmpRSMSGenPrj
--
-- DESCRIPTION: TAM (Telegram Access Model) Library
--
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================

-- ===========================================================================
-- PROCEDURE:   callSendHeaderTlg
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendHeaderTlg(
  pi_Dummy IN INTEGER
)
;

-- ===========================================================================
-- PROCEDURE:   callSendRollChangeMES2RSMS
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Process data
--
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================
PROCEDURE  SendRollChangeMES2RSMS(
  pio_Tlg IN OUT TlgMESxRSMS.TRollChangeMES2RSMS
)
;

-- ===========================================================================
-- PROCEDURE:   callSendReqRollDataMES2RSMS
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von line sequence
--
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================
PROCEDURE SendReqRollDataMES2RSMS(
  vMesgBuf  IN   gloIpcPRJ.typMesgBuf_GEN_RSMS
)
;

-- ===========================================================================
-- PROCEDURE:   callSendPingMES2RSMS
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Alive request to the receiving station; should be responded by an PingAck telegram
--
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendPingMES2RSMS(
  pi_Dummy IN INTEGER
)
;

-- ===========================================================================
-- PROCEDURE:   callSendPingAckMES2RSMS
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Ping acknowledge. Indicates a fundamental proof of life of the sending system, not just of the technical communication channel.
--
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendPingAckMES2RSMS(
  pi_Dummy IN INTEGER
)
;

-- ===========================================================================
-- PROCEDURE:   callSendGeneralAckMES2RSMS
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Logical acknowledge
--
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendGeneralAckMES2RSMS(
  pi_Dummy IN INTEGER
)
;

-- ===========================================================================
-- PROCEDURE:   dispatch
--
-- DESCRIPTION: Sendeauftrag abhaengig vom Code weiterleiten
--
-- HISTORY:     Generated on Thu Oct 31 16:54:49 CST 2013
--
-- ===========================================================================
PROCEDURE dispatch(
  pi_Ide IN INTEGER,
  pi_Code IN gloIPC.typMesgCode,
  pi_Data IN gloIPC.typMesgBuf,
  pi_Sender IN gloIPC.typIPCName,
  pi_Prio IN INTEGER,
  pi_DTCreated IN DATE
)
;

END;
/
show errors
