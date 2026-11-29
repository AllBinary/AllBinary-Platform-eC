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
import "UserConfigurationInterface"
import "UserEmailConfigurationInterface"
import "TimeCreated"
import "TimeLastModified"
import "UserEmailConfiguration"
import "EntryData"
import "HashMap"

public class UserConfiguration : JObject
{
public:
   JObject userEmailConfigurationInterface;
   TimeCreated timeCreated;
   TimeLastModified timeLastModified;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UserConfigurationInterface") || JObject::jimplements(jname);
   }
   UserConfiguration jinit_UserConfiguration_0()
   {
      jinit_JObject_0();
      {
        this.userEmailConfigurationInterface = ((JObject)((UserEmailConfiguration { }).jinit_UserEmailConfiguration_0()));
        this.timeCreated = (TimeCreated { }).jinit_TimeCreated_1_long(0);
        this.timeLastModified = (TimeLastModified { }).jinit_TimeLastModified_1_long(0);
      }
      return this;
   }
   UserConfiguration jinit_UserConfiguration_1(HashMap hashMap)
   {
      EntryData jtemp1;
      EntryData jtemp2;
      jinit_JObject_0();
      {
        this.userEmailConfigurationInterface = ((JObject)((UserEmailConfiguration { }).jinit_UserEmailConfiguration_1(hashMap)));
        jtemp1 = EntryData_getInstance();
        this.timeCreated = (TimeCreated { }).jinit_TimeCreated_1_String(((JString)(hashMap.get_(jtemp1.TIMECREATED))));
        jtemp2 = EntryData_getInstance();
        this.timeLastModified = (TimeLastModified { }).jinit_TimeLastModified_1_String(((JString)(hashMap.get_(jtemp2.LASTMODIFIED))));
      }
      return this;
   }
   virtual JObject getUserEmailConfigurationInterface()
   {
        return this.userEmailConfigurationInterface;
   }
   virtual void setUserEmailConfigurationInterface(JObject userEmailConfigurationInterface)
   {
        this.userEmailConfigurationInterface = userEmailConfigurationInterface;
   }
   virtual TimeCreated getTimeCreated()
   {
        return this.timeCreated;
   }
   virtual TimeLastModified getTimeLastModified()
   {
        return this.timeLastModified;
   }
   virtual void setTimeCreated(TimeCreated timeCreated)
   {
        this.timeCreated = timeCreated;
   }
   virtual void setTimeLastModified(TimeLastModified timeLastModified)
   {
        this.timeLastModified = timeLastModified;
   }
};


void UserConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


