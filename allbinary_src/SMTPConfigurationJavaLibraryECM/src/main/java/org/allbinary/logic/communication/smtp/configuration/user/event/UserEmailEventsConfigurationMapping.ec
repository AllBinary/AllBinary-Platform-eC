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
import "TableMappingInterface"
import "UserEmailEventsConfigurationInterface"
import "StdUtil"
import "HashMap"
import "UserEmailEventsConfigurationData"
import "BasicArrayListD"
import "BasicArrayList"

public class UserEmailEventsConfigurationMapping : JObject
{
public:
   JObject userEmailEventsConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }
   UserEmailEventsConfigurationMapping jinit_UserEmailEventsConfigurationMapping_1(JObject userEmailEventsConfigurationInterface)
   {
      jinit_JObject_0();
      {
        this.userEmailEventsConfigurationInterface = userEmailEventsConfigurationInterface;
      }
      return this;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp1;
        HashMap hashMap;
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        return hashMap;
   }
   virtual JObject getKey()
   {
        return (UserEmailEventsConfigurationData_jclinit(), UserEmailEventsConfigurationData_NAME);
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        return vector;
   }
};


void UserEmailEventsConfigurationMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


