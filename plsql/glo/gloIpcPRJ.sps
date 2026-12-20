CREATE OR REPLACE PACKAGE gloIpcPRJ AS
-- ===========================================================================
--
-- Copyright (C) 2008 PSI BT
--
-- PACKAGE:     gloIpcPRJ
--
-- DESCRIPTION: Project specific constants and services for the inter process
-- communication.
--
-- For each receiver process the following will be defined:
--
--  - Structure: typMesgBuf_<PROZESSNAME>
--       Sum of all parameters of messages which the process ist able to receive
--       process.
--
-- - Procedure: sendMesg_<PROZESSNAME>
--     Method for sending a message to this process.
--
-- - Procedure: konvMesgBuf_<PROZESSNAME>
--     Method to convert the message buffer of a received message into the
--     process specific structure.
--
-- For each message type there is a constant:
--                 IPC_MESGCODE_<NachrichtenKurzBezeichnung>
--
-- ATTENTION: You may collect processes having similar tasks (e.g. interface
--  processes). You may also collect identical messages for different processes
--  in one message.
--
-- HISTORY:
--
 --
-- ===========================================================================


-- Allgemeine Konstanten und Typen
-- -------------------------------

IPC_DEFAULT_PRIO        CONSTANT INTEGER := 5;

SUBTYPE typMesgCode IS gloIpc.typMesgCode;
SUBTYPE typIpcName  IS gloIpc.typIpcName;


-- ----------------------------------------------------
-- ----- Konstanten, Typen fuer Prozess <PRJ>_<PROCESS>
-- ----------------------------------------------------
TYPE typMesgBuf_GEN_PLTCM IS RECORD
(
  MsgId           VARCHAR2(10), --From tlgMESxPLTCM
  TlgId           gloTlg.typTlgType,
  Receiver        VARCHAR2(8),  --From tlgMESxPLTCM
  ME_ID           MAT.ME_ID%TYPE,
  BEZEICHNUNG     MAT.BEZEICHNUNG%TYPE,
  BUNDLEID        MAT.ME_ID%TYPE,
  FELDBEZ         FELD.FELDBEZ%TYPE,
  REIHEBEZ        REIHE.REIHEBEZ%TYPE,
  PLATZBEZ        PLATZ.PLATZBEZ%TYPE,
  LAGENR          LAGER.LAGENR%TYPE,
  TMBEZ           TM.TMBEZ%TYPE,
  Context         VARCHAR2(16),
  AckFlag         gloTlgL2Prj.typTlgAckReq,
  InfoCode        gloTlgL2Prj.typTlgInfoCode,
  InfoText        gloTlgL2Prj.typTlgInfoText,
  AckState        gloTlgL2Prj.typTlgAckState,
  Info            VARCHAR2(255),
  Line            ANLAGE.ANLAGE%TYPE,
  PG_ID           PG.PG_ID%TYPE,
  EquipmentId     Equipment.EQUIPMENTID%TYPE
);

TYPE typMesgBuf_GEN_RSMS IS RECORD
(
  MsgId           VARCHAR2(10),
  TlgId           gloTlg.typTlgType,
  Receiver        VARCHAR2(8),
  EQUIPMENTTYPE   Equipment.EQUIPMENTTYPE%TYPE,
  Context         VARCHAR2(16),
  AckFlag         gloTlgL2Prj.typTlgAckReq,
  InfoCode        gloTlgL2Prj.typTlgInfoCode,
  InfoText        gloTlgL2Prj.typTlgInfoText,
  AckState        gloTlgL2Prj.typTlgAckState,
  Info            VARCHAR2(255),
  Line            ANLAGE.ANLAGE%TYPE,
  EquipmentId     Equipment.EQUIPMENTID%TYPE,
  EquipmentNAME   Equipment.EQUIPMENTNAME%TYPE,
  EquipmentState  Equipment.STATUSCODE%TYPE,
  StandNo         NUMBER
);


