CREATE OR REPLACE PACKAGE kmpMatQMPESPrj AS
-- ===========================================================================
--
-- Copyright (C) 2011 PSI Metals
--
-- PACKAGE:      kmpMatQMPESPrj
--
-- DESCRIPTION: This component provides project specific user exists around
--               the bookings by standard package kmpMatQMPES
--
-- USAGE EXAMPLE:
--
-- HISTORY:      spo    02.03.2011    creation
--               spo    21.04.2011    added getPrjSettings4DownGrade
--                                    added getPrjSettings4Deallocate
--
-- last update $Author: jli $ $Date:: 2013-11-29 18:49:03 +0800 #$ $Revision: 1256 $
--
-- ===========================================================================
--
-- Globale Konstanten
-- ------------------
--
-- Globale Typen
-- -------------
--
-- Globale Variablen
-- -----------------

-- ===========================================================================
--
-- PROCEDURE:    preUnblock
--
-- DESCRIPTION:  Checks and actions before unblock of material defects
--
-- PARAMETER:    pio_MatPrjRec     Material record
--               pio_Matfehler_L   material defects to be unblocked
--               pio_EK            event context
--
-- ===========================================================================
PROCEDURE preUnblock (
  pio_MatPrjRec    IN OUT gloDefPrj.typMatPrjRec,
  pio_MatFehler_L  IN OUT gloDefPES.typMatFehler_L,
  pio_EK           IN OUT gloDefPrj.typEreigniskontextPrj
  );

-- ===========================================================================
--
-- PROCEDURE:    postUnblock
--
-- DESCRIPTION:  Checks and actions after unblock of material defects
--
-- PARAMETER:    pio_MatPrjRec     Material record
--               pio_Matfehler_L   material defects to be unblocked
--               pio_EK            event context
--
-- ===========================================================================
PROCEDURE postUnblock (
  pio_MatPrjRec    IN OUT gloDefPrj.typMatPrjRec,
  pio_MatFehler_L  IN OUT gloDefPES.typMatFehler_L,
  pio_EK           IN OUT gloDefPrj.typEreigniskontextPrj
  );

-- ===========================================================================
--
-- PROCEDURE:    preDowngrade
--
-- DESCRIPTION:  Checks and actions before downgrade of material
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pio_Matfehler_L         material defects to be settled
--               pi_BewertungTechnisch   new quality specification
--               pi_ERPMaterialNr        new material master
--               pio_EK                  event context, eg with reason for downgrade
--
-- ===========================================================================
PROCEDURE preDowngrade (
  pio_MatPrjRec          IN OUT  gloDefPrj.typMatPrjRec,
  pio_MatFehler_L        IN OUT  gloDefPES.typMatFehler_L,
  pi_BewertungTechnisch  IN      MAT.BewertungTechnisch%TYPE,
  pi_ERPMaterialNr       IN      MAT.ERPMaterialNr%TYPE,
  pio_EK                 IN OUT  gloDefPrj.typEreigniskontextPrj
  );

-- ===========================================================================
--
-- PROCEDURE:    preDowngrade
--
-- DESCRIPTION:  Checks and actions before downgrade of material
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pi_BewertungTechnisch   new quality specification
--               pi_ERPMaterialNr        new material master
--               pio_EK                  event context, eg with reason for downgrade
--               pi_Raise                if to raise an error message
--               po_CanDowngrade         the return value of the procedure
--
-- ===========================================================================
PROCEDURE preDowngrade (
  pio_MatPrjRec          IN OUT  gloDefPrj.typMatPrjRec,
  pi_BewertungTechnisch  IN      MAT.BewertungTechnisch%TYPE,
  pi_ERPMaterialNr       IN      MAT.ERPMaterialNr%TYPE,
  pio_EK                 IN OUT  gloDefPrj.typEreigniskontextPrj,
  pi_Raise               IN      BOOLEAN DEFAULT TRUE,
  po_CanDowngrade           OUT  BOOLEAN
  );

-- ===========================================================================
--
-- PROCEDURE:    preDerogation
--
-- DESCRIPTION:  Checks and actions before derogation of material
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pio_Matfehler_L         material defects to be settled
--               pi_BewertungTechnisch   new quality specification
--               pi_ERPMaterialNr        new material master
--               pio_EK                  event context, eg with reason for downgrade
--
-- ===========================================================================
PROCEDURE preDerogation (
  pio_MatPrjRec          IN OUT  gloDefPrj.typMatPrjRec,
  pio_MatFehler_L        IN OUT  gloDefPES.typMatFehler_L,
  pi_BewertungTechnisch  IN      MAT.BewertungTechnisch%TYPE,
  pi_ERPMaterialNr       IN      MAT.ERPMaterialNr%TYPE,
  pio_EK                 IN OUT  gloDefPrj.typEreigniskontextPrj
  );

