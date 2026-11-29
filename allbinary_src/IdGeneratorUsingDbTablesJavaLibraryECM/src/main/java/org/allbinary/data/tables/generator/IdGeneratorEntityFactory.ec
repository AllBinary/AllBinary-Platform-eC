/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.data.tables.generator
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "IdGeneratorEntity"
import "IdGeneratorEntityInterface"
import "LogUtil"
import "CommonStrings"

public class IdGeneratorEntityFactory : JObject
{
public:
   IdGeneratorEntityFactory jinit_IdGeneratorEntityFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void IdGeneratorEntityFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject IdGeneratorEntityFactory_getInstance()
{
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { JObject jreturnValue = ((JObject)((IdGeneratorEntity { }).jinit_IdGeneratorEntity_0())); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            LogUtil logUtil;
            CommonStrings commonStrings;
            logUtil = LogUtil_getInstance();
            commonStrings = CommonStrings_getInstance();
            logUtil.put(commonStrings.EXCEPTION, JR_lit("ServerLicenseRequestEntityFactory"), commonStrings.GET_INSTANCE, e);
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}


