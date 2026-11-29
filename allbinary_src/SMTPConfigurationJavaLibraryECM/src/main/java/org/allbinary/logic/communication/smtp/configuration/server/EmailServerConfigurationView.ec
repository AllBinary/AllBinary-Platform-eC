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
// package org.allbinary.logic.communication.smtp.configuration.server
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "EmailServerConfigurationInterface"
import "NodeList"
import "DomNodeHelper"
import "EmailServerConfigurationData"
import "EmailServerConfiguration"
import "Node"
import "EmailServerConfigurationMapping"
import "HashMap"
import "ModDomHelper"
import "Document"

public class EmailServerConfigurationView : JObject
{
public:
   JObject emailServerConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   EmailServerConfigurationView jinit_EmailServerConfigurationView_1_Node(Node node)
   {
      jinit_JObject_0();
      {
        NodeList childNodeList;
        JString server;
        JString accountName;
        JString password;
        childNodeList = node.getChildNodes();
        server = DomNodeHelper_getTextNodeValue_2((EmailServerConfigurationData_jclinit(), EmailServerConfigurationData_SERVER), childNodeList);
        accountName = DomNodeHelper_getTextNodeValue_2((EmailServerConfigurationData_jclinit(), EmailServerConfigurationData_ACCOUNT), childNodeList);
        password = DomNodeHelper_getTextNodeValue_2((EmailServerConfigurationData_jclinit(), EmailServerConfigurationData_PASSWORD), childNodeList);
        this.emailServerConfigurationInterface = ((JObject)((EmailServerConfiguration { }).jinit_EmailServerConfiguration_3(accountName, password, server)));
      }
      return this;
   }
   EmailServerConfigurationView jinit_EmailServerConfigurationView_1_EmailServerConfigurationInterface(JObject emailServerConfigurationInterface)
   {
      jinit_JObject_0();
      {
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
      }
      return this;
   }
   virtual JObject getEmailConfigurationInterface()
   {
        return this.emailServerConfigurationInterface;
   }
   virtual Node toXmlNode(Document document)
   {
        EmailServerConfigurationMapping emailConfigurationMapping;
        HashMap hashMap;
        Node node;
        emailConfigurationMapping = (EmailServerConfigurationMapping { }).jinit_EmailServerConfigurationMapping_1(this.emailServerConfigurationInterface);
        hashMap = emailConfigurationMapping.toHashMap();
        node = ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, (EmailServerConfigurationData_jclinit(), EmailServerConfigurationData_NAME), hashMap);
        return node;
   }
};


void EmailServerConfigurationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


