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
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "UserEmailEventConfigurationInterface"
import "NodeList"
import "StdUtil"
import "HashMap"
import "DomNodeHelper"
import "UserEmailEventConfigurationData"
import "UserEmailEventConfiguration"
import "Node"
import "UserEmailEventConfigurationMapping"
import "ModDomHelper"
import "Document"

public class UserEmailEventConfigurationView : JObject
{
public:
   JObject userEmailEventConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   UserEmailEventConfigurationView jinit_UserEmailEventConfigurationView_1_Node(Node node)
   {
      StdUtil jtemp1;
      jinit_JObject_0();
      {
        NodeList childNodeList;
        HashMap hashMap;
        JString name;
        JString eventListenerClassPath;
        childNodeList = node.getChildNodes();
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        name = DomNodeHelper_getTextNodeValue_2((UserEmailEventConfigurationData_jclinit(), UserEmailEventConfigurationData_NAME), childNodeList);
        hashMap.put((UserEmailEventConfigurationData_jclinit(), UserEmailEventConfigurationData_NAME), name);
        eventListenerClassPath = DomNodeHelper_getTextNodeValue_2((UserEmailEventConfigurationData_jclinit(), UserEmailEventConfigurationData_LISTENER_CLASSPATH), childNodeList);
        hashMap.put((UserEmailEventConfigurationData_jclinit(), UserEmailEventConfigurationData_LISTENER_CLASSPATH), eventListenerClassPath);
        this.setUserEmailEventConfigurationInterface(((JObject)((UserEmailEventConfiguration { }).jinit_UserEmailEventConfiguration_1(hashMap))));
      }
      return this;
   }
   UserEmailEventConfigurationView jinit_UserEmailEventConfigurationView_1_UserEmailEventConfigurationInterface(JObject userEmailEventConfigurationInterface)
   {
      jinit_JObject_0();
      {
        this.setUserEmailEventConfigurationInterface(userEmailEventConfigurationInterface);
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
        UserEmailEventConfigurationMapping userEmailEventConfigurationMapping;
        HashMap hashMap;
        Node node;
        userEmailEventConfigurationMapping = (UserEmailEventConfigurationMapping { }).jinit_UserEmailEventConfigurationMapping_1(this.getUserEmailEventConfigurationInterface());
        hashMap = userEmailEventConfigurationMapping.toHashMap();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, (UserEmailEventConfigurationData_jclinit(), UserEmailEventConfigurationData_NAME), hashMap);
        return node;
   }
   virtual JObject getUserEmailEventConfigurationInterface()
   {
        return this.userEmailEventConfigurationInterface;
   }
   virtual void setUserEmailEventConfigurationInterface(JObject userEmailEventConfigurationInterface)
   {
        this.userEmailEventConfigurationInterface = userEmailEventConfigurationInterface;
   }
};


void UserEmailEventConfigurationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


