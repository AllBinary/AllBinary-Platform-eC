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
// package org.allbinary.logic.system.os.solaris
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "OperatingSystems"
import "SystemProperties"
import "GenericOperatingSystem"
import "SolarisOS"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "NoOperatingSystem"

public class SolarisOperatingSystemFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_SolarisOperatingSystemFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   SolarisOperatingSystemFactory jinit_SolarisOperatingSystemFactory_0()
   {
      jinit_JObject_0();
      jfields_SolarisOperatingSystemFactory();
      {
      }
      return this;
   }
   virtual GenericOperatingSystem getOperatingSystemInstance()
   {
      SystemProperties jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            OperatingSystems operatingSystems;
            JString osName;
            GenericOperatingSystem operatingSystemInterface;
            operatingSystems = OperatingSystems_getInstance();
            jtemp1 = SystemProperties_getInstance();
            osName = jtemp1.getName();
            operatingSystemInterface = null;
            if (osName.compareTo(operatingSystems.SOLARIS) == 0) {
                operatingSystemInterface = (SolarisOS { }).jinit_SolarisOS_0();
            } else {
                if (operatingSystems.isUnknownSpecificOSAllowed()) {
                    operatingSystemInterface = (SolarisOS { }).jinit_SolarisOS_0();
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Specific Solaris OS Not Supported: ")), JR_ofString(osName))));
                }
            }
            { GenericOperatingSystem jreturnValue = operatingSystemInterface; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.FACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return (NoOperatingSystem_jclinit(), NoOperatingSystem_NO_OPERATING_SYSTEM);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

SolarisOperatingSystemFactory SolarisOperatingSystemFactory_instance;

void SolarisOperatingSystemFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SolarisOperatingSystemFactory_instance = (SolarisOperatingSystemFactory { }).jinit_SolarisOperatingSystemFactory_0();
}

SolarisOperatingSystemFactory SolarisOperatingSystemFactory_getInstance()
{
        return (SolarisOperatingSystemFactory_jclinit(), SolarisOperatingSystemFactory_instance);
}


