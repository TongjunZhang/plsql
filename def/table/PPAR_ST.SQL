CREATE TABLE PPAR_ST
(
  ID NUMBER NOT NULL,
  PARAMETER VARCHAR2 (50) NOT NULL,
  CATEGORY VARCHAR2 (50) NOT NULL,
  CATEGORYTYPE VARCHAR2 (50) NOT NULL,
  SUBCATEGORY VARCHAR2 (50) NOT NULL,
  INTERVALTYPE VARCHAR2 (5),
  RANGETYPE VARCHAR2 (5),
  TRANSACTIONID VARCHAR2 (20),
  ME_IDINPUT VARCHAR2 (20),
  ME_IDOUTPUT VARCHAR2 (20),
  FAU_ST_ID VARCHAR2 (30),
  FAU_ST_VERSION NUMBER(4,0),
  AG_ID NUMBER,
  ANLAGE VARCHAR2 (10),
  PROCESSID VARCHAR2 (100),
  PROCESSPHASE VARCHAR2 (100),
  MGNODEID NUMBER,
  UOM VARCHAR2 (20),
  UOS VARCHAR2 (20),
  SCOPE VARCHAR2 (20),
  TACSTATUS VARCHAR2 (10),
  VERSION NUMBER DEFAULT -1,
  VALUETYPE VARCHAR2 (5),
  SVALUEACT VARCHAR2 (255),
  DVALUEACT DATE,
  VALUEACT NUMBER,
  SOURCEACT VARCHAR2 (50),
  SVALUETAR VARCHAR2 (255),
  DVALUETAR DATE,
  VALUETAR NUMBER,
  SOURCETAR VARCHAR2 (50),
  SVALUEMIN VARCHAR2 (255),
  DVALUEMIN DATE,
  VALUEMIN NUMBER,
  SOURCEMIN VARCHAR2 (50),
  SVALUEMAX VARCHAR2 (255),
  DVALUEMAX DATE,
  VALUEMAX NUMBER,
  SOURCEMAX VARCHAR2 (50),
  SVALUERANGE VARCHAR2 (255),
  ERSTELLER VARCHAR2 (32),
  ERSTELLDATUM DATE,
  AENDERER VARCHAR2 (32),
  AENDDATUM DATE,
  ARCHIVDATUM DATE,
  UPDATEZAEHLER NUMBER (8,0)
)
PCTFREE 10
INITRANS 1
MAXTRANS 255
TABLESPACE USERS
STORAGE
(
  INITIAL 64 K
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

COMMENT ON TABLE PPAR_ST IS
'PDD: Contains parameter with their values'
/

COMMENT ON COLUMN PPAR_ST.AENDDATUM IS
'date of last change, generally administrated by trigger'
/

COMMENT ON COLUMN PPAR_ST.AENDERER IS
'username reponsible for change, generally administrated by trigger'
/

COMMENT ON COLUMN PPAR_ST.AG_ID IS
'Reference to the PO - step'
/

COMMENT ON COLUMN PPAR_ST.ANLAGE IS
'Reference to the line'
/

COMMENT ON COLUMN PPAR_ST.ARCHIVDATUM IS
'given time for archival storage'
/

COMMENT ON COLUMN PPAR_ST.CATEGORY IS
'Category'
/

COMMENT ON COLUMN PPAR_ST.CATEGORYTYPE IS
'Type of the category. E.g. PO_STEP_TYPE refer to the PO step. MAT refer to the material, PO refer to he PO'
/

COMMENT ON COLUMN PPAR_ST.DVALUEACT IS
'Act. value if string'
/

COMMENT ON COLUMN PPAR_ST.DVALUEMAX IS
'Max. value if date'
/

COMMENT ON COLUMN PPAR_ST.DVALUEMIN IS
'Min value if date'
/

COMMENT ON COLUMN PPAR_ST.DVALUETAR IS
'Target value if date'
/

COMMENT ON COLUMN PPAR_ST.ERSTELLDATUM IS
'creation date of the data record, generally administrated by trigger'
/

COMMENT ON COLUMN PPAR_ST.ERSTELLER IS
'originator of the data record, generally administrated by trigger'
/

COMMENT ON COLUMN PPAR_ST.FAU_ST_ID IS
'Reference to the PO template'
/

COMMENT ON COLUMN PPAR_ST.FAU_ST_VERSION IS
'Reference to the PO template version'
/

COMMENT ON COLUMN PPAR_ST.ID IS
'Id of the parameter'
/

COMMENT ON COLUMN PPAR_ST.INTERVALTYPE IS
'Describes whether MIN and MAX values should be interpreted as absolute values, to the AIM relative tolerance values, percent values to be compared with the AIM'
/

COMMENT ON COLUMN PPAR_ST.ME_IDINPUT IS
'Reference to the charged material'
/

COMMENT ON COLUMN PPAR_ST.ME_IDOUTPUT IS
'Reference to the produced material'
/

COMMENT ON COLUMN PPAR_ST.MGNODEID IS
'Id of the MG - node'
/

COMMENT ON COLUMN PPAR_ST.PARAMETER IS
'Parameter name. Id of the parameter.'
/

COMMENT ON COLUMN PPAR_ST.PROCESSID IS
'Id. of the process step. E.d. rolling.'
/

COMMENT ON COLUMN PPAR_ST.PROCESSPHASE IS
'Phase of the process. E.d. in case of rolling: 1th roll pass, 2th roll pass, etc.'
/

COMMENT ON COLUMN PPAR_ST.RANGETYPE IS
'Range type determines how the MIN and MAX values are to be interpreted for a target/actual comparison:() 	MIN < ACT < MAX, (] MIN < ACT <= MAX, [] MIN <= ACT <= MAX, [) MIN <= ACT < MAX'
/

COMMENT ON COLUMN PPAR_ST.SCOPE IS
'Scope describes whether parameter is a material or PO specific copy'
/

COMMENT ON COLUMN PPAR_ST.SOURCEACT IS
'Indicate where the value comes from: def=default value from configuration, ERP=from L4, RULE=calculated by rules, MAN=manually entered or modified. This  can change. E.g. value was copied from ERP, then it was overriden by L2, then it was changed manually.'
/

COMMENT ON COLUMN PPAR_ST.SOURCEMAX IS
'Indicate where the value comes from: def=default value from configuration, ERP=from L4, RULE=calculated by rules, MAN=manually entered or modified. This  can change. E.g. value was copied from ERP, then it was overriden by L2, then it was changed manually.'
/

COMMENT ON COLUMN PPAR_ST.SOURCEMIN IS
'Indicate where the value comes from: def=default value from configuration, ERP=from L4, RULE=calculated by rules, MAN=manually entered or modified. This  can change. E.g. value was copied from ERP, then it was overriden by L2, then it was changed manually.'
/

COMMENT ON COLUMN PPAR_ST.SOURCETAR IS
'Indicate where the value comes from: def=default value from configuration, ERP=from L4, RULE=calculated by rules, MAN=manually entered or modified. This  can change. E.g. value was copied from ERP, then it was overriden by L2, then it was changed manually.'
/

COMMENT ON COLUMN PPAR_ST.SUBCATEGORY IS
'Subcategory of the category'
/

COMMENT ON COLUMN PPAR_ST.SVALUEACT IS
'Act. value if string'
/

COMMENT ON COLUMN PPAR_ST.SVALUEMAX IS
'Target value if string'
/

COMMENT ON COLUMN PPAR_ST.SVALUEMIN IS
'Target value if string'
/

COMMENT ON COLUMN PPAR_ST.SVALUERANGE IS
'Describes possible values if parameter is from type string. Regular expressions can be used.'
/

COMMENT ON COLUMN PPAR_ST.SVALUETAR IS
'Target value if string'
/

COMMENT ON COLUMN PPAR_ST.TACSTATUS IS
'Outline result of TAC if any: P=TAC passed, F=TAC failed, N=no TAC. Remark: Usage is not clear for now.'
/

COMMENT ON COLUMN PPAR_ST.TRANSACTIONID IS
'Id of transaction where the actual value of the parameter was created or updated. e.g SUBSYSTEM + SUBSYSTEMID'
/

COMMENT ON COLUMN PPAR_ST.UOM IS
'Unit of measurement'
/

COMMENT ON COLUMN PPAR_ST.UOS IS
'Unit of storage'
/

COMMENT ON COLUMN PPAR_ST.UPDATEZAEHLER IS
'update-counter for optimistic locking'
/

COMMENT ON COLUMN PPAR_ST.VALUEACT IS
'Act. value if number'
/

COMMENT ON COLUMN PPAR_ST.VALUEMAX IS
'Max. value if number'
/

COMMENT ON COLUMN PPAR_ST.VALUEMIN IS
'Min value if number'
/

COMMENT ON COLUMN PPAR_ST.VALUETAR IS
'Target value if number'
/

COMMENT ON COLUMN PPAR_ST.VALUETYPE IS
'Type of the parameter value eg. string, number, etc.'
/

COMMENT ON COLUMN PPAR_ST.VERSION IS
'Current version of the parameter'
/

CREATE INDEX PPAR_ST_PPAR_ST2CAT_FIDX
ON PPAR_ST
(
  PARAMETER ,
  CATEGORY ,
  CATEGORYTYPE ,
  SUBCATEGORY
)
PCTFREE 10
INITRANS 2
MAXTRANS 255
TABLESPACE USERS
STORAGE
(
  INITIAL 64 K
  NEXT 1 M
  MINEXTENTS 1
  MAXEXTENTS UNLIMITED
  -- PCTINCREASE 0
  BUFFER_POOL DEFAULT
)
LOGGING
/

ALTER TABLE PPAR_ST ADD
(
  CONSTRAINT XPKPPAR_ST
  PRIMARY KEY
  (
    ID
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  USING INDEX
  PCTFREE 10
  INITRANS 2
  MAXTRANS 255
  TABLESPACE USERS
  STORAGE
  (
    INITIAL 64 K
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

ALTER TABLE PPAR_ST ADD
(
  CONSTRAINT FK_PPAR_STTOPPART2CAT
  FOREIGN KEY
  (
    PARAMETER,
    CATEGORY,
    CATEGORYTYPE,
    SUBCATEGORY
  )
  REFERENCES PPAR2CAT
  (
    PARAMETER,
    CATEGORY,
    CATEGORYTYPE,
    SUBCATEGORY
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

CREATE OR REPLACE TRIGGER PPAR_ST_STAMP
BEFORE  INSERT OR UPDATE ON PPAR_ST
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

CREATE OR REPLACE TRIGGER PPAR_ST_RTR_B
BEFORE INSERT ON PPAR_ST
REFERENCING NEW AS NEW OLD AS OLD
 FOR EACH ROW
BEGIN
  IF :new.ID IS NULL THEN
    SELECT PPAR_seq.NEXTVAL INTO :new.ID FROM DUAL;
  END IF;
END;
/