-- ===========================================================================
--
-- PROCEDURE:    preDerogation
--
-- DESCRIPTION:  Checks and actions before derogation of material
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pi_BewertungTechnisch   new quality specification
--               pi_ERPMaterialNr        new material master
--               pio_EK                  event context, eg with reason for downgrade
--               pi_Raise                if to raise an error message
--               po_CanDowngrade         the return value of the procedure
--
-- ===========================================================================
PROCEDURE preDerogation (
  pio_MatPrjRec          IN OUT  gloDefPrj.typMatPrjRec,
  pi_BewertungTechnisch  IN      MAT.BewertungTechnisch%TYPE,
  pi_ERPMaterialNr       IN      MAT.ERPMaterialNr%TYPE,
  pio_EK                 IN OUT  gloDefPrj.typEreigniskontextPrj,
  pi_Raise               IN      BOOLEAN DEFAULT TRUE,
  po_CanDerogation       OUT     BOOLEAN
  );

-- ===========================================================================
--
-- PROCEDURE:    postDowngrade
--
-- DESCRIPTION:  Checks and actions after downgrade of material
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pio_Matfehler_L         material defects to be settled
--               pi_BewertungTechnisch   new quality specification
--               pi_ERPMaterialNr        new material master
--               pio_EK                  event context, eg with reason for downgrade
--
-- ===========================================================================
PROCEDURE postDowngrade (
  pio_MatPrjRec          IN OUT  gloDefPrj.typMatPrjRec,
  pio_MatFehler_L        IN OUT  gloDefPES.typMatFehler_L,
  pi_BewertungTechnisch  IN      MAT.BewertungTechnisch%TYPE,
  pi_ERPMaterialNr       IN      MAT.ERPMaterialNr%TYPE,
  pio_EK                 IN OUT  gloDefPrj.typEreigniskontextPrj
  );

-- ===========================================================================
--
-- PROCEDURE:    postDerogation
--
-- DESCRIPTION:  Checks and actions after derogation of material
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pio_Matfehler_L         material defects to be settled
--               pi_BewertungTechnisch   new quality specification
--               pi_ERPMaterialNr        new material master
--               pio_EK                  event context, eg with reason for downgrade
--
-- ===========================================================================
PROCEDURE postDerogation (
  pio_MatPrjRec          IN OUT  gloDefPrj.typMatPrjRec,
  pio_MatFehler_L        IN OUT  gloDefPES.typMatFehler_L,
  pi_BewertungTechnisch  IN      MAT.BewertungTechnisch%TYPE,
  pi_ERPMaterialNr       IN      MAT.ERPMaterialNr%TYPE,
  pio_EK                 IN OUT  gloDefPrj.typEreigniskontextPrj
  );

-- ===========================================================================
--
-- PROCEDURE:    getPrjSettings4DownGrade
--
-- DESCRIPTION:  determine how to handle downgrade with regard to:
--               - removal of pending holds
--               - deallocation of material
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pio_Matfehler_L         material defects to be settled
--               pi_BewertungTechnisch   new quality specification
--               pi_ERPMaterialNr        new material master
--               pio_EK                  event context, eg with reason for downgrade
--               po_RemovePendingHolds   BOOLEAN
--               po_Deallocate           BOOLEAN
--
-- ===========================================================================
PROCEDURE getPrjSettings4DownGrade (
  pio_MatPrjRec          IN OUT  gloDefPrj.typMatPrjRec,
  pio_MatFehler_L        IN OUT  gloDefPES.typMatFehler_L,
  pi_BewertungTechnisch  IN      MAT.BewertungTechnisch%TYPE,
  pi_ERPMaterialNr       IN      MAT.ERPMaterialNr%TYPE,
  pio_EK                 IN OUT  gloDefPrj.typEreigniskontextPrj,
  po_RemovePendingHolds     OUT  BOOLEAN,
  po_Deallocate             OUT  BOOLEAN
  );

