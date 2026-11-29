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
import "LogUtil"
import "CommonStrings"
import "AbeLicenseInterface"
import "AbeClientInformationInterface"
import "LicensingException"
import "AbeNoLicense"
import "AbeLicenseClient"
import "AbeClientInformationData"
import "IOException"
import "Calendar"

public class AbeLicenseInterfaceFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   int64 time;
   bool check;
   int checkPeriod;
   JObject abeLicenseInterface;

   void jfields_AbeLicenseInterfaceFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.time = 0LL;
    this.check = false;
    this.checkPeriod = 36000000;
    this.abeLicenseInterface = null;
   }
   AbeLicenseInterfaceFactory jinit_AbeLicenseInterfaceFactory_0()
   {
      jinit_JObject_0();
      jfields_AbeLicenseInterfaceFactory();
      {
      }
      return this;
   }
   virtual JObject getLicenseInstance(JObject abeClientInformation)
   {
        if (this.isTimeToGetKey()) {
            return this.get_(abeClientInformation);
        } else {
            return this.abeLicenseInterface;
        }
   }
   JObject get_(JObject abeClientInformation)
   {
      AbeClientInformationData jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbeLicenseClient licenseClient;
            this.logUtil.putF(JR_lit("Getting Keys"), this, this.commonStrings.GET);
            this.abeLicenseInterface = AbeNoLicense_getInstance();
            licenseClient = (AbeLicenseClient { }).jinit_AbeLicenseClient_0();
            this.abeLicenseInterface = licenseClient.get_(abeClientInformation);
            if (this.abeLicenseInterface != null) {
                jtemp1 = AbeClientInformationData_getInstance();
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Default Key: ")), JR_ofString(((JString)((void * (*)(void *, void *))JR_method(this.abeLicenseInterface, "getKey"))(this.abeLicenseInterface, jtemp1.KEY)))), this, this.commonStrings.GET);
            }
            { JObject jreturnValue = this.abeLicenseInterface; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(IOException))) {
            IOException e = (IOException)jcaught1;
            this.logUtil.put(JR_lit("Licensing IO Error"), this, this.commonStrings.GET, e);
            JR_throw((LicensingException { }).jinit_LicensingException_1(JR_lit("License Server Connection Error")));
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(JR_lit("Licensing Failure"), this, this.commonStrings.GET, e);
            
            JR_throw((LicensingException { }).jinit_LicensingException_1(JR_concat(JR_ofString(JR_lit("Unknown License Failure: ")), JR_ofString(JR_getClass(this).getName()))));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   bool isTimeToGetKey()
   {
        Calendar calendar;
        int64 currentTime;
        calendar = Calendar_getInstance();
        currentTime = calendar.getTimeInMillis();
        if (this.abeLicenseInterface == null || this.abeLicenseInterface == AbeNoLicense_getInstance() || !((bool (*)(void *))JR_method(this.abeLicenseInterface, "hasKey"))(this.abeLicenseInterface) || this.isCheck() || currentTime - ((int64) this.checkPeriod) > this.time) {
            this.abeLicenseInterface = null;
            this.time = currentTime;
            return true;
        } else {
            return false;
        }
   }
   virtual void setCheck(bool check)
   {
        this.check = check;
   }
   bool isCheck()
   {
        return this.check;
   }
};

AbeLicenseInterfaceFactory AbeLicenseInterfaceFactory_SINGLETON;

void AbeLicenseInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbeLicenseInterfaceFactory_SINGLETON = (AbeLicenseInterfaceFactory { }).jinit_AbeLicenseInterfaceFactory_0();
}

AbeLicenseInterfaceFactory AbeLicenseInterfaceFactory_getInstance()
{
        return (AbeLicenseInterfaceFactory_jclinit(), AbeLicenseInterfaceFactory_SINGLETON);
}


