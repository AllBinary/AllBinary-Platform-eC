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
import "UserEmailConfigurationInterface"
import "LogUtil"
import "CommonStrings"
import "UserEmailEventsConfigurationInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "UserEmailEventsConfiguration"
import "HashMap"

public class UserEmailConfiguration : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject userEmailEventsConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UserEmailConfigurationInterface") || JObject::jimplements(jname);
   }

   void jfields_UserEmailConfiguration()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   UserEmailConfiguration jinit_UserEmailConfiguration_0()
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_UserEmailConfiguration();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.EMAILLOGGING)) {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        this.setUserEmailEventsConfigurationInterface((UserEmailEventsConfiguration { }).jinit_UserEmailEventsConfiguration_0());
      }
      return this;
   }
   UserEmailConfiguration jinit_UserEmailConfiguration_1(HashMap hashMap)
   {
      LogConfigTypeFactory jtemp2;
      jinit_JObject_0();
      jfields_UserEmailConfiguration();
      {
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.EMAILLOGGING)) {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        this.setUserEmailEventsConfigurationInterface((UserEmailEventsConfiguration { }).jinit_UserEmailEventsConfiguration_1(hashMap));
      }
      return this;
   }
   virtual JObject getUserEmailEventsConfigurationInterface()
   {
        return this.userEmailEventsConfigurationInterface;
   }
   virtual void setUserEmailEventsConfigurationInterface(JObject userEmailEventsConfigurationInterface)
   {
        this.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface;
   }
};


void UserEmailConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


