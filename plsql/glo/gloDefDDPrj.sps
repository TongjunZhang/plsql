CREATE OR REPLACE PACKAGE gloDefDDPrj AS
-- =========================================================================
--              Copyright (C) 2008 PSI
--
-- PACKAGE:     gloDefDDPrj
--
-- DESCRIPTION: constant values used with DD
--
-- HISTORY:     wf 2008-07-08 created
--              wf 2008-10-13 DDSAP information moved to SAP_SIBB gloDefDDSAP
--              cw 2008-10-28 DATATYPE constants added
--              nr 2009-02-01 5 new DATATYPE constants added
--
-- =========================================================================

-- structure used to store the table record data when working
-- with DD. The structure should contain row types of all reel
-- tables the data dictionary operates with. If a real table
-- is defined in DD_Obj, but isn't defined here, please place
-- this table in this the structure
-- -----------------------------------------------------------

TYPE typRecordList IS RECORD (
  -- project-specific data record
  -- (e.g. PES/WTM/SAP etc. specific data structures)
  vMAT MAT%ROWTYPE
);

-- =========================================================================
END gloDefDDPrj;
/

