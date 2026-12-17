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
// package org.allbinary.logic.system.security.crypt.jcehelper
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CryptInterface"
import "ByteUtil"
import "NullUtil"
import "TsUtil"
import "CommonStrings"
import "PreLogUtil"

public class BasicCrypt : JObject
{
public:
   ByteUtil byteUtil;
   char * key;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CryptInterface") || JObject::jimplements(jname);
   }

   void jfields_BasicCrypt()
   {
    this.byteUtil = ByteUtil_getInstance();
   }
   BasicCrypt jinit_BasicCrypt_1(JString keyAsString)
   {
      NullUtil jtemp1;
      TsUtil jtemp2;
      jinit_JObject_0();
      jfields_BasicCrypt();
      {
        char * key;
        jtemp1 = NullUtil_getInstance();
        key = jtemp1.NULL_BYTE_ARRAY;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp2 = TsUtil_getInstance();
            key = (void *)(jtemp2.getByteArray(keyAsString));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            PreLogUtil_putOE(commonStrings.EXCEPTION, this, JR_lit("AbCrypt(alg,key)"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        this.key = key;
      }
      return this;
   }
   virtual char * encrypt(char * array)
   {
      NullUtil jtemp3;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            { char * jreturnValue = this.mutilate((void *)(array)); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            PreLogUtil_putOE(JR_lit("Encrypt Failed"), this, JR_lit("encrypt"), e);
            jtemp3 = NullUtil_getInstance();
            return jtemp3.NULL_BYTE_ARRAY;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual char * decrypt(char * array)
   {
      NullUtil jtemp4;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            { char * jreturnValue = this.mutilate((void *)(array)); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            PreLogUtil_putOE(JR_lit("decrypt Failed"), this, JR_lit("decrypt"), e);
            jtemp4 = NullUtil_getInstance();
            return jtemp4.NULL_BYTE_ARRAY;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual char * mutilate(char * array)
   {
        char value;
        value = 0;
        { int index; for (index = 0; index < JR_len(this.key); index++) {
            value = this.key[JR_index((void *)(this.key), index)];
            array = (void *)(this.byteUtil.xor((void *)(array), value));
        } }
        return array;
   }
};


void BasicCrypt_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


