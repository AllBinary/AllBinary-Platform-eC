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
// package org.allbinary.logic.communication.xmlrpc
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "AbeClientInformationInterface"
import "NullXmlRpcHandler"
import "XmlRpcHandler"
import "CommonLabels"
import "CommonSeps"
import "MyRandomFactory"
import "StringMaker"
import "ForcedLogUtil"
import "NullUtil"
import "XmlRpcClient"

public class XmlRpcAbeClient : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString remoteMethod;
   JObject clientInfo;
   JObject client;
   int server;
   int start;
   int maxServers;
   bool isDone;
   JString START_SERVER;
   JString TRYING;
   JString SEP;
   JString CLIENT_INFO;
   JString RESULT;
   JString INVALID;
   JString EXCEPTION_IN_CLIENT;
   JString SERVER_REPORTED_ERROR;
   JString UNKNOWN_ERROR;
   JString TRYING_OTHER_SERVERS;
   JString HOST_NOT_RESOLVED_MSG;
   JString HOST_NOT_RESOLVED;
   MyRandomFactory myRandomFactory;

   void jfields_XmlRpcAbeClient()
   {
      CommonLabels jtemp1;
      CommonLabels jtemp2;
      CommonSeps jtemp3;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.client = (NullXmlRpcHandler_jclinit(), NullXmlRpcHandler_NULL_XML_RPC_HANDLER);
    this.START_SERVER = JR_lit("Start With Server #");
    this.TRYING = JR_lit("Trying Server #");
    jtemp1 = CommonLabels_getInstance();
    this.SEP = jtemp1.COLON_SEP;
    this.CLIENT_INFO = JR_lit("Client Info: \n");
    jtemp2 = CommonLabels_getInstance();
    jtemp3 = CommonSeps_getInstance();
    this.RESULT = JR_concat(JR_ofString(jtemp2.RESULT_), JR_ofString(jtemp3.NEW_LINE));
    this.INVALID = JR_lit("License data is Invalid Trying Other Servers");
    this.EXCEPTION_IN_CLIENT = JR_lit("Exception in client");
    this.SERVER_REPORTED_ERROR = JR_lit("Server reported error");
    this.UNKNOWN_ERROR = JR_lit("Unknown License Retrieval Failure");
    this.TRYING_OTHER_SERVERS = JR_lit("IOException Trying Other Servers");
    this.HOST_NOT_RESOLVED_MSG = JR_lit("Not Trying Again Since Host Unresolved");
    this.HOST_NOT_RESOLVED = JR_lit("Host is unresolved");
    this.myRandomFactory = MyRandomFactory_getInstance();
   }
   XmlRpcAbeClient jinit_XmlRpcAbeClient_2(JObject clientInfo, JString remoteMethod)
   {
      jinit_JObject_0();
      jfields_XmlRpcAbeClient();
      {
        StringMaker stringBuffer;
        this.remoteMethod = remoteMethod;
        this.clientInfo = clientInfo;
        if (((int (*)(void *))JR_method(clientInfo, "getNumberOfLicenseServers"))(clientInfo) > 1) {
            this.maxServers = ((int (*)(void *))JR_method(clientInfo, "getNumberOfLicenseServers"))(clientInfo) - 2;
            this.start = this.myRandomFactory.getAbsoluteNextInt(this.maxServers) + 1;
        } else if (((int (*)(void *))JR_method(clientInfo, "getNumberOfLicenseServers"))(clientInfo) == 1) {
            this.maxServers = 0;
            this.start = 0;
        }
        this.isDone = false;
        this.server = this.start;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.START_SERVER);
        stringBuffer.appendint(this.getServer());
        stringBuffer.append(this.SEP);
        stringBuffer.append(((JString)((void * (*)(void *, int))JR_method(clientInfo, "getLicenseServer"))(clientInfo, this.getServer())));
        this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.CONSTRUCTOR);
      }
      return this;
   }
   virtual JObject get_(JObject anyType)
   {
      NullUtil jtemp4;
        ForcedLogUtil_log(this.commonStrings.NOT_IMPLEMENTED, this);
        jtemp4 = NullUtil_getInstance();
        return jtemp4.NULL_OBJECT;
   }
   virtual JObject tryAnother(JObject anyType)
   {
        if (this.getServer() < this.getMaxServers()) {
            this.setServer(this.getServer() + 1);
        } else {
            this.setServer(0);
        }
        if (this.getServer() != this.getStart() && !this.isIsDone()) {
            return this.get_(anyType);
        } else {
            this.setIsDone(true);
        }
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("Tried All Servers But Still Failed")));
   }
   virtual JObject getClientInfo()
   {
        return this.clientInfo;
   }
   virtual JObject getClient()
   {
        return this.client;
   }
   virtual void setClient(XmlRpcClient client)
   {
        this.client = client;
   }
   virtual int getServer()
   {
        return this.server;
   }
   virtual void setServer(int server)
   {
        this.server = server;
   }
   virtual int getStart()
   {
        return this.start;
   }
   virtual void setStart(int start)
   {
        this.start = start;
   }
   virtual int getMaxServers()
   {
        return this.maxServers;
   }
   virtual void setMaxServers(int maxServers)
   {
        this.maxServers = maxServers;
   }
   virtual bool isIsDone()
   {
        return this.isDone;
   }
   virtual void setIsDone(bool isDone)
   {
        this.isDone = isDone;
   }
   virtual JString getRemoteMethod()
   {
        return this.remoteMethod;
   }
};

bool XmlRpcAbeClient_isOnline = true;

void XmlRpcAbeClient_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


