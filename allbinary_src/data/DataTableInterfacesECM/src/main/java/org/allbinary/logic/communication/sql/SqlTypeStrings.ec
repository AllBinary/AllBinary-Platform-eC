// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"
import "CommonSeps"

public class SqlTypeStrings : JObject
{
public:
   JString CHAR_COLUMN;
   JString INT_COLUMN;
   JString MAX_SIZE;
   JString SIXTY_SIZE;
   JString NOT_NULL;
   JString ONE_SIZE;
   JString TWO_SIZE;
   JString THREE_SIZE;
   JString SIX_SIZE;
   JString ELEVEN_SIZE;
   JString TWELVE_SIZE;
   JString ONE_KB_CHAR_COLUMN;
   JString MAX_CHAR_COLUMN;
   JString MAX_CHAR_COLUMN_NOT_NULL;
   JString SIXTY_CHAR_COLUMN_NOT_NULL;
   JString ONE_CHAR_COLUMN_NOT_NULL;
   JString SIX_CHAR_COLUMN_NOT_NULL;
   JString TWELVE_CHAR_COLUMN_NOT_NULL;
   JString TWO_INT_NOT_NULL;
   JString THREE_INT_NOT_NULL;
   JString FOUR_INT_NOT_NULL;
   JString MAX_INT_NOT_NULL;
   JString MAX_INT_UNSIGNED;
   JString MAX_INT_UNSIGNED_NOT_NULL;
   JString MAX_BIG_INT_NOT_NULL;
   JString MAX_BIG_INT_UNSIGNED;
   JString MAX_BIG_INT_UNSIGNED_NOT_NULL;
   JString MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL;
   JString LONG_BLOB;
   JString BLOB;
   JString BLOB_NOT_NULL;

