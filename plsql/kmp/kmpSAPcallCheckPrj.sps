CREATE OR REPLACE PACKAGE kmpSAPcallCheckPrj AS
-- last update $Author: LCMiao $ $Date:: 2013-11-26 19:39:11 +0800 #$ $Revision: 1225 $
-- =========================================================================
--
-- Copyright (C) 2011 PSI Metals
--
-- PACKAGE:     kmpSAPcallCheckPrj
--
-- DESCRIPTION: Check and trigger generating of messages to SAP
--
--  This packages checks for SAP integration if a message to
--  SAP has to be sent or not.
--  On successfull pass of the check the sending of the
--  message will be handed over to the business logic.
--
--  Default checks are described to each procedure,
--  other checks can be added according to projects needs
--
--    Procedures supported:
--    L_send
--    sendForPOCreate
--    sendForPOChange
--    sendForPOConfirm
--    sendForPOConfCancel
--    sendForPOTechClose
--    sendForGMConfirm
--    sendForBatchChar
--    sendForInspecResult
--
-- USAGE EXAMPLE:
--
-- HISTORY:     bg 2011-04-26 redesign
--
-- =========================================================================

-- clobal constants
-- ----------------
SIBBSYSTEM   CONSTANT DDSAP_SIBBDEF.DDSYSTEM%TYPE := 'SAP';

-- global types
-- -----------

-- global variables
-- ----------------

--
-- =========================================================================
--
-- PROCEDURE:   sendForPoCreate
--
-- DESCRIPTION: Procedure?to request the creation of a production order in SAP
--
-- PARAMETER:
-- @param       pi_TransBuf  IN gloIpc.typMesgBuf transfer buffer
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-26 created
--
--==========================================================================
PROCEDURE sendForPOCreate(
  pi_TransBuf  IN gloIpc.typMesgBuf
);

-- =========================================================================
--
-- PROCEDURE:   sendForPOChange
--
-- DESCRIPTION: Procedure?to update a production order in SAP
--
-- PARAMETER:
-- @param       pi_TransBuf  IN gloIpc.typMesgBuf transfer buffer
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-26 created
--
--==========================================================================
PROCEDURE sendForPOChange(
  pi_TransBuf  IN gloIpc.typMesgBuf
);

-- =========================================================================
--
-- PROCEDURE:   sendForPOConfirm
--
-- DESCRIPTION: sends the time ticket according to production journal
--
-- PARAMETER:
-- @param       pi_TransBuf  IN gloIpc.typMesgBuf transfer buffer
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-26 created
--
--==========================================================================
PROCEDURE sendForPOConfirm(
  pi_TransBuf  IN gloIpc.typMesgBuf
);

-- =========================================================================
--
-- PROCEDURE:   sendForPOConfCancel
--
-- DESCRIPTION: sends the time ticket cancellation
--              according to production journal
--
-- PARAMETER:
-- @param       pi_TransBuf  IN gloIpc.typMesgBuf transfer buffer
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-26 created
--
--==========================================================================
PROCEDURE sendForPOConfCancel(
  pi_TransBuf  IN gloIpc.typMesgBuf
);

-- =========================================================================
--
-- PROCEDURE:    sendForPOStateChange
--
-- DESCRIPTION:  Procedure? checks? on PO State change activities?
--               if a message to the SAP system has to be sent or not.
--               State change  to PO is production step related to find
--               the corresponding SAP PO
--
--               Relation of FAU.F_STATUS to SAP (=ERP) Status is defined in
--               table VLF_STATUS also order of state changes
--
-- NOTE:?        project specific rules for state change
--               should be?described here as well !
--
--
-- PARAMETER:    event context might be null if no data are available
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-03-31  created
--
--==========================================================================
PROCEDURE sendForPOStateChange(
  pi_FA_Nr        IN  FAG.FA_NR%TYPE
 ,pi_AG_ID        IN  FAG.AG_ID%TYPE
 ,pi_F_StatusOld  IN  FAU.F_Status%TYPE
 ,pi_F_StatusNew  IN  FAU.F_Status%TYPE
 ,pi_EK           IN  gloDefPrj.typEreigniskontextPrj := NULL
 ,po_ControlId    OUT ERP_CONTROL.CONTROLID%TYPE
)
;
-- =========================================================================
--
-- PROCEDURE:   sendForPOTechClose
--
-- DESCRIPTION: Procedure?send the technical close to SAP
--
-- PARAMETER:
-- @param       pi_TransBuf  IN gloIpc.typMesgBuf transfer buffer
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-26 created
--
--==========================================================================
PROCEDURE sendForPOTechClose(
  pi_TransBuf  IN gloIpc.typMesgBuf
);

