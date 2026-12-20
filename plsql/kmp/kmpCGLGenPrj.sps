CREATE OR REPLACE PACKAGE kmpCGLGenPrj
AS
-- ===========================================================================
-- PACKAGE:     kmpCGLGenPrj
--
-- DESCRIPTION: TAM (Telegram Access Model) Library
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================


-- ===========================================================================
-- PROCEDURE:   callSendHeaderTlg
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von

--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE callSendHeaderTlg(
  pi_Dummy IN INTEGER
)
;

-- ===========================================================================
-- PROCEDURE:   callSendRollDataMES2CAL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Request process data
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE SendRollDataMES2CGL(
  pio_Tlg IN OUT TlgMESxCGL.TRollDataMES2CGL)
;

-- ===========================================================================
-- PROCEDURE:   callSendLinSeqMES2CGL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE callSendLinSeqMES2CGL(
  pi_Line     IN ANLAGE.ANLAGE%TYPE,
  pi_PgId     IN PG.PG_ID%TYPE,
  pi_Context  IN VARCHAR2
)
;

-- ===========================================================================
-- PROCEDURE:   callSendProcessDataMES2CGL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Process data
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE callSendProcessDataMES2CGL(
  pi_Line     IN ANLAGE.ANLAGE%TYPE,
  pi_ME_ID    IN MAT.ME_ID%TYPE,
  pi_PG_ID    IN PG.PG_ID%TYPE:=NULL,
  pi_Context  IN VARCHAR2)
;

-- ===========================================================================
-- PROCEDURE:   callSendReqStImageMES2CGL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Request stock image
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE callSendReqStImageMES2CGL(
  pi_Line     IN ANLAGE.ANLAGE%TYPE,
  pi_Field    IN Feld.FeldBez%TYPE,
  pi_Row      IN REIHE.REIHEBEZ%TYPE,
  pi_Slot     IN PLATZ.PLATZBEZ%TYPE,
  pi_LAGENR   IN PLATZ.LAGENR%TYPE  
)
;

-- ===========================================================================
-- PROCEDURE:   callSendPingMES2CGL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Alive request to the receiving station; should be responded by an PingAck telegram
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE callSendPingMES2CGL
;

-- ===========================================================================
-- PROCEDURE:   callSendPingAckMES2CGL
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Ping acknowledge. Indicates a fundamental proof of life of the sending system, not just of the technical communication channel.
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE callSendPingAckMES2CGL(
  pi_SeqNo     IN VARCHAR2
)
;

-- ===========================================================================
-- PROCEDURE:   callSendGeneralAckPES2L2
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Logical acknowledge
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
--
-- ===========================================================================
PROCEDURE callSendGeneralAckMES2CGL(
  pi_Coil_Id  IN MAT.BEZEICHNUNG%TYPE,
  pi_AckState IN gloTlgL2Prj.typTlgAckState
)
;

-- ===========================================================================
-- PROCEDURE:   dispatch
--
-- DESCRIPTION: Sendeauftrag abhaengig vom Code weiterleiten
--
-- HISTORY:     Generated on Wed Nov 06 16:54:20 CST 2013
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