-- ----------------------------------------------------
-- ----- Konstanten, Typen fuer Prozess <PRJ>_<PROCESS>
-- ----------------------------------------------------
TYPE typMesgBuf_GEN_CAL IS RECORD
(
  MsgId           VARCHAR2(10), --From tlgMESxPLTCM
  TlgId           gloTlg.typTlgType,
  Receiver        VARCHAR2(8),  --From tlgMESxPLTCM
  ME_ID           MAT.ME_ID%TYPE,
  BEZEICHNUNG     MAT.BEZEICHNUNG%TYPE,
  BUNDLEID        MAT.ME_ID%TYPE,
  FELDBEZ         FELD.FELDBEZ%TYPE,
  REIHEBEZ        REIHE.REIHEBEZ%TYPE,
  PLATZBEZ        PLATZ.PLATZBEZ%TYPE,
  LAGENR          LAGER.LAGENR%TYPE,
  TMBEZ           TM.TMBEZ%TYPE,
  Context         VARCHAR2(16),
  AckFlag         gloTlgL2Prj.typTlgAckReq,
  InfoCode        gloTlgL2Prj.typTlgInfoCode,
  InfoText        gloTlgL2Prj.typTlgInfoText,
  AckState        gloTlgL2Prj.typTlgAckState,
  Info            VARCHAR2(255),
  Line            ANLAGE.ANLAGE%TYPE,
  PG_ID           PG.PG_ID%TYPE,
  EquipmentId     Equipment.EQUIPMENTID%TYPE
);

TYPE typMesgBuf_GEN_PCKGL IS RECORD
(
  MsgId           VARCHAR2(10),
  TlgId           gloTlg.typTlgType,
  Receiver        VARCHAR2(8),
  Line            ANLAGE.ANLAGE%TYPE,
  ME_ID           MAT.ME_ID%TYPE,
  --ReqStkImgMES2PCKGL
  FELDBEZ         FELD.FELDBEZ%TYPE,
  REIHEBEZ        REIHE.REIHEBEZ%TYPE,
  PLATZBEZ        PLATZ.PLATZBEZ%TYPE,
  LAGENR          LAGER.LAGENR%TYPE,
  --LineSeqMES2PCKGL
  BEZEICHNUNG     MAT.BEZEICHNUNG%TYPE,
  PG_ID           PG.PG_ID%TYPE,
  EventCode       VARCHAR2(10),
  --REQUEST
  --DELETE
  --RELEASE
  --UPDATE
  --INTERRUPT
  --PingAck
  TelegramSeqNo   VARCHAR2(10),
  AckFlag         gloTlgL2Prj.typTlgAckReq,
  InfoCode        gloTlgL2Prj.typTlgInfoCode,
  InfoText        gloTlgL2Prj.typTlgInfoText,
  AckState        gloTlgL2Prj.typTlgAckState,
  Info            VARCHAR2(255)
);

TYPE typMesgBuf_GEN_RCL IS RECORD
(
  MsgId           VARCHAR2(10),
  TlgId           gloTlg.typTlgType,
  Receiver        VARCHAR2(8),
  Line            ANLAGE.ANLAGE%TYPE,
  ME_ID           MAT.ME_ID%TYPE,
  --ReqStkImgMES2PCKGL
  FELDBEZ         FELD.FELDBEZ%TYPE,
  REIHEBEZ        REIHE.REIHEBEZ%TYPE,
  PLATZBEZ        PLATZ.PLATZBEZ%TYPE,
  LAGENR          LAGER.LAGENR%TYPE,
  --LineSeqMES2PCKGL
  BEZEICHNUNG     MAT.BEZEICHNUNG%TYPE,
  PG_ID           PG.PG_ID%TYPE,
  EventCode       VARCHAR2(10),
  --REQUEST
  --DELETE
  --RELEASE
  --UPDATE
  --INTERRUPT
  --PingAck
  TelegramSeqNo   VARCHAR2(10),
  AckFlag         gloTlgL2Prj.typTlgAckReq,
  InfoCode        gloTlgL2Prj.typTlgInfoCode,
  InfoText        gloTlgL2Prj.typTlgInfoText,
  AckState        gloTlgL2Prj.typTlgAckState,
  Info            VARCHAR2(255)
);
-- ----------------------------------------------------
-- ----- Konstanten, Typen fuer Prozess <PRJ>_<PROCESS>
-- ----------------------------------------------------
TYPE typMesgBuf_GEN_CGL IS RECORD
(
  MsgId           VARCHAR2(10), --From tlgMESxPLTCM
  TlgId           gloTlg.typTlgType,
  Receiver        VARCHAR2(8),  --From tlgMESxPLTCM
  ME_ID           MAT.ME_ID%TYPE,
  BEZEICHNUNG     MAT.BEZEICHNUNG%TYPE,
  BUNDLEID        MAT.ME_ID%TYPE,
  FELDBEZ         FELD.FELDBEZ%TYPE,
  REIHEBEZ        REIHE.REIHEBEZ%TYPE,
  PLATZBEZ        PLATZ.PLATZBEZ%TYPE,
  LAGENR          LAGER.LAGENR%TYPE,
  TMBEZ           TM.TMBEZ%TYPE,
  Context         VARCHAR2(16),
  AckFlag         gloTlgL2Prj.typTlgAckReq,
  InfoCode        gloTlgL2Prj.typTlgInfoCode,
  InfoText        gloTlgL2Prj.typTlgInfoText,
  AckState        gloTlgL2Prj.typTlgAckState,
  Info            VARCHAR2(255),
  Line            ANLAGE.ANLAGE%TYPE,
  PG_ID           PG.PG_ID%TYPE,
  EquipmentId     Equipment.EQUIPMENTID%TYPE
);
/*
TYPE typMesgBuf_<PRJ>_<PROCESS> IS RECORD
  (<Param1>             <ParamTyp1>,
   <Param2>             <ParamTyp2>
   );

-- Nachricht: <Beschreibung Message1>
-- Parameter: <Liste der zu setzenden Parameter fuer Message2>*/
IPC_MESGCODE_PLTCM CONSTANT typMesgCode := 'GEN_TLG_PLTCM';

