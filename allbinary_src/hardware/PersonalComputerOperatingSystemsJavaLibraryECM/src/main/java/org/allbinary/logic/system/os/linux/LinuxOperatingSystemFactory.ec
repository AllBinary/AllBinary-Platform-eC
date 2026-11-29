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
// package org.allbinary.logic.system.os.linux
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
import "LinuxOS"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "NoOperatingSystem"

public class LinuxOperatingSystemFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_LinuxOperatingSystemFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   LinuxOperatingSystemFactory jinit_LinuxOperatingSystemFactory_0()
   {
      jinit_JObject_0();
      jfields_LinuxOperatingSystemFactory();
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
            if (osName.compareTo(operatingSystems.LINUX) == 0) {
                operatingSystemInterface = (LinuxOS { }).jinit_LinuxOS_0();
            } else {
                if (operatingSystems.isUnknownSpecificOSAllowed()) {
                    operatingSystemInterface = (LinuxOS { }).jinit_LinuxOS_0();
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Specific Linux OS Not Supported: ")), JR_ofString(osName))));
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

LinuxOperatingSystemFactory LinuxOperatingSystemFactory_instance;

void LinuxOperatingSystemFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LinuxOperatingSystemFactory_instance = (LinuxOperatingSystemFactory { }).jinit_LinuxOperatingSystemFactory_0();
}

LinuxOperatingSystemFactory LinuxOperatingSystemFactory_getInstance()
{
        return (LinuxOperatingSystemFactory_jclinit(), LinuxOperatingSystemFactory_instance);
}


