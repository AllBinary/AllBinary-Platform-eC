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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ClientInformation"
import "LogUtil"
import "OperatingSystemFactory"
import "LicenseInitInfoUtil"
import "LicenseInitInfo"
import "StringValidationUtil"
import "CommonStrings"
import "PreLogUtil"
import "StringMaker"

// This is the information sent to the license server
public class AbeClientInformation : ClientInformation
{
public:
   LogUtil logUtil;

   void jfields_AbeClientInformation()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AbeClientInformation jinit_AbeClientInformation_4(JString name, JString version, JString specialName, JString shortName)
   {
      {
        jinit_ClientInformation_4(name, version, specialName, shortName);
        jfields_AbeClientInformation();
      }
      return this;
   }
   virtual void init()
   {
      OperatingSystemFactory jtemp1;
      LicenseInitInfoUtil jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            LicenseInitInfo licenseInitInfo;
            StringValidationUtil stringValidationUtil;
            CommonStrings commonStrings;
            jtemp1 = OperatingSystemFactory_getInstance();
            this.setOperatingSystemInterface(jtemp1.getOperatingSystemInstance());
            jtemp2 = LicenseInitInfoUtil_getInstance();
            licenseInitInfo = jtemp2.read();
            this.setLicenseId(licenseInitInfo.getLicenseId());
            this.setLicenseServers(licenseInitInfo.getServerList());
            stringValidationUtil = StringValidationUtil_getInstance();
            if (stringValidationUtil.isEmpty(this.getLicenseId())) {
                JString NONE;
                NONE = JR_lit("No License Id");
                this.setLicenseId(NONE);
            }
            commonStrings = CommonStrings_getInstance();
            jtemp5 = (StringMaker { }).jinit_StringMaker_0();
            jtemp4 = jtemp5.append(JR_lit("Special Name: "));
            jtemp3 = jtemp4.append(this.getSpecialName());
            PreLogUtil_put(jtemp3.toString(), this, commonStrings.CONSTRUCTOR);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            LogUtil logUtil;
            CommonStrings commonStrings;
            logUtil = LogUtil_getInstance();
            commonStrings = CommonStrings_getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void AbeClientInformation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


