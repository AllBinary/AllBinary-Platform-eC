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
// package org.allbinary.logic.system.os.windows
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
import "WindowsOS"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "NoOperatingSystem"

public class WindowsOperatingSystemFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_WindowsOperatingSystemFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   WindowsOperatingSystemFactory jinit_WindowsOperatingSystemFactory_0()
   {
      jinit_JObject_0();
      jfields_WindowsOperatingSystemFactory();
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
            if (osName.compareTo(operatingSystems.WINDOWS_NT) == 0) {
                operatingSystemInterface = (WindowsOS { }).jinit_WindowsOS_0();
            } else if (osName.compareTo(operatingSystems.WINDOWS_10) == 0) {
                operatingSystemInterface = (WindowsOS { }).jinit_WindowsOS_0();
            } else if (osName.compareTo(operatingSystems.WINDOWS_11) == 0) {
                operatingSystemInterface = (WindowsOS { }).jinit_WindowsOS_0();
            } else if (osName.compareTo(operatingSystems.WINDOWS2000) == 0) {
                operatingSystemInterface = (WindowsOS { }).jinit_WindowsOS_0();
            } else if (osName.compareTo(operatingSystems.WINDOWS_XP) == 0) {
                operatingSystemInterface = (WindowsOS { }).jinit_WindowsOS_0();
            } else if (osName.compareTo(operatingSystems.WINDOWS_VISTA) == 0) {
                operatingSystemInterface = (WindowsOS { }).jinit_WindowsOS_0();
            } else {
                if (operatingSystems.isUnknownSpecificOSAllowed()) {
                    operatingSystemInterface = (WindowsOS { }).jinit_WindowsOS_0();
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Specific Windows OS Not Supported: ")), JR_ofString(osName))));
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

WindowsOperatingSystemFactory WindowsOperatingSystemFactory_instance;

void WindowsOperatingSystemFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WindowsOperatingSystemFactory_instance = (WindowsOperatingSystemFactory { }).jinit_WindowsOperatingSystemFactory_0();
}

WindowsOperatingSystemFactory WindowsOperatingSystemFactory_getInstance()
{
        return (WindowsOperatingSystemFactory_jclinit(), WindowsOperatingSystemFactory_instance);
}


