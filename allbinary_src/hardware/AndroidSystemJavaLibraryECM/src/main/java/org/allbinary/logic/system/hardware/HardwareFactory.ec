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
import "TsUtil"
import "OperatingSystems"
import "AndroidHardware"
import "CommonStrings"
import "NoHardware"
import "HardwareInterface"
import "GenericOperatingSystem"

public class HardwareFactory : JObject
{
public:
   LogUtil logUtil;
   TsUtil tsUtil;

   void jfields_HardwareFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.tsUtil = TsUtil_getInstance();
   }
   HardwareFactory jinit_HardwareFactory_0()
   {
      jinit_JObject_0();
      jfields_HardwareFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance1(GenericOperatingSystem os)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            OperatingSystems operatingSystems;
            operatingSystems = OperatingSystems_getInstance();
            if (this.tsUtil.compareTo(os.getName(), operatingSystems.ANDROID) == 0) {
                { JObject jreturnValue = (AndroidHardware { }).jinit_AndroidHardware_0(); JR_pop(&jtry1); return jreturnValue; }
            } else if (this.tsUtil.compareTo(os.getName(), operatingSystems.HARMONY) == 0) {
                { JObject jreturnValue = (AndroidHardware { }).jinit_AndroidHardware_0(); JR_pop(&jtry1); return jreturnValue; }
            }
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("No Hardware Imp for: ")), JR_ofString(os.getName()))));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(JR_lit("Ignoring Exception Returning NoHardware"), this, commonStrings.GET_INSTANCE, e);
            return (NoHardware { }).jinit_NoHardware_0();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

HardwareFactory HardwareFactory_instance;

void HardwareFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HardwareFactory_instance = (HardwareFactory { }).jinit_HardwareFactory_0();
}

HardwareFactory HardwareFactory_getInstance()
{
        return (HardwareFactory_jclinit(), HardwareFactory_instance);
}


