/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.crypt
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"
import "CommonSeps"
import "CommonStrings"
import "PreLogUtil"
import "StringUtil"
import "Tokenizer"
import "BasicArrayListD"
import "BasicArrayList"
import "NullUtil"

public class DatabaseEncoder : JObject
{
public:
   DatabaseEncoder jinit_DatabaseEncoder_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void DatabaseEncoder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString DatabaseEncoder_encode(char * value)
{
      Byte jtemp1;
      CommonSeps jtemp2;
      StringUtil jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            char * array;
            StringMaker stringBuffer;
            array = value;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            { int index; for (index = 0; index < JR_len(array); index++) {
                jtemp1 = (Byte { }).jinit_Byte_1(array[JR_index((void *)(array), index)]);
                stringBuffer.append(jtemp1.toString());
                if (index < JR_len(array) - 1) {
                    jtemp2 = CommonSeps_getInstance();
                    stringBuffer.append(jtemp2.SPACE);
                }
            } }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            PreLogUtil_putOE(commonStrings.EXCEPTION, JR_lit("DatabaseEncoder"), JR_lit("decode"), e);
            jtemp3 = StringUtil_getInstance();
            return jtemp3.EMPTY_STRING;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}

char * DatabaseEncoder_decode(JString value)
{
      CommonSeps jtemp4;
      NullUtil jtemp5;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Tokenizer tokenizer;
            BasicArrayList vector;
            int size;
            char * decode;
            JString byteOfData;
            jtemp4 = CommonSeps_getInstance();
            tokenizer = (Tokenizer { }).jinit_Tokenizer_1(jtemp4.SPACE);
            vector = tokenizer.getTokensFromString(value, (BasicArrayListD { }).jinit_BasicArrayListD_0());
            size = vector.size();
            decode = ((char *) JR_newArray(sizeof(char), size));
            byteOfData = null;
            { int index; for (index = 0; index < size; index++) {
                byteOfData = ((JString)(vector.objectArray[JR_index((void *)(vector.objectArray), index)]));
                decode[JR_index((void *)(decode), index)] = Byte_parseByte(byteOfData);
            } }
            { char * jreturnValue = decode; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            PreLogUtil_putSE(commonStrings.EXCEPTION, JR_lit("DatabaseEncoder"), JR_lit("decode"), e);
            jtemp5 = NullUtil_getInstance();
            return jtemp5.NULL_BYTE_ARRAY;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
}


