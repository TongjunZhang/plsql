CREATE OR REPLACE PACKAGE tc_Stream IS
-- ===========================================================================
-- PACKAGE: tc_stream
--
--  Project:  PSI BT Framework++
--
--  (C) Copyright PSI BT AG Duesseldorf (Germany) 2000
--                    All Rights Reserved
--
-- last update: $Date: 2006-12-05 18:58:16 +0100 (Di, 05 Dez 2006) $	$Author: mbroekelmann $
--
-- This package implements a stream type.  It allows to work with strings
-- longer then 32KB (max. size of varchar2).
--
-- ===========================================================================

--
-- Konstanten
--
  OptPieceSize CONSTANT BINARY_INTEGER := 32000;
-- Test
--  OptPieceSize CONSTANT BINARY_INTEGER := 5;
--
-- Types
--
  vIrrelevant      VARCHAR2(32767);
  SUBTYPE Piece_t  IS vIrrelevant%TYPE;
  Piece_t_len      CONSTANT BINARY_INTEGER DEFAULT 32767;
  TYPE    Stream_t IS TABLE OF Piece_t INDEX BY BINARY_INTEGER;
--
-- Functions
--
  PROCEDURE AddToStream(stream# IN OUT NOCOPY Stream_t
                       ,data#   IN     VARCHAR2
                       );
  --
  PROCEDURE InsertInStream(stream#   IN OUT NOCOPY Stream_t
                          ,data#     IN     VARCHAR2
                          ,startpos# IN     BINARY_INTEGER DEFAULT NULL
                          );
  --
  PROCEDURE ClearStream(stream# IN OUT NOCOPY Stream_t);
  --
  FUNCTION  StreamSize(stream# IN Stream_t
                      ) RETURN BINARY_INTEGER;
  --
  FUNCTION  InStream(stream#     IN Stream_t
                    ,data#       IN VARCHAR2
                    ,startpos#   IN BINARY_INTEGER DEFAULT 1
                    ,nth#        IN BINARY_INTEGER DEFAULT 1
                    ) RETURN BINARY_INTEGER;
  --
  FUNCTION  SubString(stream#   IN Stream_t
                     ,startpos# IN BINARY_INTEGER
                     ,len#      IN BINARY_INTEGER DEFAULT NULL
                     ) RETURN VARCHAR2;
  --
  PROCEDURE ReplaceInStream(stream# IN OUT NOCOPY Stream_t
                           ,data#   IN     VARCHAR2
                           ,with#   IN     VARCHAR2 DEFAULT NULL
                           );
--
  PROCEDURE RemoveFromStream(stream#   IN OUT NOCOPY Stream_t
                            ,startpos# IN     BINARY_INTEGER
                            ,len#      IN     BINARY_INTEGER DEFAULT NULL
                            );
--
  PROCEDURE Concat(stream1#   IN OUT NOCOPY Stream_t
                  ,stream2#   IN     Stream_t
                  );
--
  PROCEDURE readFromCLOB(loc#      IN     CLOB,
                         stream#   IN OUT Stream_t);

--
  PROCEDURE write2CLOB(loc#    IN OUT CLOB,
                       stream# IN     Stream_t);
END;
/
