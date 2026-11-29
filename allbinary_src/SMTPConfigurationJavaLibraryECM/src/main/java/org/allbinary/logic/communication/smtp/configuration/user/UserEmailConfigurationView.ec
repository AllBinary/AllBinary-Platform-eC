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
// package org.allbinary.logic.communication.smtp.configuration.user
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "LogUtil"
import "CommonStrings"
import "UserEmailConfigurationInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "UserEmailConfiguration"
import "NodeList"
import "DomSearchHelper"
import "UserEmailEventsConfigurationData"
import "Node"
import "UserEmailEventsConfigurationView"
import "UserEmailConfigurationMapping"
import "HashMap"
import "ModDomHelper"
import "UserEmailConfigurationData"
import "UserEmailEventsConfigurationInterface"
import "Document"

public class UserEmailConfigurationView : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject userEmailConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_UserEmailConfigurationView()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   UserEmailConfigurationView jinit_UserEmailConfigurationView_1_Node(Node node)
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_UserEmailConfigurationView();
      {
        NodeList childNodeList;
        Node userEmailEventsConfigurationNode;
        UserEmailEventsConfigurationView userEmailEventsConfigurationView;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.EMAILLOGGING)) {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        this.userEmailConfigurationInterface = ((JObject)((UserEmailConfiguration { }).jinit_UserEmailConfiguration_0()));
        childNodeList = node.getChildNodes();
        userEmailEventsConfigurationNode = DomSearchHelper_getNodeNoThrow((UserEmailEventsConfigurationData_jclinit(), UserEmailEventsConfigurationData_NAME), childNodeList);
        userEmailEventsConfigurationView = (UserEmailEventsConfigurationView { }).jinit_UserEmailEventsConfigurationView_1_Node(userEmailEventsConfigurationNode);
        ((void (*)(void *, void *))JR_method(this.userEmailConfigurationInterface, "setUserEmailEventsConfigurationInterface"))(this.userEmailConfigurationInterface, userEmailEventsConfigurationView.getUserEmailEventsConfigurationInterface());
      }
      return this;
   }
   UserEmailConfigurationView jinit_UserEmailConfigurationView_1_UserEmailConfigurationInterface(JObject userEmailConfigurationInterface)
   {
      jinit_JObject_0();
      jfields_UserEmailConfigurationView();
      {
        this.userEmailConfigurationInterface = userEmailConfigurationInterface;
      }
      return this;
   }
   virtual JObject getEmailConfigurationInterface()
   {
        return this.userEmailConfigurationInterface;
   }
   virtual Node toXmlNode(Document document)
   {
        UserEmailConfigurationMapping emailConfigurationMapping;
        HashMap hashMap;
        Node node;
        JObject userEmailConfigurationInterface;
        JObject userEmailEventsConfigurationInterface;
        UserEmailEventsConfigurationView userEmailEventsConfigurationView;
        emailConfigurationMapping = (UserEmailConfigurationMapping { }).jinit_UserEmailConfigurationMapping_1(this.userEmailConfigurationInterface);
        hashMap = emailConfigurationMapping.toHashMap();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, (UserEmailConfigurationData_jclinit(), UserEmailConfigurationData_NAME), hashMap);
        userEmailConfigurationInterface = this.getEmailConfigurationInterface();
        userEmailEventsConfigurationInterface = ((JObject)((void * (*)(void *))JR_method(userEmailConfigurationInterface, "getUserEmailEventsConfigurationInterface"))(userEmailConfigurationInterface));
        userEmailEventsConfigurationView = (UserEmailEventsConfigurationView { }).jinit_UserEmailEventsConfigurationView_1_UserEmailEventsConfigurationInterface(userEmailEventsConfigurationInterface);
        node.appendChild(userEmailEventsConfigurationView.toXmlNode(document));
        return node;
   }
};


void UserEmailConfigurationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


