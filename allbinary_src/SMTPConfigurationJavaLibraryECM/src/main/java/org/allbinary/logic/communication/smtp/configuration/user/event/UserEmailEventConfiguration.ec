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
import "UserEmailEventConfigurationInterface"
import "LogUtil"
import "StringUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "UserEmailEventConfigurationData"
import "HashMap"

public class UserEmailEventConfiguration : JObject
{
public:
   LogUtil logUtil;
   JString name;
   JString eventListenerClassPath;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UserEmailEventConfigurationInterface") || JObject::jimplements(jname);
   }

   void jfields_UserEmailEventConfiguration()
   {
    this.logUtil = LogUtil_getInstance();
   }
   UserEmailEventConfiguration jinit_UserEmailEventConfiguration_0()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
      LogConfigTypeFactory jtemp3;
      jinit_JObject_0();
      jfields_UserEmailEventConfiguration();
      {
        jtemp1 = StringUtil_getInstance();
        this.setName(jtemp1.EMPTY_STRING);
        jtemp2 = StringUtil_getInstance();
        this.setEventListenerClassPath(jtemp2.EMPTY_STRING);
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.EMAILLOGGING)) {
            this.logUtil.putF(JR_lit("New"), this, JR_lit(" Constructor"));
        }
      }
      return this;
   }
   UserEmailEventConfiguration jinit_UserEmailEventConfiguration_1(HashMap hashMap)
   {
      LogConfigTypeFactory jtemp4;
      jinit_JObject_0();
      jfields_UserEmailEventConfiguration();
      {
        this.setName(((JString)(hashMap.get_((UserEmailEventConfigurationData_jclinit(), UserEmailEventConfigurationData_NAME)))));
        this.setEventListenerClassPath(((JString)(hashMap.get_((UserEmailEventConfigurationData_jclinit(), UserEmailEventConfigurationData_LISTENER_CLASSPATH)))));
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.EMAILLOGGING)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Log: ")), JR_ofObject(this.log())), this, JR_lit(" Constructor"));
        }
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual JString getEventListenerClassPath()
   {
        return this.eventListenerClassPath;
   }
   virtual void setEventListenerClassPath(JString eventListenerClassPath)
   {
        this.eventListenerClassPath = eventListenerClassPath;
   }
   virtual JString log()
   {
        return JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("\nUser Email Event Log Info:")), JR_ofString(JR_lit("\nName: ")))), JR_ofString(this.getName()))), JR_ofString(JR_lit("\nEventListenerClassPath: ")))), JR_ofObject(this.getEventListenerClassPath()));
   }
};


void UserEmailEventConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