-- ===========================================================================
--
-- PROCEDURE:    getPrjSettings4Derogation
--
-- DESCRIPTION:  determine how to handle derogation with regard to:
--               - deallocation of material
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pio_Matfehler_L         material defects to be settled
--               pi_BewertungTechnisch   new quality specification
--               pi_ERPMaterialNr        new material master
--               pio_EK                  event context, eg with reason for downgrade
--               po_RemovePendingHolds   BOOLEAN
--               po_Deallocate           BOOLEAN
--
-- ===========================================================================
PROCEDURE getPrjSettings4Derogation (
  pio_MatPrjRec          IN OUT  gloDefPrj.typMatPrjRec,
  pio_MatFehler_L        IN OUT  gloDefPES.typMatFehler_L,
  pi_BewertungTechnisch  IN      MAT.BewertungTechnisch%TYPE,
  pi_ERPMaterialNr       IN      MAT.ERPMaterialNr%TYPE,
  pio_EK                 IN OUT  gloDefPrj.typEreigniskontextPrj,
  po_RemovePendingHolds     OUT  BOOLEAN,
  po_Deallocate             OUT  BOOLEAN
  );

-- ===========================================================================
--
-- PROCEDURE:    preDeallocate
--
-- DESCRIPTION:  Checks and actions before deallocate of material
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pio_Matfehler_L         material defects to be settled
--               pio_EK                  event context
--
-- ===========================================================================
PROCEDURE preDeallocate (
  pio_MatPrjRec      IN OUT  gloDefPrj.typMatPrjRec,
  pio_MatFehler_L    IN OUT  gloDefPES.typMatFehler_L,
  pio_EK             IN OUT  gloDefPrj.typEreigniskontextPrj
  );

-- ===========================================================================
--
-- PROCEDURE:    postDeallocate
--
-- DESCRIPTION:  Checks and actions after deallocate of material
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pio_Matfehler_L         material defects to be settled
--               pio_EK                  event context
--
-- ===========================================================================
PROCEDURE postDeallocate (
  pio_MatPrjRec      IN OUT  gloDefPrj.typMatPrjRec,
  pio_MatFehler_L    IN OUT  gloDefPES.typMatFehler_L,
  pio_EK             IN OUT  gloDefPrj.typEreigniskontextPrj
  );

-- ===========================================================================
--
-- PROCEDURE:    getPrjSettings4Deallocate
--
-- DESCRIPTION:  determine how to handle Deallocate with regard to:
--               - removal of pending holds
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pio_Matfehler_L         material defects to be settled
--               pio_EK                  event context, eg with reason for downgrade
--               po_RemovePendingHolds   BOOLEAN
--
-- ===========================================================================
PROCEDURE getPrjSettings4Deallocate (
  pio_MatPrjRec          IN OUT  gloDefPrj.typMatPrjRec,
  pio_MatFehler_L        IN OUT  gloDefPES.typMatFehler_L,
  pio_EK                 IN OUT  gloDefPrj.typEreigniskontextPrj,
  po_RemovePendingHolds     OUT  BOOLEAN
  );

-- ===========================================================================
--
-- PROCEDURE:    preScrap
--
-- DESCRIPTION:  Checks and actions before scrapping material
--
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pi_ERPMaterialNr        new material master (scrap master, optional)
--               pio_EK                  event context
--
-- ===========================================================================
PROCEDURE preScrap (
  pio_MatPrjRec      IN OUT  gloDefPrj.typMatPrjRec,
  pio_ERPMaterialNr  IN OUT  MAT.ERPMaterialNr%TYPE,
  pio_EK             IN OUT  gloDefPrj.typEreigniskontextPrj
  );

-- ===========================================================================
--
-- PROCEDURE:    preScrap
--
-- DESCRIPTION:  Checks and actions before scrapping material
--
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pi_ERPMaterialNr        new material master (scrap master, optional)
--               pio_EK                  event context
--               pi_Raise                if to raise an error message
--               po_CanScrap             the return value of the procedure
--
-- ===========================================================================
PROCEDURE preScrap (
  pio_MatPrjRec      IN OUT  gloDefPrj.typMatPrjRec,
  pio_ERPMaterialNr  IN OUT  MAT.ERPMaterialNr%TYPE,
  pio_EK             IN OUT  gloDefPrj.typEreigniskontextPrj,
  pi_Raise           IN      BOOLEAN DEFAULT TRUE,
  po_CanScrap           OUT  BOOLEAN
  );

-- ===========================================================================
--
-- PROCEDURE:    postScrap
--
-- DESCRIPTION:  Checks and actions after scrapping material
--
--
-- PARAMETER:    pio_MatPrjRec           Material record
--               pi_ERPMaterialNr        new material master (scrap master, optional)
--               pio_EK                  event context
--
-- ===========================================================================
PROCEDURE postScrap (
  pio_MatPrjRec      IN OUT  gloDefPrj.typMatPrjRec,
  pio_ERPMaterialNr  IN OUT  MAT.ERPMaterialNr%TYPE,
  pio_EK             IN OUT  gloDefPrj.typEreigniskontextPrj
  );

END kmpMatQMPESPrj;


/