IPC_MESGCODE_RSMS  CONSTANT typMesgCode := 'GEN_TLG_RSMS';
IPC_MESGCODE_CAL   CONSTANT typMesgCode := 'GEN_TLG_CAL';
IPC_MESGCODE_CGL   CONSTANT typMesgCode := 'GEN_TLG_CGL';

IPC_MESGCODE_PCKGL CONSTANT typMesgCode := 'GEN_TLG_PCKGL';
IPC_MESGCODE_RCL   CONSTANT typMesgCode := 'GEN_TLG_RCL';

-- ===========================================================================
--
-- PROCEDURE:    sendMesg_<PRJ>_<PROCESS>
--
-- DESCRIPTION: Sends a message to a process <PRJ>_<PROCESS>
--
-- ===========================================================================

PROCEDURE sendMesg_RSMS (
  pi_MesgCode           IN      gloIpc.typMesgCode,
  pi_MesgBuf            IN      typMesgBuf_GEN_RSMS,
  pi_Prio               IN      INTEGER DEFAULT IPC_DEFAULT_PRIO);

-- ===========================================================================
--
-- PROCEDURE:    sendMesg_<PRJ>_<PROCESS>
--
-- DESCRIPTION: Sends a message to a process <PRJ>_<PROCESS>
--
-- ===========================================================================
PROCEDURE sendMesg_PLTCM (
  pi_MesgCode           IN      gloIpc.typMesgCode,
  pi_MesgBuf            IN      typMesgBuf_GEN_PLTCM,
  pi_Prio               IN      INTEGER DEFAULT IPC_DEFAULT_PRIO);

-- ===========================================================================
--
-- PROCEDURE:    sendMesg_<PRJ>_<PROCESS>
--
-- DESCRIPTION: Sends a message to a process <PRJ>_<PROCESS>
--
-- ===========================================================================
PROCEDURE sendMesg_PCKGL (
  pi_MesgCode           IN      gloIpc.typMesgCode,
  pi_MesgBuf            IN      typMesgBuf_GEN_PCKGL,
  pi_Prio               IN      INTEGER DEFAULT IPC_DEFAULT_PRIO);

-- ===========================================================================
--
-- PROCEDURE:    sendMesg_<PRJ>_<PROCESS>
--
-- DESCRIPTION: Sends a message to a process <PRJ>_<PROCESS>
--
-- ===========================================================================
PROCEDURE sendMesg_RCL (
  pi_MesgCode           IN      gloIpc.typMesgCode,
  pi_MesgBuf            IN      typMesgBuf_GEN_RCL,
  pi_Prio               IN      INTEGER DEFAULT IPC_DEFAULT_PRIO);

