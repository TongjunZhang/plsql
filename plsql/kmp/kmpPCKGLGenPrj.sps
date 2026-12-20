CREATE OR REPLACE PACKAGE kmpPCKGLGenPrj
AS
-- ===========================================================================
-- PACKAGE:     kmpPCKGLGenPrj
--
-- DESCRIPTION: TAM (Telegram Access Model) Library
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================

-- ===========================================================================
-- PROCEDURE:   callSendReqStkImgMES2PCKGL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Request stock image
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE callSendReqStkImgMES2PCKGL(
  pi_Field IN LAGER.FELDBEZ%TYPE,
  pi_Row   IN LAGER.REIHEBEZ%TYPE,
  pi_Slot  IN LAGER.PLATZBEZ%TYPE,
  pi_Layer IN LAGER.LAGENR%TYPE,
  pi_Line  IN ANLAGE.ANLAGE%TYPE
)
;

-- ===========================================================================
-- PROCEDURE:   callSendLineSeqMES2PCKGL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von line sequence
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE callSendLineSeqMES2PCKGL(
  pi_Line        IN ANLAGE.ANLAGE%TYPE,
  pi_PG_ID       IN PG.PG_ID%TYPE,
  pi_EventCode   IN VARCHAR2
)
;

-- ===========================================================================
-- PROCEDURE:   callSendPrcDataMES2PCKGL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Process data
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE callSendPrcDataMES2PCKGL(
  pi_ME_ID IN MAT.ME_ID%TYPE
)
;

-- ===========================================================================
-- PROCEDURE:   callSendPingMES2PCKGL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Alive request to the receiving station; should be responded by an PingAck telegram
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE callSendPingMES2PCKGL
;

-- ===========================================================================
-- PROCEDURE:   callSendPingAckMES2PCKGL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Ping acknowledge. Indicates a fundamental proof of life of the sending system, not just of the technical communication channel.
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE callSendPingAckMES2PCKGL(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState
)
;

-- ===========================================================================
-- PROCEDURE:   callSendGeneralAckMES2PCKGL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Logical acknowledge
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
--
-- ===========================================================================
PROCEDURE callSendGeneralAckMES2PCKGL(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState
)
;

-- ===========================================================================
-- PROCEDURE:   callSendHeaderTlg
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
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
-- HISTORY:     Generated on Mon Nov 18 15:24:37 CST 2013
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
