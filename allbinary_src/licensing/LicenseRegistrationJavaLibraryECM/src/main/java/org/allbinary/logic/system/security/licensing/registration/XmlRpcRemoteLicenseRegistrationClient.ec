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
import "XmlRpcAbeClient"
import "LogUtil"
import "AbeClientInformationInterface"
import "StringMaker"
import "CommonLabels"
import "BasicArrayListD"
import "BasicArrayList"
import "XmlRpcClient"
import "StringUtil"
import "ABHashtable"
import "ExceptionUtil"
import "IOException"
import "XmlRpcException"
import "CryptInterface"

public class XmlRpcRemoteLicenseRegistrationClient : XmlRpcAbeClient
{
public:
   LogUtil logUtil;
   JString PAGE;

   void jfields_XmlRpcRemoteLicenseRegistrationClient()
   {
    this.logUtil = LogUtil_getInstance();
    this.PAGE = JR_lit("licenseregistrationserverssl.php");
   }
   XmlRpcRemoteLicenseRegistrationClient jinit_XmlRpcRemoteLicenseRegistrationClient_1(JObject clientInfo)
   {
      {
        jinit_XmlRpcAbeClient_2(clientInfo, JR_lit("LicenseRegistrationServer.process"));
        jfields_XmlRpcRemoteLicenseRegistrationClient();
        this.setServer(0);
      }
      return this;
   }
   virtual JObject get__2(JObject anyType, JObject cryptInterface)
   {
      JObject jtemp1;
      CommonLabels jtemp2;
      JObject jtemp3;
      StringUtil jtemp4;
      StringUtil jtemp5;
      ExceptionUtil jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString server;
            StringMaker stringBuffer;
            BasicArrayList param;
            JString serverUrl;
            int index;
            XmlRpcClient xmlRpcClient;
            ABHashtable hashtable;
            JObject result;
            jtemp1 = this.getClientInfo();
            server = ((JString)((void * (*)(void *, int))JR_method(jtemp1, "getLicenseServer"))(jtemp1, this.getServer()));
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(this.TRYING);
            stringBuffer.appendint(this.getServer());
            stringBuffer.append(this.SEP);
            stringBuffer.append(server);
            jtemp2 = CommonLabels_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(jtemp2.START_LABEL), JR_ofString(stringBuffer.toString())), this, this.commonStrings.GET);
            param = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            jtemp3 = this.getClientInfo();
            serverUrl = ((JString)((void * (*)(void *, int))JR_method(jtemp3, "getLicenseServer"))(jtemp3, this.getServer()));
            index = serverUrl.lastIndexOf_1(JR_lit("/"));
            serverUrl = JR_concat(JR_ofString(serverUrl.substring_2(0, index + 1)), JR_ofString(this.PAGE));
            xmlRpcClient = (XmlRpcClient { }).jinit_XmlRpcClient_1_String(serverUrl);
            this.setClient(xmlRpcClient);
            jtemp4 = StringUtil_getInstance();
            jtemp5 = StringUtil_getInstance();
            xmlRpcClient.setBasicAuthentication(jtemp4.EMPTY_STRING, jtemp5.EMPTY_STRING);
            hashtable = ((ABHashtable)(anyType));
            this.logUtil.putF(JR_concat(JR_ofObject(this.CLIENT_INFO), JR_ofString(hashtable.toString())), this, this.commonStrings.GET);
            param.add(hashtable);
            result = xmlRpcClient.executeWithCrypt(this.getRemoteMethod(), param, cryptInterface);
            this.logUtil.putF(JR_concat(JR_ofObject(this.RESULT), JR_ofString(result.toString())), this, this.commonStrings.GET);
            XmlRpcAbeClient_isOnline = true;
            { JObject jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(IOException))) {
            IOException e = (IOException)jcaught1;
            jtemp6 = ExceptionUtil_getInstance();
            this.logUtil.putF(JR_concat(JR_ofObject(this.TRYING_OTHER_SERVERS), JR_ofString(jtemp6.getStackTrace(e))), this, this.commonStrings.GET);
            
            if (!e.getMessage().startsWith_1(this.HOST_NOT_RESOLVED)) {
                return this.tryAnother(anyType);
            } else {
                JR_throw((Exception { }).jinit_Exception_1_Throwable(this.HOST_NOT_RESOLVED_MSG));
            }
            }
            else if (JR_isA(jcaught1, class(XmlRpcException))) {
            XmlRpcException e = (XmlRpcException)jcaught1;
            this.logUtil.put(this.SERVER_REPORTED_ERROR, this, this.commonStrings.GET, e);
            return this.tryAnother(anyType);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.UNKNOWN_ERROR, this, this.commonStrings.GET, e);
            return this.tryAnother(anyType);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void XmlRpcRemoteLicenseRegistrationClient_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


