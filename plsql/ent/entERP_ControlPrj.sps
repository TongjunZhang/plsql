CREATE OR REPLACE PACKAGE entERP_ControlPrj AS
-- =========================================================================
--
-- Copyright (C) 2009 PSI BT
--
-- PACKAGE:     entERP_ControlPrj
--
-- DESCRIPTION: User exit for handling to table ERP_Control
--
-- USAGE EXAMPLE:
--
-- HISTORY:     moer 2010-06-22 create
--                              move functions from entERP_Control
--
-- last update $Author: LCMiao $ $Date:: 2013-11-28 18:20:02 +0800 #$ $Revision: 1251 $
--
-- =========================================================================

-- global constants
-- ----------------
-- constants with Error class
ERRORCLASS_INFO      CONSTANT ERP_CONTROL.ERRORCLASS%TYPE := 'INFO';
ERRORCLASS_WARN      CONSTANT ERP_CONTROL.ERRORCLASS%TYPE := 'WARNING';
ERRORCLASS_ABORT     CONSTANT ERP_CONTROL.ERRORCLASS%TYPE := 'ABORT';
ERRORCLASS_TIMEOUT   CONSTANT ERP_CONTROL.ERRORCLASS%TYPE := 'TIMEOUT';
ERRORCLASS_ERROR_ERP CONSTANT ERP_CONTROL.ERRORCLASS%TYPE := 'ERP ERROR';
ERRORCLASS_ERROR_S   CONSTANT ERP_CONTROL.ERRORCLASS%TYPE := 'ERROR SEND';
ERRORCLASS_ERROR_R   CONSTANT ERP_CONTROL.ERRORCLASS%TYPE := 'ERROR RCV';

-- global types
-- ------------

-- global variables
-- -----------------

-- =========================================================================
--
-- PROCEDURE:    getECToHeaderTlgMsgId
--
-- DESCRIPTION:  get ERP_CONTROL row to TlsgMsgId from header structure
--               e.g. for SAPT_SAPHEADER
--
--
-- HISTORY:      wf 2007-08-05  created
--               wf 2011-06-12  renamed, add pi_Sytsem
--
-- @param pi_TlgMsgId   string for header TlgMsgId e.g. SAPT_SAPHEADER.TlgMsgID%TYPE
--
-- @param po_ECrow      ERP_CONTROL row
-- @param pi_TlgName    message name to identify a destinct haeder, Default NULL
-- @param pi_System     used DDsystem with the interface handling, Default NULL
--
--
-- @throws  GloErr4GLO.raiseRowNotExist   if header structure does not exit
-- @throws  GloErr4GLO.raiseTooManyRow    if more than one header was found
--
--
--==========================================================================
PROCEDURE getECToHeaderTlgMsgId(
  pi_TlgMsgId IN   VARCHAR2
 ,po_ECrow    OUT  ERP_CONTROL%ROWTYPE
 ,pi_TlgName  IN   ERP_CONTROL.MessageType%TYPE DEFAULT NULL
 ,pi_System   IN   DD_VLSYSTEM.DDSYSTEM%TYPE    DEFAULT NULL
)
;

-- =========================================================================
--
-- FUNCTION:    getText2TCQState
--
-- DESCRIPTION:  retuns text value to TCQ state definitions
--
--
-- EXCEPTION:   none
--
-- HISTORY:     wf 2009-08-19 created
--
-- =========================================================================
FUNCTION getText2TCQState(
  pi_TCQState   IN  INTEGER
)
RETURN  VARCHAR2
;

-- =========================================================================
--
-- PROCEDURE:    init
--
-- DESCRIPTION:  fills in project specific basic values to structure of ERP_CONTROL
--
--
-- HISTORY:      wf 2011-10-26  created
--
-- @param pio_ERP_CONTROL   control entry to be initialized
-- @param pi_EK             event context used for initializing (default NULL)
--
-- @throws none
--
--==========================================================================
PROCEDURE init(
  pio_ERP_CONTROL IN OUT ERP_CONTROL%ROWTYPE
 ,pi_EK           IN     gloDefPrj.typEreigniskontextPrj  DEFAULT NULL
)
;
-- =========================================================================
END entERP_ControlPrj;



/

