CREATE OR REPLACE PACKAGE kmpODMapping2PolPrj AS
-- ===========================================================================
-- Copyright (C) 2013 PSI Metals
--
-- PACKAGE:      kmpODMapping2PolPrj
--
-- DESCRIPTION:
--
-- HISTORY:      xp 2013-12-06 created
--
-- ===========================================================================

-- global constants
-- ----------------


-- global types
-- -----------

-- global variables
-- ----------------

-- =========================================================================
--
-- PROCEDURE:    L_mappingPOLineOperation
--
-- DESCRIPTION:  since job_id/resource in OD is difficult to change, make a
--               tricky mapping
--
-- HISTORY:      2013-12-04 xp created
--
-- =========================================================================
PROCEDURE mappingPOLineOperation(
  pio_POLineOperation  IN OUT  tabODT_POLineOperation.typTabRow
)
;
--
-- =========================================================================
--
-- PROCEDURE:    L_mappingPOOperation
--
-- DESCRIPTION:  since job_id/resource in OD is difficult to change, make a
--               tricky mapping
--
-- HISTORY:      2013-12-04 xp created
--
-- =========================================================================
PROCEDURE mappingPOOperation(pio_POOperation  IN OUT  tabODT_POOperation.typTabRow)
;

END kmpODMapping2PolPrj;