-- =========================================================================
--
-- PROCEDURE:    sendForPOTechClose
--
-- DESCRIPTION:  Procedure? checks? on PO State change for technical closure
--               of PO if a message to the SAP system has to be sent or not.
--
--               All related  SAP POs will get a technical close
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-05-27  created
--
--==========================================================================
PROCEDURE sendForPOTechClose(
  pi_FA_Nr        IN  FAG.FA_NR%TYPE
 ,po_ControlId    OUT ERP_CONTROL.CONTROLID%TYPE
)
;
-- =========================================================================
--
-- PROCEDURE:   sendForGMConfirm
--
-- DESCRIPTION: Procedure?sends the goods movement message
--
-- PARAMETER:
-- @param       pi_TransBuf  IN gloIpc.typMesgBuf transfer buffer
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-26 created
--
--==========================================================================
PROCEDURE sendForGMConfirm(
  pi_TransBuf  IN gloIpc.typMesgBuf
);

-- =========================================================================
--
-- PROCEDURE:   sendForBatchChar
--
-- DESCRIPTION: Procedure?sends batch characteristics
--
-- PARAMETER:
-- @param       pi_TransBuf  IN gloIpc.typMesgBuf transfer buffer
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-26 created
--
--==========================================================================
PROCEDURE sendForBatchChar(
  pi_TransBuf  IN gloIpc.typMesgBuf
);

-- =========================================================================
--
-- PROCEDURE:   sendForInspecResult
--
-- DESCRIPTION: Procedure?sends inspection results to SAP
--
-- PARAMETER:
-- @param       pi_TransBuf  IN gloIpc.typMesgBuf transfer buffer
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-26 created
--
--==========================================================================
PROCEDURE sendForInspecResult(
  pi_TransBuf  IN gloIpc.typMesgBuf
);
--
-- =========================================================================
--
-- PROCEDURE:   sendForContainerComplete
--
-- DESCRIPTION: Procedure releases container in SAP
--
-- PARAMETER:
-- @param       pi_TransBuf  IN gloIpc.typMesgBuf transfer buffer
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-06-21 created
--
--==========================================================================
PROCEDURE sendForContainerComplete(
  pi_TransBuf  IN gloIpc.typMesgBuf
);

--
-- =========================================================================
--
-- PROCEDURE:   sendForPickConfirm
--
-- DESCRIPTION: Procedure sends picking confirmation
--
-- PARAMETER:
-- @param       pi_TransBuf  transfer buffer
--
-- EXCEPTIONS:  none
--
-- HISTORY:     clu 2013-11-26 created
--
--==========================================================================
PROCEDURE sendForPickConfirm(
  pi_TransBuf  IN gloIpc.typMesgBuf
);
-- =========================================================================
--
-- PROCEDURE:   sendForConfirmLoad
--
-- DESCRIPTION: Procedure load confirm request
--
-- PARAMETER:
-- @param       pi_TransBuf  transfer buffer
--
-- EXCEPTIONS:  none
--
-- HISTORY:     clu 2013-11-26 created
--
--==========================================================================
PROCEDURE sendForConfirmLoad(
  pi_TransBuf  IN gloIpc.typMesgBuf
);
-- =========================================================================
END kmpSAPcallCheckPrj;
/