-- ===========================================================================
--
-- PROCEDURE:    sendMesg_<PRJ>_<PROCESS>
--
-- DESCRIPTION: Sends a message to a process <PRJ>_<PROCESS>
--
-- ===========================================================================
PROCEDURE sendMesg_CAL (
  pi_MesgCode           IN      gloIpc.typMesgCode,
  pi_MesgBuf            IN      typMesgBuf_GEN_CAL,
  pi_Prio               IN      INTEGER DEFAULT IPC_DEFAULT_PRIO);

-- ===========================================================================
--
-- PROCEDURE:    sendMesg_<PRJ>_<PROCESS>
--
-- DESCRIPTION: Sends a message to a process <PRJ>_<PROCESS>
--
-- ===========================================================================
PROCEDURE sendMesg_CGL (
  pi_MesgCode           IN      gloIpc.typMesgCode,
  pi_MesgBuf            IN      typMesgBuf_GEN_CGL,
  pi_Prio               IN      INTEGER DEFAULT IPC_DEFAULT_PRIO);

-- ===========================================================================
--
-- PROCEDURE:    konvMesgBuf_<PRJ>_<PROCESS>
--
-- DESCRIPTION: Converts the message buffer (Prozess <PRJ>_<PROCESS>)
--
-- Extracts the elements of the message buffer and stores them in the
-- appropriate structure.
--
-- ===========================================================================
PROCEDURE konvMesgBuf_PLTCM (
  pi_MesgBuf            IN      gloIpc.typMesgBuf,
  po_MesgBuf            OUT     typMesgBuf_GEN_PLTCM);


-- ===========================================================================
--
-- PROCEDURE:    konvMesgBuf_<PRJ>_<PROCESS>
--
-- DESCRIPTION: Converts the message buffer (Prozess <PRJ>_<PROCESS>)
--
-- Extracts the elements of the message buffer and stores them in the
-- appropriate structure.
--
-- ===========================================================================
PROCEDURE konvMesgBuf_PCKGL (
  pi_MesgBuf            IN      gloIpc.typMesgBuf,
  po_MesgBuf            OUT     typMesgBuf_GEN_PCKGL);

-- ===========================================================================
--
-- PROCEDURE:    konvMesgBuf_<PRJ>_<PROCESS>
--
-- DESCRIPTION: Converts the message buffer (Prozess <PRJ>_<PROCESS>)
--
-- Extracts the elements of the message buffer and stores them in the
-- appropriate structure.
--
-- ===========================================================================
PROCEDURE konvMesgBuf_RCL (
  pi_MesgBuf            IN      gloIpc.typMesgBuf,
  po_MesgBuf            OUT     typMesgBuf_GEN_RCL);

-- ===========================================================================
--
-- PROCEDURE:    konvMesgBuf_<PRJ>_<PROCESS>
--
-- DESCRIPTION: Converts the message buffer (Prozess <PRJ>_<PROCESS>)
--
-- Extracts the elements of the message buffer and stores them in the
-- appropriate structure.
--
-- ===========================================================================
PROCEDURE konvMesgBuf_RSMS (
  pi_MesgBuf            IN      gloIpc.typMesgBuf,
  po_MesgBuf            OUT     typMesgBuf_GEN_RSMS);

  -- ===========================================================================
--
-- PROCEDURE:    konvMesgBuf_<PRJ>_<PROCESS>
--
-- DESCRIPTION: Converts the message buffer (Prozess <PRJ>_<PROCESS>)
--
-- Extracts the elements of the message buffer and stores them in the
-- appropriate structure.
--

-- ===========================================================================

PROCEDURE konvMesgBuf_CAL (
  pi_MesgBuf            IN      gloIpc.typMesgBuf,
  po_MesgBuf            OUT     typMesgBuf_GEN_CAL);
  -- ===========================================================================
--
-- PROCEDURE:    konvMesgBuf_<PRJ>_<PROCESS>
--
-- DESCRIPTION: Converts the message buffer (Prozess <PRJ>_<PROCESS>)
--
-- Extracts the elements of the message buffer and stores them in the
-- appropriate structure.
--

-- ===========================================================================

PROCEDURE konvMesgBuf_CGL (
  pi_MesgBuf            IN      gloIpc.typMesgBuf,
  po_MesgBuf            OUT     typMesgBuf_GEN_CGL);

-- ===========================================================================

END gloIpcPRJ;





/
