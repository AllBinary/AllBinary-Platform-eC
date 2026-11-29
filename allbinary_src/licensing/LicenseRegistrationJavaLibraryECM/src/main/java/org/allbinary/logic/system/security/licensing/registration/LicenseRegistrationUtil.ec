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
// package org.allbinary.logic.system.security.licensing.registration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonStrings"
import "PreLogUtil"
import "CommonLabels"
import "RegistrationConfiguration"
import "ABHashtable"
import "SpecialMessageUtil"
import "XmlRpcRemoteLicenseRegistrationClient"
import "AbeClientInformationInterface"

public class LicenseRegistrationUtil : JObject
{
public:
   LicenseRegistrationUtil jinit_LicenseRegistrationUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void LicenseRegistrationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

// synchronized
void LicenseRegistrationUtil_process(JObject abeClientInformation, JString registrationId)
{
      CommonLabels jtemp1;
      RegistrationConfiguration jtemp2;
      SpecialMessageUtil jtemp3;
      XmlRpcRemoteLicenseRegistrationClient jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            CommonStrings commonStrings;
            RegistrationConfiguration registrationConfiguration;
            ABHashtable hashtable;
            commonStrings = CommonStrings_getInstance();
            jtemp1 = CommonLabels_getInstance();
            PreLogUtil_put(JR_concat(JR_ofString(jtemp1.START_LABEL), JR_ofString(JR_lit("License Registration"))), JR_lit("LicenseRegistrationUtil"), commonStrings.PROCESS);
            registrationConfiguration = RegistrationConfiguration_getInstance();
            registrationConfiguration.setRegistrationCode(registrationId);
            registrationConfiguration.write();
            hashtable = ((ABHashtable)((void * (*)(void *))JR_method(abeClientInformation, "toHashtable"))(abeClientInformation));
            jtemp2 = RegistrationConfiguration_getInstance();
            hashtable.put_2_ObjectObject(jtemp2.NAME, registrationId);
            jtemp3 = SpecialMessageUtil_getInstance();
            hashtable.put_2_ObjectObject(JR_lit("message"), jtemp3.get_());
            jtemp4 = (XmlRpcRemoteLicenseRegistrationClient { }).jinit_XmlRpcRemoteLicenseRegistrationClient_1(abeClientInformation);
            jtemp4.get_(hashtable);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            PreLogUtil_putOE(JR_lit("License Registration Exception"), JR_lit("LicenseRegistrationUtil"), JR_lit("License Registration"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}


