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
import "SystemProperties"
import "OperatingSystems"
import "StringMaker"
import "AndroidOperatingSystemFactory"

public class OperatingSystemFactory : JObject
{
public:
   LogUtil logUtil;
   GenericOperatingSystem genericOperatingSystem;
   bool hasDetected;

   void jfields_OperatingSystemFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.genericOperatingSystem = (NoOperatingSystem_jclinit(), NoOperatingSystem_NO_OPERATING_SYSTEM);
    this.hasDetected = false;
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
      OperatingSystems jtemp1;
      OperatingSystems jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      AndroidOperatingSystemFactory jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      AndroidOperatingSystemFactory jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            SystemProperties systemProperties;
            JString osName;
            systemProperties = SystemProperties_getInstance();
            osName = systemProperties.getName();
            if (!this.hasDetected) {
                this.hasDetected = true;
                jtemp1 = OperatingSystems_getInstance();
                if (osName.indexOf_1(jtemp1.ANDROID) >= 0) {
                    this.logUtil.putF(JR_lit("Found a Android OS"), this, commonStrings.GET_INSTANCE);
                    jtemp10 = AndroidOperatingSystemFactory_getInstance();
                    this.genericOperatingSystem = jtemp10.getOperatingSystemInstance();
                    jtemp13 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp12 = jtemp13.append(JR_lit("Operating System Info: "));
                    jtemp11 = jtemp12.append(this.genericOperatingSystem.toString());
                    this.logUtil.putF(jtemp11.toString(), this, commonStrings.GET_INSTANCE);
                } else if (osName.indexOf_1(jtemp2.HARMONY) >= 0) {
                    this.logUtil.putF(JR_lit("Found a Harmony OS"), this, commonStrings.GET_INSTANCE);
                    jtemp6 = AndroidOperatingSystemFactory_getInstance();
                    this.genericOperatingSystem = jtemp6.getOperatingSystemInstance();
                    jtemp9 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp8 = jtemp9.append(JR_lit("Operating System Info: "));
                    jtemp7 = jtemp8.append(this.genericOperatingSystem.toString());
                    this.logUtil.putF(jtemp7.toString(), this, commonStrings.GET_INSTANCE);
                } else {
                    jtemp5 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp4 = jtemp5.append(JR_lit("OS Not Supported: "));
                    jtemp3 = jtemp4.append(osName);
                    JR_throw((Exception { }).jinit_Exception_1(jtemp3.toString()));
                }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.genericOperatingSystem = (NoOperatingSystem_jclinit(), NoOperatingSystem_NO_OPERATING_SYSTEM);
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


