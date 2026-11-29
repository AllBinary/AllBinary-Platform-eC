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
// package org.allbinary.logic.communication.ftp.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "FtpConfigurationInterface"
import "FtpConfiguration"
import "NodeList"
import "DomNodeHelper"
import "FtpConfigurationData"
import "Node"
import "FtpConfigurationMapping"
import "HashMap"
import "ModDomHelper"
import "Document"

public class FtpConfigurationView : JObject
{
public:
   JObject ftpConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   FtpConfigurationView jinit_FtpConfigurationView_1_Node(Node node)
   {
      JObject jtemp1;
      JObject jtemp2;
      JObject jtemp3;
      JObject jtemp4;
      jinit_JObject_0();
      {
        NodeList chileNodeList;
        JString server;
        JString userName;
        JString password;
        JString path;
        this.setFtpConfigurationInterface(((JObject)((FtpConfiguration { }).jinit_FtpConfiguration_0())));
        chileNodeList = node.getChildNodes();
        server = DomNodeHelper_getTextNodeValue_2((FtpConfigurationData_jclinit(), FtpConfigurationData_SERVER), chileNodeList);
        jtemp1 = this.getFtpConfigurationInterface();
        ((void (*)(void *, void *))JR_method(jtemp1, "setServer"))(jtemp1, server);
        userName = DomNodeHelper_getTextNodeValue_2((FtpConfigurationData_jclinit(), FtpConfigurationData_USERNAME), chileNodeList);
        jtemp2 = this.getFtpConfigurationInterface();
        ((void (*)(void *, void *))JR_method(jtemp2, "setUserName"))(jtemp2, userName);
        password = DomNodeHelper_getTextNodeValue_2((FtpConfigurationData_jclinit(), FtpConfigurationData_PASSWORD), chileNodeList);
        jtemp3 = this.getFtpConfigurationInterface();
        ((void (*)(void *, void *))JR_method(jtemp3, "setPassword"))(jtemp3, password);
        path = DomNodeHelper_getTextNodeValue_2((FtpConfigurationData_jclinit(), FtpConfigurationData_PATH), chileNodeList);
        jtemp4 = this.getFtpConfigurationInterface();
        ((void (*)(void *, void *))JR_method(jtemp4, "setPath"))(jtemp4, path);
      }
      return this;
   }
   FtpConfigurationView jinit_FtpConfigurationView_1_FtpConfigurationInterface(JObject ftpConfigurationInterface)
   {
      jinit_JObject_0();
      {
        this.setFtpConfigurationInterface(ftpConfigurationInterface);
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
        FtpConfigurationMapping ftpConfigurationMapping;
        HashMap hashMap;
        Node node;
        ftpConfigurationMapping = (FtpConfigurationMapping { }).jinit_FtpConfigurationMapping_1(this.getFtpConfigurationInterface());
        hashMap = ftpConfigurationMapping.toHashMap();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, (FtpConfigurationData_jclinit(), FtpConfigurationData_NAME), hashMap);
        return node;
   }
   virtual JObject getFtpConfigurationInterface()
   {
        return this.ftpConfigurationInterface;
   }
   virtual void setFtpConfigurationInterface(JObject ftpConfigurationInterface)
   {
        this.ftpConfigurationInterface = ftpConfigurationInterface;
   }
};


void FtpConfigurationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


