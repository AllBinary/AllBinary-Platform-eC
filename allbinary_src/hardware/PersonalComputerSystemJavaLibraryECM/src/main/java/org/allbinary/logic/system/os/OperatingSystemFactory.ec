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
import "CommonStrings"
import "NoOperatingSystem"
import "GenericOperatingSystem"
import "OperatingSystems"
import "SystemProperties"
import "StringMaker"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "SolarisOperatingSystemFactory"
import "WindowsOperatingSystemFactory"
import "LinuxOperatingSystemFactory"
import "LogFactory"
import "StringUtil"
import "Log"

public class OperatingSystemFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   GenericOperatingSystem genericOperatingSystem;
   bool hasDetected;

   void jfields_OperatingSystemFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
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
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      LogConfigTypeFactory jtemp4;
      SolarisOperatingSystemFactory jtemp5;
      LogConfigTypeFactory jtemp6;
      WindowsOperatingSystemFactory jtemp7;
      LogConfigTypeFactory jtemp8;
      LinuxOperatingSystemFactory jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringUtil jtemp13;
      LogConfigTypeFactory jtemp14;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            OperatingSystems operatingSystems;
            SystemProperties systemProperties;
            JString osName;
            JString osArch;
            JString osVersion;
            operatingSystems = OperatingSystems_getInstance();
            systemProperties = SystemProperties_getInstance();
            osName = systemProperties.getName();
            osArch = systemProperties.getArch();
            osVersion = systemProperties.getVersion();
            if (!this.hasDetected) {
                Log log;
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("osName: ")), JR_ofString(osName)), this, this.commonStrings.GET_INSTANCE);
                this.hasDetected = true;
                if (osName.indexOf_1(operatingSystems.LINUX) >= 0) {
                    jtemp8 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.FACTORYERROR)) {
                        this.logUtil.putF(JR_lit("Found a Linux OS"), this, this.commonStrings.GET_INSTANCE);
                    }
                    jtemp9 = LinuxOperatingSystemFactory_getInstance();
                    this.genericOperatingSystem = jtemp9.getOperatingSystemInstance();
                } else if (osName.indexOf_1(operatingSystems.WINDOWS) >= 0) {
                    jtemp6 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.FACTORYERROR)) {
                        this.logUtil.putF(JR_lit("Found a Windows OS"), this, this.commonStrings.GET_INSTANCE);
                    }
                    jtemp7 = WindowsOperatingSystemFactory_getInstance();
                    this.genericOperatingSystem = jtemp7.getOperatingSystemInstance();
                } else if (osName.indexOf_1(operatingSystems.SOLARIS) >= 0) {
                    jtemp4 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.FACTORYERROR)) {
                        this.logUtil.putF(JR_lit("Found a Solaris OS"), this, this.commonStrings.GET_INSTANCE);
                    }
                    jtemp5 = SolarisOperatingSystemFactory_getInstance();
                    this.genericOperatingSystem = jtemp5.getOperatingSystemInstance();
                } else {
                    jtemp3 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp2 = jtemp3.append(JR_lit("OS Not Supported: "));
                    jtemp1 = jtemp2.append(osName);
                    JR_throw((Exception { }).jinit_Exception_1(jtemp1.toString()));
                }
                jtemp13 = StringUtil_getInstance();
                jtemp12 = (StringMaker { }).jinit_StringMaker_0();
                jtemp11 = jtemp12.append(JR_lit("OperatingSystem Info: "));
                jtemp10 = jtemp11.append(jtemp13.toString1(this.genericOperatingSystem));
                log = LogFactory_getInstanceF(jtemp10.toString(), this, this.commonStrings.GET_INSTANCE);
                JR_println(JR_ofString(log.toString()));
                this.logUtil.putL(log);
            }
            { GenericOperatingSystem jreturnValue = this.genericOperatingSystem; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.FACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            return (NoOperatingSystem_jclinit(), NoOperatingSystem_NO_OPERATING_SYSTEM);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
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


