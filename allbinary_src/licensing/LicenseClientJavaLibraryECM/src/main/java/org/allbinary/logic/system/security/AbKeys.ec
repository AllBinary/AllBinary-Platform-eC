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
// package org.allbinary.logic.system.security
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "AbeLicenseInterfaceFactory"
import "LicensingException"
import "AbeClientInformationInterface"

public class AbKeys : JObject
{
public:
   LogUtil logUtil;

   void jfields_AbKeys()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AbKeys jinit_AbKeys_0()
   {
      jinit_JObject_0();
      jfields_AbKeys();
      {
      }
      return this;
   }
   virtual JString getKey(JObject abeClientInformation, JString keyName)
   {
      AbeLicenseInterfaceFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Getting Key: ")), JR_ofString(keyName)), this, JR_lit("getKey"));
            if (keyName.compareTo(JR_lit("DirectX 8")) == 0 || keyName.compareTo(JR_lit("DirectX")) == 0 || keyName.compareTo(JR_lit("Low Level")) == 0 || keyName.compareTo(JR_lit("System Drivers")) == 0) {
                { JString jreturnValue = JR_lit("Temp For Input Library"); JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp2 = AbeLicenseInterfaceFactory_getInstance();
            
            { JString jreturnValue = ((JString)((void * (*)(void *, void *))JR_method(jtemp2.getLicenseInstance(abeClientInformation), "getKey"))(jtemp2.getLicenseInstance(abeClientInformation), keyName)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(JR_lit("Licensing Failure"), this, JR_lit("getKey()"), e);
            JR_throw((LicensingException { }).jinit_LicensingException_1(JR_lit("Unknown License Failure")));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

AbKeys AbKeys_instance;

void AbKeys_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbKeys_instance = (AbKeys { }).jinit_AbKeys_0();
}

AbKeys AbKeys_getInstance()
{
        return (AbKeys_jclinit(), AbKeys_instance);
}


