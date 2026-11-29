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
// package org.allbinary.logic.system.hardware
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "NoHardware"
import "HardwareInterface"
import "HardwareFactory"
import "GenericOperatingSystem"
import "StringMaker"
import "StringUtil"

public class SystemHardwareFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject hardwareInterface;

   void jfields_SystemHardwareFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.hardwareInterface = NoHardware_getInstance();
   }
   SystemHardwareFactory jinit_SystemHardwareFactory_0()
   {
      jinit_JObject_0();
      jfields_SystemHardwareFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance1(GenericOperatingSystem operatingSystemInterface)
   {
      HardwareFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.hardwareInterface == NoHardware_getInstance()) {
                jtemp1 = HardwareFactory_getInstance();
                this.hardwareInterface = jtemp1.getInstance1(operatingSystemInterface);
            }
            this.logUtil.putF(JR_lit("Found Hardware"), this, this.commonStrings.CONSTRUCTOR);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        return this.hardwareInterface;
   }
};

SystemHardwareFactory SystemHardwareFactory_instance;

void SystemHardwareFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SystemHardwareFactory_instance = (SystemHardwareFactory { }).jinit_SystemHardwareFactory_0();
}

SystemHardwareFactory SystemHardwareFactory_getInstance()
{
        return (SystemHardwareFactory_jclinit(), SystemHardwareFactory_instance);
}

JString SystemHardwareFactory_static_toString()
{
      StringUtil jtemp2;
        SystemHardwareFactory systemHardwareFactory;
        StringMaker osBuffer;
        systemHardwareFactory = SystemHardwareFactory_getInstance();
        osBuffer = (StringMaker { }).jinit_StringMaker_0();
        osBuffer.append(JR_lit("Hardware Info: \n"));
        if (systemHardwareFactory.hardwareInterface != null) {
            osBuffer.append(((JString)((void * (*)(void *))JR_method(systemHardwareFactory.hardwareInterface, "toString"))(systemHardwareFactory.hardwareInterface)));
        } else {
            jtemp2 = StringUtil_getInstance();
            osBuffer.append(jtemp2.NULL_STRING);
        }
        return osBuffer.toString();
}


