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
// package org.allbinary.business.user.modules.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "UserConfigurationInterface"
import "UserConfiguration"
import "NodeList"
import "DomSearchHelper"
import "UserEmailConfigurationData"
import "Node"
import "UserEmailConfigurationView"
import "UserEmailConfigurationInterface"
import "EntryData"
import "TimeCreatedView"
import "TimeLastModifiedView"
import "UserConfigurationData"
import "Document"

public class UserConfigurationView : JObject
{
public:
   JObject userConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }
   UserConfigurationView jinit_UserConfigurationView_1_Node(Node node)
   {
      EntryData jtemp1;
      EntryData jtemp2;
      jinit_JObject_0();
      {
        NodeList childNodeList;
        Node emailConfigurationNode;
        UserEmailConfigurationView userEmailConfigurationView;
        JObject userEmailConfigurationInterface;
        Node timeCreatedNode;
        TimeCreatedView timeCreatedView;
        Node timeLastModifiedNode;
        TimeLastModifiedView timeLastModifiedView;
        this.userConfigurationInterface = ((JObject)((UserConfiguration { }).jinit_UserConfiguration_0()));
        childNodeList = node.getChildNodes();
        emailConfigurationNode = DomSearchHelper_getNode((UserEmailConfigurationData_jclinit(), UserEmailConfigurationData_NAME), childNodeList);
        userEmailConfigurationView = (UserEmailConfigurationView { }).jinit_UserEmailConfigurationView_1_Node(emailConfigurationNode);
        userEmailConfigurationInterface = ((JObject)(userEmailConfigurationView.getEmailConfigurationInterface()));
        ((void (*)(void *, void *))JR_method(this.userConfigurationInterface, "setUserEmailConfigurationInterface"))(this.userConfigurationInterface, userEmailConfigurationInterface);
        jtemp1 = EntryData_getInstance();
        timeCreatedNode = DomSearchHelper_getNode(jtemp1.TIMECREATED, childNodeList);
        timeCreatedView = (TimeCreatedView { }).jinit_TimeCreatedView_1_Node(timeCreatedNode);
        ((void (*)(void *, void *))JR_method(this.userConfigurationInterface, "setTimeCreated"))(this.userConfigurationInterface, timeCreatedView.getTimeCreated());
        jtemp2 = EntryData_getInstance();
        timeLastModifiedNode = DomSearchHelper_getNode(jtemp2.LASTMODIFIED, childNodeList);
        timeLastModifiedView = (TimeLastModifiedView { }).jinit_TimeLastModifiedView_1_Node(timeLastModifiedNode);
        ((void (*)(void *, void *))JR_method(this.userConfigurationInterface, "setTimeLastModified"))(this.userConfigurationInterface, timeLastModifiedView.getTimeLastModified());
      }
      return this;
   }
   UserConfigurationView jinit_UserConfigurationView_1_UserConfigurationInterface(JObject userConfigurationInterface)
   {
      jinit_JObject_0();
      {
        this.userConfigurationInterface = userConfigurationInterface;
      }
      return this;
   }
   virtual JObject getUserConfigurationInterface()
   {
        return this.userConfigurationInterface;
   }
   virtual Node toXmlNode(Document document)
   {
        Node node;
        UserEmailConfigurationView userEmailConfigurationView;
        TimeCreatedView timeCreatedView;
        TimeLastModifiedView timeLastModifiedView;
        node = document.createElement((UserConfigurationData_jclinit(), UserConfigurationData_NAME));
        userEmailConfigurationView = (UserEmailConfigurationView { }).jinit_UserEmailConfigurationView_1_UserEmailConfigurationInterface(((JObject)((void * (*)(void *))JR_method(this.userConfigurationInterface, "getUserEmailConfigurationInterface"))(this.userConfigurationInterface)));
        node.appendChild(userEmailConfigurationView.toXmlNode(document));
        timeCreatedView = (TimeCreatedView { }).jinit_TimeCreatedView_1_TimeCreated(((TimeCreated)((void * (*)(void *))JR_method(this.userConfigurationInterface, "getTimeCreated"))(this.userConfigurationInterface)));
        node.appendChild(timeCreatedView.toXmlNode(document));
        timeLastModifiedView = (TimeLastModifiedView { }).jinit_TimeLastModifiedView_1_TimeLastModified(((TimeLastModified)((void * (*)(void *))JR_method(this.userConfigurationInterface, "getTimeLastModified"))(this.userConfigurationInterface)));
        node.appendChild(timeLastModifiedView.toXmlNode(document));
        return node;
   }
};


void UserConfigurationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


