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
// package org.allbinary.logic.system.os
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "NoOperatingSystem"
import "GenericOperatingSystem"
import "CommonStrings"
import "StringMaker"

public class OperatingSystemFactory : JObject
{
public:
   LogUtil logUtil;
   GenericOperatingSystem genericOperatingSystem;

   void jfields_OperatingSystemFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.genericOperatingSystem = (NoOperatingSystem_jclinit(), NoOperatingSystem_NO_OPERATING_SYSTEM);
   }
   OperatingSystemFactory jinit_OperatingSystemFactory_0()
   {
      jinit_JObject_0();
      jfields_OperatingSystemFactory();
      {
      }
      return this;
   }
   virtual GenericOperatingSystem getOperatingSystemInstance()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString osString;
            jtemp3 = (StringMaker { }).jinit_StringMaker_0();
            jtemp2 = jtemp3.append(JR_lit("OperatingSystem Info: "));
            jtemp1 = jtemp2.append(this.genericOperatingSystem.toString());
            osString = jtemp1.toString();
            JR_println(JR_ofString(osString));
            this.logUtil.putF(osString, this, commonStrings.GET_INSTANCE);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        return this.genericOperatingSystem;
   }
};

OperatingSystemFactory OperatingSystemFactory_instance;

void OperatingSystemFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OperatingSystemFactory_instance = (OperatingSystemFactory { }).jinit_OperatingSystemFactory_0();
}

OperatingSystemFactory OperatingSystemFactory_getInstance()
{
        return (OperatingSystemFactory_jclinit(), OperatingSystemFactory_instance);
}


