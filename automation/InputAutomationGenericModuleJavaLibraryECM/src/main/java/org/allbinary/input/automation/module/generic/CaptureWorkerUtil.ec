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
// package org.allbinary.input.automation.module.generic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "ProfileActionScriptConditionInterface"
import "BasicArrayList"

public class CaptureWorkerUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_CaptureWorkerUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CaptureWorkerUtil jinit_CaptureWorkerUtil_0()
   {
      jinit_JObject_0();
      jfields_CaptureWorkerUtil();
      {
      }
      return this;
   }
};


void CaptureWorkerUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void CaptureWorkerUtil_processProfileActionConditions(BasicArrayList vector, Long frame)
{
        LogUtil logUtil;
        CommonStrings commonStrings;
        int size;
        logUtil = LogUtil_getInstance();
        commonStrings = CommonStrings_getInstance();
        logUtil.putF(commonStrings.START, JR_lit("CaptureWorkerUtil"), JR_lit("processProfileActionConditions"));
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject profileActionConditionInterface;
            profileActionConditionInterface = ((JObject)(vector.get_(index)));
            if (((bool (*)(void *, void *))JR_method(profileActionConditionInterface, "shouldProcess"))(profileActionConditionInterface, frame)) {
                ((void (*)(void *, void *))JR_method(profileActionConditionInterface, "process"))(profileActionConditionInterface, frame);
            } else {
            }
        } }
}


