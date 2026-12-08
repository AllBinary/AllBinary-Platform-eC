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
import "TsUtil"
import "DESedeKeySpec"
import "DESKeySpec"
import "CommonStrings"
import "PreLogUtil"
import "KeySpec"

public class KeySpecFactory : JObject
{
public:
   JString DES;
   JString DESEDE;
   JString BLOWFISH;

   void jfields_KeySpecFactory()
   {
    this.DES = JR_lit("DES");
    this.DESEDE = JR_lit("DESede");
    this.BLOWFISH = JR_lit("Blowfish");
   }
   KeySpecFactory jinit_KeySpecFactory_0()
   {
      jinit_JObject_0();
      jfields_KeySpecFactory();
      {
      }
      return this;
   }
   virtual KeySpec getInstance2(JString algorithm, char * keyData)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TsUtil tsUtil;
            tsUtil = TsUtil_getInstance();
            if (tsUtil.compareTo(algorithm, this.DES) == 0) {
                { KeySpec jreturnValue = (DESKeySpec { }).jinit_DESKeySpec_1((void *)(keyData)); JR_pop(&jtry1); return jreturnValue; }
            } else if (tsUtil.compareTo(algorithm, this.DESEDE) == 0) {
                { KeySpec jreturnValue = (DESedeKeySpec { }).jinit_DESedeKeySpec_1((void *)(keyData)); JR_pop(&jtry1); return jreturnValue; }
            } else {
                JR_throw((RuntimeException { }).jinit_RuntimeException_0());
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            PreLogUtil_putOE(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            JR_throw((RuntimeException { }).jinit_RuntimeException_0());
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

KeySpecFactory KeySpecFactory_instance;

void KeySpecFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   KeySpecFactory_instance = (KeySpecFactory { }).jinit_KeySpecFactory_0();
}

KeySpecFactory KeySpecFactory_getInstance()
{
        return (KeySpecFactory_jclinit(), KeySpecFactory_instance);
}


