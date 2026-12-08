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
// package org.allbinary.game.score.remote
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
import "BasicArrayListD"
import "BasicArrayList"
import "StringMaker"
import "XmlRpcClient"
import "StringUtil"
import "ABHashtable"
import "ExceptionUtil"
import "IOException"
import "XmlRpcException"
import "CryptInterface"

public class XmlRpcRemoteHighScoresClient : XmlRpcAbeClient
{
public:
   LogUtil logUtil;
   JString page;

   void jfields_XmlRpcRemoteHighScoresClient()
   {
    this.logUtil = LogUtil_getInstance();
   }
   XmlRpcRemoteHighScoresClient jinit_XmlRpcRemoteHighScoresClient_3(JObject clientInfo, JString page, JString remoteMethod)
   {
      {
        jinit_XmlRpcAbeClient_2(clientInfo, remoteMethod);
        jfields_XmlRpcRemoteHighScoresClient();
        this.page = page;
        this.setServer(0);
      }
      return this;
   }
   virtual JObject get__2(JObject anyType, JObject cryptInterface)
   {
      JObject jtemp1;
      StringUtil jtemp2;
      StringUtil jtemp3;
      ExceptionUtil jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList param;
            JString serverUrl;
            int index;
            StringMaker stringBuffer;
            XmlRpcClient xmlRpcClient;
            ABHashtable hashtable;
            JObject result;
            param = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            jtemp1 = this.getClientInfo();
            serverUrl = ((JString)((void * (*)(void *, int))JR_method(jtemp1, "getLicenseServer"))(jtemp1, this.getServer()));
            index = serverUrl.lastIndexOfChar_1(((uint16) '/'));
            serverUrl = JR_concat(JR_ofString(serverUrl.substring_2(0, index + 1)), JR_ofString(this.page));
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(this.TRYING);
            stringBuffer.appendint(this.getServer());
            stringBuffer.append(this.SEP);
            stringBuffer.append(serverUrl);
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.GET);
            xmlRpcClient = (XmlRpcClient { }).jinit_XmlRpcClient_1_String(serverUrl);
            this.setClient(xmlRpcClient);
            jtemp2 = StringUtil_getInstance();
            jtemp3 = StringUtil_getInstance();
            xmlRpcClient.setBasicAuthentication(jtemp2.EMPTY_STRING, jtemp3.EMPTY_STRING);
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
            jtemp4 = ExceptionUtil_getInstance();
            this.logUtil.put(JR_concat(JR_ofObject(this.TRYING_OTHER_SERVERS), JR_ofString(jtemp4.getStackTrace(e))), this, this.commonStrings.GET, e);
            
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


void XmlRpcRemoteHighScoresClient_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


