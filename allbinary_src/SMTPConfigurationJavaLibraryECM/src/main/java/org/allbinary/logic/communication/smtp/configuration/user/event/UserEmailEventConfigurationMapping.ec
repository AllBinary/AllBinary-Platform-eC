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
import "UserEmailEventConfigurationInterface"
import "StdUtil"
import "HashMap"
import "UserEmailEventConfigurationData"
import "BasicArrayListD"
import "BasicArrayList"

public class UserEmailEventConfigurationMapping : JObject
{
public:
   JObject userEmailEventConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }
   UserEmailEventConfigurationMapping jinit_UserEmailEventConfigurationMapping_1(JObject userEmailEventConfigurationInterface)
   {
      jinit_JObject_0();
      {
        this.userEmailEventConfigurationInterface = userEmailEventConfigurationInterface;
      }
      return this;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp1;
        HashMap hashMap;
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        hashMap.put((UserEmailEventConfigurationData_jclinit(), UserEmailEventConfigurationData_NAME), ((JString)((void * (*)(void *))JR_method(this.userEmailEventConfigurationInterface, "getName"))(this.userEmailEventConfigurationInterface)));
        hashMap.put((UserEmailEventConfigurationData_jclinit(), UserEmailEventConfigurationData_LISTENER_CLASSPATH), ((JString)((void * (*)(void *))JR_method(this.userEmailEventConfigurationInterface, "getEventListenerClassPath"))(this.userEmailEventConfigurationInterface)));
        return hashMap;
   }
   virtual JObject getKey()
   {
        return (UserEmailEventConfigurationData_jclinit(), UserEmailEventConfigurationData_NAME);
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        vector.add(((JString)((void * (*)(void *))JR_method(this.userEmailEventConfigurationInterface, "getName"))(this.userEmailEventConfigurationInterface)));
        vector.add(((JString)((void * (*)(void *))JR_method(this.userEmailEventConfigurationInterface, "getEventListenerClassPath"))(this.userEmailEventConfigurationInterface)));
        return vector;
   }
};


void UserEmailEventConfigurationMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


