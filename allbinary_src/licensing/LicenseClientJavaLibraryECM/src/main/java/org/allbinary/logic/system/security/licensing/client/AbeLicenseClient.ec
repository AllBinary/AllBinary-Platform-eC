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
// package org.allbinary.logic.system.security.licensing.client
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "XmlRpcAbeLicenseRetrievalClient"
import "XmlRpcAbeClient"
import "AbeLicenseInterface"
import "BasicArrayList"
import "StringValidationUtil"
import "LicenseInitInfoUtil"
import "LicenseInitInfo"
import "AbeClientInformationInterface"

public class AbeLicenseClient : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   int MINSERVERS;

   void jfields_AbeLicenseClient()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.MINSERVERS = 3;
   }
   AbeLicenseClient jinit_AbeLicenseClient_0()
   {
      jinit_JObject_0();
      jfields_AbeLicenseClient();
      {
      }
      return this;
   }
   virtual JObject get_(JObject abeClientInformation)
   {
      LicenseInitInfoUtil jtemp1;
      LicenseInitInfoUtil jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            XmlRpcAbeClient xmlRpcAbeLicenseClient;
            JObject abeLicenseInterface;
            JString licenseId;
            BasicArrayList servers;
            bool isNewLicenseId;
            bool isBetterServerList;
            StringValidationUtil stringValidationUtil;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET);
            xmlRpcAbeLicenseClient = (XmlRpcAbeLicenseRetrievalClient { }).jinit_XmlRpcAbeLicenseRetrievalClient_1(abeClientInformation);
            abeLicenseInterface = ((JObject)(xmlRpcAbeLicenseClient.get_(null)));
            licenseId = ((JString)((void * (*)(void *))JR_method(abeLicenseInterface, "getLicenseId"))(abeLicenseInterface));
            servers = ((BasicArrayList)((void * (*)(void *))JR_method(abeLicenseInterface, "getServers"))(abeLicenseInterface));
            isNewLicenseId = false;
            isBetterServerList = false;
            stringValidationUtil = StringValidationUtil_getInstance();
            if (stringValidationUtil.isEmpty(((JString)((void * (*)(void *))JR_method(abeClientInformation, "getLicenseId"))(abeClientInformation))) && !((bool (*)(void *, void *))JR_method(abeClientInformation, "isSameId"))(abeClientInformation, licenseId)) {
                isNewLicenseId = true;
            }
            if (servers.size() >= this.MINSERVERS && ((bool (*)(void *, void *))JR_method(abeClientInformation, "isLargerOrDifferentServerList"))(abeClientInformation, servers)) {
                isBetterServerList = true;
            }
            if (isBetterServerList || isNewLicenseId) {
                LicenseInitInfo initInfo;
                jtemp1 = LicenseInitInfoUtil_getInstance();
                initInfo = jtemp1.read();
                initInfo.setLicenseId(licenseId);
                initInfo.setServerList(servers);
                jtemp2 = LicenseInitInfoUtil_getInstance();
                jtemp2.write(initInfo);
                ((void (*)(void *))JR_method(abeClientInformation, "init"))(abeClientInformation);
            }
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.GET);
            { JObject jreturnValue = abeLicenseInterface; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void AbeLicenseClient_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