   void jfields_SqlTypeStrings()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      CommonSeps jtemp6;
      CommonSeps jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      CommonSeps jtemp13;
      CommonSeps jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
      CommonSeps jtemp22;
      CommonSeps jtemp23;
      CommonSeps jtemp24;
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringMaker jtemp27;
      StringMaker jtemp28;
      StringMaker jtemp29;
      StringMaker jtemp30;
      CommonSeps jtemp31;
      CommonSeps jtemp32;
      StringMaker jtemp33;
      StringMaker jtemp34;
      StringMaker jtemp35;
      StringMaker jtemp36;
      StringMaker jtemp37;
      StringMaker jtemp38;
      CommonSeps jtemp39;
      CommonSeps jtemp40;
      StringMaker jtemp41;
      StringMaker jtemp42;
      StringMaker jtemp43;
      StringMaker jtemp44;
      StringMaker jtemp45;
      StringMaker jtemp46;
      CommonSeps jtemp47;
      CommonSeps jtemp48;
      StringMaker jtemp49;
      StringMaker jtemp50;
      StringMaker jtemp51;
      StringMaker jtemp52;
      StringMaker jtemp53;
      StringMaker jtemp54;
      CommonSeps jtemp55;
      CommonSeps jtemp56;
    this.CHAR_COLUMN = JR_lit("VARCHAR");
    this.INT_COLUMN = JR_lit("VARCHAR");
    this.MAX_SIZE = JR_lit("(255)");
    this.SIXTY_SIZE = JR_lit("(60)");
    this.NOT_NULL = JR_lit("NOT NULL");
    this.ONE_SIZE = JR_lit("(1)");
    this.TWO_SIZE = JR_lit("(2)");
    this.THREE_SIZE = JR_lit("(3)");
    this.SIX_SIZE = JR_lit("(6)");
    this.ELEVEN_SIZE = JR_lit("(11)");
    this.TWELVE_SIZE = JR_lit("(12)");
    jtemp6 = CommonSeps_getInstance();
    jtemp5 = (StringMaker { }).jinit_StringMaker_0();
    jtemp4 = jtemp5.append(jtemp6.SPACE);
    jtemp7 = CommonSeps_getInstance();
    jtemp3 = jtemp4.append(this.CHAR_COLUMN);
    jtemp2 = jtemp3.append(JR_lit("(1024)"));
    jtemp1 = jtemp2.append(jtemp7.COMMA_SEP);
    this.ONE_KB_CHAR_COLUMN = jtemp1.toString();
    jtemp13 = CommonSeps_getInstance();
    jtemp12 = (StringMaker { }).jinit_StringMaker_0();
    jtemp11 = jtemp12.append(jtemp13.SPACE);
    jtemp14 = CommonSeps_getInstance();
    jtemp10 = jtemp11.append(this.CHAR_COLUMN);
    jtemp9 = jtemp10.append(this.MAX_SIZE);
    jtemp8 = jtemp9.append(jtemp14.COMMA_SEP);
    this.MAX_CHAR_COLUMN = jtemp8.toString();
    jtemp22 = CommonSeps_getInstance();
    jtemp21 = (StringMaker { }).jinit_StringMaker_0();
    jtemp20 = jtemp21.append(jtemp22.SPACE);
    jtemp23 = CommonSeps_getInstance();
    jtemp19 = jtemp20.append(this.CHAR_COLUMN);
    jtemp18 = jtemp19.append(this.MAX_SIZE);
    jtemp24 = CommonSeps_getInstance();
    jtemp17 = jtemp18.append(jtemp23.SPACE);
    jtemp16 = jtemp17.append(this.NOT_NULL);
    jtemp15 = jtemp16.append(jtemp24.COMMA_SEP);
    this.MAX_CHAR_COLUMN_NOT_NULL = jtemp15.toString();
    jtemp31 = CommonSeps_getInstance();
    jtemp30 = (StringMaker { }).jinit_StringMaker_0();
    jtemp29 = jtemp30.append(jtemp31.SPACE);
    jtemp28 = jtemp29.append(this.CHAR_COLUMN);
    jtemp32 = CommonSeps_getInstance();
    jtemp27 = jtemp28.append(this.SIXTY_SIZE);
    jtemp26 = jtemp27.append(this.NOT_NULL);
    jtemp25 = jtemp26.append(jtemp32.COMMA_SEP);
    this.SIXTY_CHAR_COLUMN_NOT_NULL = jtemp25.toString();
    jtemp39 = CommonSeps_getInstance();
    jtemp38 = (StringMaker { }).jinit_StringMaker_0();
    jtemp37 = jtemp38.append(jtemp39.SPACE);
    jtemp36 = jtemp37.append(this.CHAR_COLUMN);
    jtemp40 = CommonSeps_getInstance();
    jtemp35 = jtemp36.append(this.ONE_SIZE);
    jtemp34 = jtemp35.append(this.NOT_NULL);
    jtemp33 = jtemp34.append(jtemp40.COMMA_SEP);
    this.ONE_CHAR_COLUMN_NOT_NULL = jtemp33.toString();
    jtemp47 = CommonSeps_getInstance();
    jtemp46 = (StringMaker { }).jinit_StringMaker_0();
    jtemp45 = jtemp46.append(jtemp47.SPACE);
    jtemp44 = jtemp45.append(this.CHAR_COLUMN);
    jtemp48 = CommonSeps_getInstance();
    jtemp43 = jtemp44.append(this.SIX_SIZE);
    jtemp42 = jtemp43.append(this.NOT_NULL);
    jtemp41 = jtemp42.append(jtemp48.COMMA_SEP);
    this.SIX_CHAR_COLUMN_NOT_NULL = jtemp41.toString();
    jtemp55 = CommonSeps_getInstance();
    jtemp54 = (StringMaker { }).jinit_StringMaker_0();
    jtemp53 = jtemp54.append(jtemp55.SPACE);
    jtemp52 = jtemp53.append(this.CHAR_COLUMN);
    jtemp56 = CommonSeps_getInstance();
    jtemp51 = jtemp52.append(this.TWELVE_SIZE);
    jtemp50 = jtemp51.append(this.NOT_NULL);
    jtemp49 = jtemp50.append(jtemp56.COMMA_SEP);
    this.TWELVE_CHAR_COLUMN_NOT_NULL = jtemp49.toString();
    this.TWO_INT_NOT_NULL = JR_lit(" INT(2) NOT NULL, ");
    this.THREE_INT_NOT_NULL = JR_lit(" INT(3) NOT NULL, ");
    this.FOUR_INT_NOT_NULL = JR_lit(" INT(4) NOT NULL, ");
    this.MAX_INT_NOT_NULL = JR_lit(" INT(11) NOT NULL, ");
    this.MAX_INT_UNSIGNED = JR_lit(" INT(11) UNSIGNED, ");
    this.MAX_INT_UNSIGNED_NOT_NULL = JR_lit(" INT(11) UNSIGNED NOT NULL, ");
    this.MAX_BIG_INT_NOT_NULL = JR_lit(" BIGINT(19) NOT NULL, ");
    this.MAX_BIG_INT_UNSIGNED = JR_lit(" BIGINT(19) UNSIGNED, ");
    this.MAX_BIG_INT_UNSIGNED_NOT_NULL = JR_lit(" BIGINT(19) UNSIGNED NOT NULL, ");
    this.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = JR_lit(" BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,");
    this.LONG_BLOB = JR_lit(" LONGBLOB, ");
    this.BLOB = JR_lit(" BLOB, ");
    this.BLOB_NOT_NULL = JR_lit(" BLOB NOT NULL, ");
   }

   SqlTypeStrings jinit_SqlTypeStrings_0()
   {
      jinit_JObject_0();
      jfields_SqlTypeStrings();
      return this;
   }
};

SqlTypeStrings SqlTypeStrings_instance;

void SqlTypeStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SqlTypeStrings_instance = (SqlTypeStrings { }).jinit_SqlTypeStrings_0();
}

SqlTypeStrings SqlTypeStrings_getInstance()
{
        return (SqlTypeStrings_jclinit(), SqlTypeStrings_instance);
}


