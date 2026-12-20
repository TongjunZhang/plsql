CREATE OR REPLACE PACKAGE kmpRCLGenPrj
AS
-- ===========================================================================
-- PACKAGE:     kmpRCLGenPrj
--
-- DESCRIPTION: TAM (Telegram Access Model) Library
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================

-- ===========================================================================
-- PROCEDURE:   callSendReqStkImgMES2RCL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Request stock image
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendReqStkImgMES2RCL(
  pi_Field  IN  LAGER.FELDBEZ%TYPE,
  pi_Row    IN  LAGER.REIHEBEZ%TYPE,
  pi_Slot   IN  LAGER.PLATZBEZ%TYPE,
  pi_Layer  IN  LAGER.LAGENR%TYPE,
  pi_Line   IN  ANLAGE.ANLAGE%TYPE
);

-- ===========================================================================
-- PROCEDURE:   callSendLineSeqMES2RCL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von line sequence
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendLineSeqMES2RCL(
  pi_Line        IN ANLAGE.ANLAGE%TYPE,
  pi_PG_ID       IN PG.PG_ID%TYPE,
  pi_EventCode   IN VARCHAR2
);

-- ===========================================================================
-- PROCEDURE:   callSendPrcDataMES2RCL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Process data
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendPrcDataMES2RCL(
   pi_ME_ID    IN MAT.ME_ID%TYPE
);

-- ===========================================================================
-- PROCEDURE:   callSendCoilIOMES2RCL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Coil Load
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendCoilIOMES2RCL(
  pi_ME_ID    IN MAT.ME_ID%TYPE,
  pi_Line     IN ANLAGE.ANLAGE%TYPE
);

-- ===========================================================================
-- PROCEDURE:   callSendPingMES2RCL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Alive request to the receiving station; should be responded by an PingAck telegram
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendPingMES2RCL;

-- ===========================================================================
-- PROCEDURE:   callSendPingAckMES2RCL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Ping acknowledge. Indicates a fundamental proof of life of the sending system, not just of the technical communication channel.
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendPingAckMES2RCL(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState
);

-- ===========================================================================
-- PROCEDURE:   callSendGeneralAckMES2RCL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Logical acknowledge
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendGeneralAckMES2RCL(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState
);

-- ===========================================================================
-- PROCEDURE:   callSendHeaderTlg
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendHeaderTlg(
  pi_Dummy IN INTEGER
)
;

-- ===========================================================================
-- PROCEDURE:   dispatch
--
-- DESCRIPTION: Sendeauftrag abhaengig vom Code weiterleiten
--
-- HISTORY:     Generated on Thu Nov 21 17:20:49 CST 2013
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
