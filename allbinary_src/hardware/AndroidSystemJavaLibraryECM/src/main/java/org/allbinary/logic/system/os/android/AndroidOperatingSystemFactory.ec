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
// package org.allbinary.logic.system.os.android
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "TsUtil"
import "GenericOperatingSystem"
import "SystemProperties"
import "OperatingSystems"
import "AndroidOS"
import "CommonStrings"
import "NoOperatingSystem"

public class AndroidOperatingSystemFactory : JObject
{
public:
   LogUtil logUtil;
   TsUtil tsUtil;

   void jfields_AndroidOperatingSystemFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.tsUtil = TsUtil_getInstance();
   }
   AndroidOperatingSystemFactory jinit_AndroidOperatingSystemFactory_0()
   {
      jinit_JObject_0();
      jfields_AndroidOperatingSystemFactory();
      {
      }
      return this;
   }
   virtual GenericOperatingSystem getOperatingSystemInstance()
   {
      OperatingSystems jtemp1;
      OperatingSystems jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            GenericOperatingSystem GenericOperatingSystem;
            SystemProperties systemProperties;
            JString osName;
            GenericOperatingSystem = null;
            systemProperties = SystemProperties_getInstance();
            osName = systemProperties.getName();
            jtemp1 = OperatingSystems_getInstance();
            if (this.tsUtil.compareTo(osName, jtemp1.ANDROID) == 0) {
                GenericOperatingSystem = (AndroidOS { }).jinit_AndroidOS_0();
            } else {
                jtemp2 = OperatingSystems_getInstance();
                if (jtemp2.isUnknownSpecificOSAllowed()) {
                    GenericOperatingSystem = (AndroidOS { }).jinit_AndroidOS_0();
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Specific Android OS Not Supported: ")), JR_ofString(osName))));
                }
            }
            { GenericOperatingSystem jreturnValue = GenericOperatingSystem; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(JR_lit("Failed to get OperatingSystem returning NoOperatingSystem"), this, commonStrings.GET_INSTANCE, e);
            return (NoOperatingSystem_jclinit(), NoOperatingSystem_NO_OPERATING_SYSTEM);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

AndroidOperatingSystemFactory AndroidOperatingSystemFactory_instance;

void AndroidOperatingSystemFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AndroidOperatingSystemFactory_instance = (AndroidOperatingSystemFactory { }).jinit_AndroidOperatingSystemFactory_0();
}

AndroidOperatingSystemFactory AndroidOperatingSystemFactory_getInstance()
{
        return (AndroidOperatingSystemFactory_jclinit(), AndroidOperatingSystemFactory_instance);
}


