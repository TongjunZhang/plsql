CREATE OR REPLACE PACKAGE gloIpcODPrj AS
-- ===========================================================================
--
--               Copyright (C) 2008 PSI BT
--
-- PACKAGE:      gloIpcODPrj
--
-- DESCRIPTION: Project specific constants and services for the
--              inter process communication with OD
--
--              For the receiver process the following will be defined:
--
--              - Structure: typMesgBuf_GEN_TLG_OD
--                Sum of all parameters of messages which the process is
--                able to receive process.
--
--              - Procedure: sendMesg_GEN_TLG_OD
--                Method for sending a message to this process.
--
--              - Procedure: konvMesgBuf_GEN_TLG_OD
--                Method to convert the message buffer of a received message
--                into the process specific structure.
--
--                For the message type there is a constant:
--                IPC_MESGCODE_GEN_TLG_OD
--
--
-- HISTORY:     wf 2008-04-13 created for SIBB
--              wf 2011-02-20 replace SAP by OD overall
-- ===========================================================================


-- Allgemeine Konstanten und Typen
-- -------------------------------

IPC_DEFAULT_PRIO        CONSTANT INTEGER := 5;

SUBTYPE typMesgCode IS gloIpc.typMesgCode;
SUBTYPE typIpcName  IS gloIpc.typIpcName;

-- -------------------------------------------------------------------------
-- constants for process GEN_TLG_OD
-- -------------------------------------------------------------------------

--PROC_GEN_TLG_OD        CONSTANT GLO_PROC.ProcName%TYPE := gloPrj.PROC_PREFIX ||'_OD_GEN';

-- NOTE:
-- 1. make sure to keep the same oder as in pack and unpack procedure
-- 2. if you expand the type in or after commissioning, please make sure
--    that there is an append to type definition only, otherwise old error
--    entries cannot be read using convert procedure

TYPE typMesgBuf_GEN_TLG_OD IS RECORD
  (
   -- begin for usage with ERP_CONTROL - always keep this lines
   MsgId             ERP_CONTROL.MSGID%TYPE
  ,ControlId         ERP_CONTROL.CONTROLID%TYPE
  ,ContainerId       ERP_CONTROL.CONTAINERID%TYPE
  ,FlagLastTlg       BOOLEAN
  ,TlgId             gloTlg.typTlgType
  ,TlgName           gloTlg.typTlgType
  ,Action            ERP_CONTROL.ACTION%TYPE
  ,ObjName           DDSAP_ATTR.ObjNAME%TYPE
  ,ControlIdRef      ERP_CONTROL.CONTROLIDREF%TYPE
   -- end for usage with ERP_CONTROL

--  ,DateVal           DATE
--  ,PG_ID             PG.PG_ID%TYPE
--  ,EreignisId        MATEREIGNIS.EREIGNISID%TYPE
--  ,ME_ID             MAT.ME_ID%TYPE
  ,FA_Nr             MAT.FA_NR%TYPE
  ,AG_ID             MAT.AG_ID%TYPE
--  ,ERPWerk           MAT.ERPWERK%TYPE
--  ,ERPLagerort       MAT.ERPLAGERORT%Type
--  ,ERPMaterialNr     MAT.ERPMaterialNr%TYPE
--  ,ERPChargeNr       MAT.ERPChargeNr%TYPE
--  ,InspectionLotId   InspectionLot.InspectionLotId%TYPE
 -- ,Gew               MAT.GEW%TYPE
 -- ,AuNr              MAT.AU_NRIST%TYPE
 -- ,UPosNr            MAT.UPOS_NRIST%TYPE
  ,F_StatusOld         FAU.F_Status%TYPE
  ,F_StatusNew         FAU.F_Status%TYPE
  );


-- -------------------------------------------------------------------------
-- IPCCODE for process GEN_TLG_OD
-- -------------------------------------------------------------------------


-- GloIpc message: GEN_TLG_OD
-- Parameter:
IPC_MESGCODE_GEN_TLG_OD CONSTANT typMesgCode := 'GEN_TLG_OD';

-- =========================================================================
--
-- PROCEDURE:    sendMesg_GEN_TLG_OD
--
-- DESCRIPTION:  Sends a message to a process GEN_TLG_OD
--
-- HISTORY:      wf 2008-04-13 created
-- =========================================================================
PROCEDURE sendMesg_GEN_TLG_OD (
  pi_MesgBuf            IN      typMesgBuf_GEN_TLG_OD,
  pi_Prio               IN      INTEGER DEFAULT IPC_DEFAULT_PRIO
);

-- =========================================================================
--
-- PROCEDURE:    konvMesgBuf_GEN_TLG_OD
--
-- DESCRIPTION:  Converts the message buffer (Prozess GEN_TLG_OD)
--
--               Extracts the elements of the message buffer and stores
--               them in the appropriate structure.
--
-- HISTORY:      wf 2008-04-13 created
--
-- =========================================================================
PROCEDURE konvMesgBuf_GEN_TLG_OD (
  pi_MesgBuf            IN      gloIpc.typMesgBuf,
  po_MesgBuf            OUT     typMesgBuf_GEN_TLG_OD
);

-- =========================================================================
END gloIpcODPrj;
/


