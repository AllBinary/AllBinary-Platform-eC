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
import "LogUtil"
import "CommonStrings"
import "UserEmailEventsConfigurationInterface"
import "UserEmailEventsConfiguration"
import "NodeList"
import "DomSearchHelper"
import "UserEmailEventConfigurationData"
import "BasicArrayList"
import "Node"
import "UserEmailEventConfigurationView"
import "UserEmailEventsConfigurationMapping"
import "UserEmailEventsConfigurationData"
import "HashMap"
import "Set"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "UserEmailEventConfigurationInterface"
import "Document"

public class UserEmailEventsConfigurationView : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject userEmailEventsConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_UserEmailEventsConfigurationView()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   UserEmailEventsConfigurationView jinit_UserEmailEventsConfigurationView_1_Node(Node node)
   {
      jinit_JObject_0();
      jfields_UserEmailEventsConfigurationView();
      {
        NodeList childNodeList;
        BasicArrayList emailEventConfigurationNodeVector;
        int size;
        this.userEmailEventsConfigurationInterface = ((JObject)((UserEmailEventsConfiguration { }).jinit_UserEmailEventsConfiguration_0()));
        childNodeList = node.getChildNodes();
        emailEventConfigurationNodeVector = DomSearchHelper_getAllNodesNoThrow((UserEmailEventConfigurationData_jclinit(), UserEmailEventConfigurationData_NAME), childNodeList);
        size = emailEventConfigurationNodeVector.size();
        { int index; for (index = 0; index < size; index++) {
            Node userEmailConfigurationNode;
            UserEmailEventConfigurationView userEmailEventConfigurationView;
            userEmailConfigurationNode = ((Node)(emailEventConfigurationNodeVector.get_(index)));
            userEmailEventConfigurationView = (UserEmailEventConfigurationView { }).jinit_UserEmailEventConfigurationView_1_Node(userEmailConfigurationNode);
            ((void (*)(void *, void *))JR_method(this.userEmailEventsConfigurationInterface, "addUserEmailEventConfiguration"))(this.userEmailEventsConfigurationInterface, userEmailEventConfigurationView.getUserEmailEventConfigurationInterface());
        } }
      }
      return this;
   }
   UserEmailEventsConfigurationView jinit_UserEmailEventsConfigurationView_1_UserEmailEventsConfigurationInterface(JObject userEmailEventsConfigurationInterface)
   {
      jinit_JObject_0();
      jfields_UserEmailEventsConfigurationView();
      {
        this.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface;
      }
      return this;
   }
   virtual JObject getUserEmailEventsConfigurationInterface()
   {
        return this.userEmailEventsConfigurationInterface;
   }
   virtual Node toXmlNode(Document document)
   {
      JObject jtemp1;
      LogConfigTypeFactory jtemp2;
        UserEmailEventsConfigurationMapping userEmailConfigurationMapping;
        Node node;
        HashMap emailEventHashMap;
        JObject set_;
        JObject * eventNameArray;
        int size;
        userEmailConfigurationMapping = (UserEmailEventsConfigurationMapping { }).jinit_UserEmailEventsConfigurationMapping_1(this.userEmailEventsConfigurationInterface);
        node = document.createElement((UserEmailEventsConfigurationData_jclinit(), UserEmailEventsConfigurationData_NAME));
        jtemp1 = this.getUserEmailEventsConfigurationInterface();
        emailEventHashMap = ((HashMap)((void * (*)(void *))JR_method(jtemp1, "getEventConfigurationHashMap"))(jtemp1));
        set_ = emailEventHashMap.keySet();
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.EMAILLOGGING)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Number Of Email Events Specified in file: ")), JR_ofInt(((int (*)(void *))JR_method(set_, "size"))(set_))), this, this.commonStrings.CONSTRUCTOR);
        }
        eventNameArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
        size = JR_len(eventNameArray);
        { int index; for (index = 0; index < size; index++) {
            JString eventName;
            JObject userEmailEventsConfigurationInterface;
            UserEmailEventConfigurationView userEmailEventConfigurationView;
            eventName = ((JString)(eventNameArray[index]));
            userEmailEventsConfigurationInterface = ((JObject)(emailEventHashMap.get_(eventName)));
            userEmailEventConfigurationView = (UserEmailEventConfigurationView { }).jinit_UserEmailEventConfigurationView_1_UserEmailEventConfigurationInterface(userEmailEventsConfigurationInterface);
            node.appendChild(userEmailEventConfigurationView.toXmlNode(document));
        } }
        return node;
   }
};


void UserEmailEventsConfigurationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


