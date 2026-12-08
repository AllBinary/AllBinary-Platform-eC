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
// package org.allbinary.logic.system.security
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StreamUtil"
import "ByteArrayOutputStream"
import "AbCrypt"
import "KeySpecFactory"
import "InputStream"

public class AbCryptUtil : JObject
{
public:
   StreamUtil streamUtil;

   void jfields_AbCryptUtil()
   {
    this.streamUtil = StreamUtil_getInstance();
   }
   AbCryptUtil jinit_AbCryptUtil_0()
   {
      jinit_JObject_0();
      jfields_AbCryptUtil();
      {
      }
      return this;
   }
   virtual char * decrypt(InputStream inputStream, JString key)
   {
      KeySpecFactory jtemp1;
        ByteArrayOutputStream outputStream;
        outputStream = null;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbCrypt abCrypt;
            outputStream = ((ByteArrayOutputStream)(this.streamUtil.get_(inputStream, (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0(), (void *)(((char *) JR_newArray(sizeof(char), 16384))))));
            jtemp1 = KeySpecFactory_getInstance();
            abCrypt = (AbCrypt { }).jinit_AbCrypt_1(jtemp1.DESEDE);
            abCrypt.init(key);
            { char * jreturnValue = abCrypt.decrypt(outputStream.toByteArray()); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            jrethrow1 = jcaught1;
            }
            this.streamUtil.close(outputStream);
            this.streamUtil.close(inputStream);
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

AbCryptUtil AbCryptUtil_instance;

void AbCryptUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbCryptUtil_instance = (AbCryptUtil { }).jinit_AbCryptUtil_0();
}

AbCryptUtil AbCryptUtil_getInstance()
{
        return (AbCryptUtil_jclinit(), AbCryptUtil_instance);
}


