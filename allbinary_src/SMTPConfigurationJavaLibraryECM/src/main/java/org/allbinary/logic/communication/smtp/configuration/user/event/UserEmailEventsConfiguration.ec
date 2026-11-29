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
import "UserEmailEventsConfigurationInterface"
import "LogUtil"
import "CommonStrings"
import "HashMap"
import "StdUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "UserEmailEventConfigurationInterface"
import "UserEmailEventListenerFactory"
import "UserEmailEventListenerInterface"
import "AbeClientInformationInterface"
import "UserEmailEventNameData"
import "UserInterface"

public class UserEmailEventsConfiguration : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   HashMap emailEventHashMap;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UserEmailEventsConfigurationInterface") || JObject::jimplements(jname);
   }

   void jfields_UserEmailEventsConfiguration()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   UserEmailEventsConfiguration jinit_UserEmailEventsConfiguration_0()
   {
      jinit_JObject_0();
      jfields_UserEmailEventsConfiguration();
      {
        this.init();
      }
      return this;
   }
   UserEmailEventsConfiguration jinit_UserEmailEventsConfiguration_1(HashMap hashMap)
   {
      jinit_JObject_0();
      jfields_UserEmailEventsConfiguration();
      {
        this.init();
      }
      return this;
   }
   void init()
   {
      StdUtil jtemp1;
      LogConfigTypeFactory jtemp2;
        jtemp1 = StdUtil_getInstance();
        this.emailEventHashMap = jtemp1.createHashMap();
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.EMAILLOGGING)) {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, JR_lit(" Constructor"));
        }
   }
   virtual HashMap getEventConfigurationHashMap()
   {
        return this.emailEventHashMap;
   }
   virtual void addUserEmailEventConfiguration(JObject userEmailEventConfigurationInterface)
   {
      LogConfigTypeFactory jtemp3;
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.EMAILLOGGING)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Adding: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(userEmailEventConfigurationInterface, "log"))(userEmailEventConfigurationInterface)))), this, JR_lit("addUserEmailEventConfiguration"));
        }
        this.emailEventHashMap.put(((JString)((void * (*)(void *))JR_method(userEmailEventConfigurationInterface, "getName"))(userEmailEventConfigurationInterface)), userEmailEventConfigurationInterface);
   }
   virtual JObject getEventListener(JObject abeClientInformation, UserEmailEventNameData userEmailEventNameData, JObject userInterface)
   {
        JObject userEmailEventConfigurationInterface;
        userEmailEventConfigurationInterface = ((JObject)(this.emailEventHashMap.get_(userEmailEventNameData.toString())));
        return UserEmailEventListenerFactory_getInstance3(abeClientInformation, userEmailEventConfigurationInterface, userInterface);
   }
};


void UserEmailEventsConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


