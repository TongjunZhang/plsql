CREATE TABLE DDSAP_ATTRCLASS
(
  SAPNAME VARCHAR2 (30) NOT NULL,
  CLASSNAME VARCHAR2 (30) NOT NULL,
  CLASSTYPE VARCHAR2 (3) NOT NULL,
  FLAGISACTIVE VARCHAR2 (1) DEFAULT 'Y' NOT NULL,
  ERSTELLER VARCHAR2 (32),
  ERSTELLDATUM DATE,
  AENDERER VARCHAR2 (32),
  AENDDATUM DATE,
  ARCHIVDATUM DATE,
  UPDATEZAEHLER NUMBER (8,0),
  DDSYSTEM VARCHAR2 (200)
)
PCTFREE 10
INITRANS 1
MAXTRANS 255
TABLESPACE USERS
STORAGE
(
  INITIAL 256 K
  NEXT 1 M
  MINEXTENTS 1
  MAXEXTENTS UNLIMITED
  -- PCTINCREASE 0
  BUFFER_POOL DEFAULT
)
NOCACHE
NOPARALLEL
LOGGING
/

COMMENT ON TABLE DDSAP_ATTRCLASS IS
'PRJ: attributes according to SAP class'
/

COMMENT ON COLUMN DDSAP_ATTRCLASS.AENDDATUM IS
'PRJ: date of last change, generally administrated by trigger'
/

COMMENT ON COLUMN DDSAP_ATTRCLASS.AENDERER IS
'PRJ: username reponsible for change, generally administrated by trigger'
/

COMMENT ON COLUMN DDSAP_ATTRCLASS.ARCHIVDATUM IS
'PRJ: given time for archival storage'
/

COMMENT ON COLUMN DDSAP_ATTRCLASS.CLASSNAME IS
'PRJ: name of the SAP class'
/

COMMENT ON COLUMN DDSAP_ATTRCLASS.CLASSTYPE IS
'PRJ: SAP class type'
/

COMMENT ON COLUMN DDSAP_ATTRCLASS.DDSYSTEM IS
'PRJ: System or application section using this entry of data dictionary:  e.g. GUI, SAP, REP (reports), etc.'
/

COMMENT ON COLUMN DDSAP_ATTRCLASS.ERSTELLDATUM IS
'PRJ: creation date of the data record, generally administrated by trigger'
/

COMMENT ON COLUMN DDSAP_ATTRCLASS.ERSTELLER IS
'PRJ: originator of the data record, generally administrated by trigger'
/

COMMENT ON COLUMN DDSAP_ATTRCLASS.FLAGISACTIVE IS
'PRJ: flag indicates an attribute is used in the  project value: Y=yes or not in use value:  N=no'
/

COMMENT ON COLUMN DDSAP_ATTRCLASS.SAPNAME IS
'PRJ: short name to identify the attribute in SAP, used for mapping of items from PSImetals'
/

COMMENT ON COLUMN DDSAP_ATTRCLASS.UPDATEZAEHLER IS
'PRJ: update-counter for optimistic locking'
/

ALTER TABLE DDSAP_ATTRCLASS ADD
(
  CONSTRAINT DDSAP_ATTRCLASS_PK
  PRIMARY KEY
  (
    SAPNAME,
    CLASSNAME,
    CLASSTYPE
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  USING INDEX
  PCTFREE 10
  INITRANS 2
  MAXTRANS 255
  TABLESPACE USERS
  STORAGE
  (
    INITIAL 192 K
    NEXT 1 M
    MINEXTENTS 1
    MAXEXTENTS UNLIMITED
    -- PCTINCREASE 0
    BUFFER_POOL DEFAULT
  )
  LOGGING
  ENABLE
)
/

CREATE OR REPLACE TRIGGER DDSAP_ATTRCLASS_STAMP
BEFORE  INSERT OR UPDATE ON DDSAP_ATTRCLASS
FOR EACH ROW
BEGIN
  -- Archiver updating only the archiving-timesptamp, nothing else!
  IF gloEnv.ProcName = 'ARCHIVER' THEN RETURN; END IF;
  IF INSERTING THEN
    :new.ERSTELLDATUM := SYSDATE;
    :new.ERSTELLER := gloEnv.getUserId;
    :new.AENDDATUM := :new.ERSTELLDATUM;
    :new.AENDERER := gloEnv.getUserId;
    :new.UPDATEZAEHLER := 0;
  ELSE
    :new.ERSTELLDATUM := :old.ERSTELLDATUM;
    :new.AENDDATUM := SYSDATE;
    :new.ERSTELLER := :old.ERSTELLER;
    :new.AENDERER := gloEnv.getUserId;
    :new.ARCHIVDATUM := :old.ARCHIVDATUM;
    IF :old.UPDATEZAEHLER < 99999999 THEN
      :new.UPDATEZAEHLER := NVL(:old.UPDATEZAEHLER,0) + 1;
    ELSE
      :new.UPDATEZAEHLER := 1;
    END IF;
  END IF;
END;
/

BEGIN
  kmpDDGen.fillDDObj(
    pi_MaskStr         =>  'DDSAP_ATTRCLASS',
    pi_DDSystem        =>  'SAPDD',
    pi_FillGUI_ATTR    =>  FALSE,
    pi_FillVewRefs     =>  FALSE,
    pi_OverwriteText   =>  FALSE
  );
END;
/


