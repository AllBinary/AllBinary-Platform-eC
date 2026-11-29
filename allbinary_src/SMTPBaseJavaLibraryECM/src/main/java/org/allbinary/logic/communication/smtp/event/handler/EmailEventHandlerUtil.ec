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
// package org.allbinary.logic.communication.smtp.event.handler
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "UserEmailEventHandler"
import "LogUserEmailEventListenerModule"
import "UserInterface"
import "BasicArrayList"
import "AbeClientInformationInterface"
import "UserEmailEventNameData"
import "UserConfigurationInterface"
import "UserEmailConfigurationInterface"
import "UserEmailEventsConfigurationInterface"
import "UserEmailEventListenerInterface"
import "BasicArrayListD"

public class EmailEventHandlerUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_EmailEventHandlerUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   EmailEventHandlerUtil jinit_EmailEventHandlerUtil_0()
   {
      jinit_JObject_0();
      jfields_EmailEventHandlerUtil();
      {
      }
      return this;
   }
   virtual UserEmailEventHandler getEventHandler(JObject abeClientInformation, UserEmailEventNameData userEmailEventNameData, BasicArrayList userVector)
   {
      LogConfigTypeFactory jtemp1;
        UserEmailEventHandler userEmailEventHandler;
        int size;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.EMAILLOGGING)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Returning UserEmailEventHandler for "));
            stringBuffer.appendint(userVector.size());
            stringBuffer.append(JR_lit(" users."));
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("getEventHandler"));
        }
        userEmailEventHandler = (UserEmailEventHandler { }).jinit_UserEmailEventHandler_0();
        userEmailEventHandler.addListener_1_UserEmailEventListenerInterface((LogUserEmailEventListenerModule { }).jinit_LogUserEmailEventListenerModule_0());
        size = userVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject userInterface;
            BasicArrayList vector;
            userInterface = ((JObject)(userVector.get_(index)));
            vector = EmailEventHandlerUtil_getUserEmailEventListenerVector(abeClientInformation, userEmailEventNameData, userInterface);
            userEmailEventHandler.addListener_1_BasicArrayList(vector);
        } }
        return userEmailEventHandler;
   }
};

EmailEventHandlerUtil EmailEventHandlerUtil_instance;

void EmailEventHandlerUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   EmailEventHandlerUtil_instance = (EmailEventHandlerUtil { }).jinit_EmailEventHandlerUtil_0();
}

EmailEventHandlerUtil EmailEventHandlerUtil_getInstance()
{
        return (EmailEventHandlerUtil_jclinit(), EmailEventHandlerUtil_instance);
}

BasicArrayList EmailEventHandlerUtil_getUserEmailEventListenerVector(JObject abeClientInformation, UserEmailEventNameData userEmailEventNameData, JObject userInterface)
{
        JObject userConfigurationInterface;
        JObject userEmailConfigurationInterface;
        JObject userEmailEventsConfigurationInterface;
        JObject userEmailEventListenerInterface;
        BasicArrayList vector;
        userConfigurationInterface = ((JObject)((void * (*)(void *))JR_method(userInterface, "getUserConfigurationInterface"))(userInterface));
        userEmailConfigurationInterface = ((JObject)((void * (*)(void *))JR_method(userConfigurationInterface, "getUserEmailConfigurationInterface"))(userConfigurationInterface));
        userEmailEventsConfigurationInterface = ((JObject)((void * (*)(void *))JR_method(userEmailConfigurationInterface, "getUserEmailEventsConfigurationInterface"))(userEmailConfigurationInterface));
        userEmailEventListenerInterface = ((JObject)((void * (*)(void *, void *, void *, void *))JR_method(userEmailEventsConfigurationInterface, "getEventListener"))(userEmailEventsConfigurationInterface, abeClientInformation, userEmailEventNameData, userInterface));
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        vector.add(userEmailEventListenerInterface);
        return vector;
}


