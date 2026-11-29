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
// package org.allbinary.data.tables.log
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "LogTableEntity"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"

public class LogTableEntityFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_LogTableEntityFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   LogTableEntityFactory jinit_LogTableEntityFactory_0()
   {
      jinit_JObject_0();
      jfields_LogTableEntityFactory();
      {
      }
      return this;
   }
   virtual LogTableEntity getLogTableEntityInstance()
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { LogTableEntity jreturnValue = (LogTableEntity { }).jinit_LogTableEntity_0(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.ENTITYFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

LogTableEntityFactory LogTableEntityFactory_instance;

void LogTableEntityFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LogTableEntityFactory_instance = (LogTableEntityFactory { }).jinit_LogTableEntityFactory_0();
}

LogTableEntityFactory LogTableEntityFactory_getInstance()
{
        return (LogTableEntityFactory_jclinit(), LogTableEntityFactory_instance);
}


