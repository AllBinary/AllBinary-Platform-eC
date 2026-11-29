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
// package org.allbinary.data.tables.transform.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "TransformInfoEntity"
import "CommonStrings"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoObjectConfigGeneratorFactoryInterface"
import "TransformInfoObjectConfigAndManipulatorFactoryBase"
import "TransformInfoFactoryInterface"

public class TransformInfoEntityFactory : JObject
{
public:
   TransformInfoEntityFactory jinit_TransformInfoEntityFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void TransformInfoEntityFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

TransformInfoEntity TransformInfoEntityFactory_getInstance3(JObject transformInfoObjectConfigGeneratorFactoryInterface, TransformInfoObjectConfigAndManipulatorFactoryBase transformInfoObjectConfigAndManipulatorFactoryInterface, JObject transformInfoFactoryInterface)
{
      LogConfigTypeFactory jtemp1;
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { TransformInfoEntity jreturnValue = (TransformInfoEntity { }).jinit_TransformInfoEntity_3(transformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface, transformInfoFactoryInterface); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.ENTITYFACTORYERROR)) {
                logUtil.put(commonStrings.EXCEPTION, JR_lit("TransformInfoEntityFactory"), commonStrings.GET_INSTANCE, e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}


