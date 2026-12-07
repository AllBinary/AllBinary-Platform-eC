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
// package org.allbinary.logic.communication.log
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "XmlRpcAbeClient"
import "NoCrypt"
import "AbeClientInformationInterface"
import "BasicArrayListD"
import "BasicArrayList"
import "XmlRpcClient"
import "StringUtil"
import "ABHashtable"
import "CommonLabels"
import "CommonSeps"
import "IOException"
import "XmlRpcException"

public class XmlRpcRemoteLogClient : XmlRpcAbeClient
{
public:
   NoCrypt noCrypt;

   void jfields_XmlRpcRemoteLogClient()
   {
    this.noCrypt = (NoCrypt { }).jinit_NoCrypt_0();
   }
   XmlRpcRemoteLogClient jinit_XmlRpcRemoteLogClient_1(JObject clientInfo)
   {
      {
        jinit_XmlRpcAbeClient_2(clientInfo, JR_lit("SSLLogServ.logUtil"));
        jfields_XmlRpcRemoteLogClient();
      }
      return this;
   }
   virtual JObject get_(JObject anyType)
   {
      JObject jtemp1;
      StringUtil jtemp2;
      StringUtil jtemp3;
      CommonLabels jtemp4;
      CommonSeps jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList param;
            JString serverUrl;
            int index;
            XmlRpcClient xmlRpcClient;
            ABHashtable hashtable;
            JObject result;
            param = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            jtemp1 = this.getClientInfo();
            serverUrl = ((JString)((void * (*)(void *, int))JR_method(jtemp1, "getLicenseServer"))(jtemp1, this.getServer()));
            index = serverUrl.lastIndexOf_1(JR_lit("/"));
            serverUrl = JR_concat(JR_ofString(serverUrl.substring_2(0, index + 1)), JR_ofString(JR_lit("logservssl.php")));
            xmlRpcClient = (XmlRpcClient { }).jinit_XmlRpcClient_1_String(serverUrl);
            this.setClient(xmlRpcClient);
            jtemp2 = StringUtil_getInstance();
            jtemp3 = StringUtil_getInstance();
            xmlRpcClient.setBasicAuthentication(jtemp2.EMPTY_STRING, jtemp3.EMPTY_STRING);
            hashtable = ((ABHashtable)(anyType));
            param.add(hashtable);
            result = xmlRpcClient.executeWithCrypt(this.getRemoteMethod(), param, this.noCrypt);
            jtemp4 = CommonLabels_getInstance();
            jtemp5 = CommonSeps_getInstance();
            JR_println(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(jtemp4.RESULT_), JR_ofString(jtemp5.NEW_LINE))), JR_ofString(result.toString()))));
            { JObject jreturnValue = result; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(IOException))) {
            IOException e = (IOException)jcaught1;
            JR_println(JR_ofString(JR_lit("IOException Trying Other Servers")));
            
            if (!e.getMessage().startsWith_1(this.HOST_NOT_RESOLVED)) {
                return this.tryAnother(anyType);
            } else {
                JR_throw((Exception { }).jinit_Exception_1_Throwable(this.HOST_NOT_RESOLVED_MSG));
            }
            }
            else if (JR_isA(jcaught1, class(XmlRpcException))) {
            XmlRpcException e = (XmlRpcException)jcaught1;
            return this.tryAnother(anyType);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            return this.tryAnother(anyType);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void XmlRpcRemoteLogClient_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


