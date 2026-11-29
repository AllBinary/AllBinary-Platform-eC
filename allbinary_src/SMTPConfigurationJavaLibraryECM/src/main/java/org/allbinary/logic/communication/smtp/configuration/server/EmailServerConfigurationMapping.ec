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
// package org.allbinary.logic.communication.smtp.configuration.server
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TableMappingInterface"
import "EmailServerConfigurationInterface"
import "StdUtil"
import "HashMap"
import "EmailServerConfigurationData"
import "BasicArrayListD"
import "BasicArrayList"

public class EmailServerConfigurationMapping : JObject
{
public:
   JObject emailServerConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }
   EmailServerConfigurationMapping jinit_EmailServerConfigurationMapping_1(JObject emailServerConfigurationInterface)
   {
      jinit_JObject_0();
      {
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
      }
      return this;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp1;
        HashMap hashMap;
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        hashMap.put((EmailServerConfigurationData_jclinit(), EmailServerConfigurationData_SERVER), ((JString)((void * (*)(void *))JR_method(this.emailServerConfigurationInterface, "getSmtpServer"))(this.emailServerConfigurationInterface)));
        hashMap.put((EmailServerConfigurationData_jclinit(), EmailServerConfigurationData_ACCOUNT), ((JString)((void * (*)(void *))JR_method(this.emailServerConfigurationInterface, "getAccountName"))(this.emailServerConfigurationInterface)));
        hashMap.put((EmailServerConfigurationData_jclinit(), EmailServerConfigurationData_PASSWORD), ((JString)((void * (*)(void *))JR_method(this.emailServerConfigurationInterface, "getPassword"))(this.emailServerConfigurationInterface)));
        return hashMap;
   }
   virtual JObject getKey()
   {
        return (EmailServerConfigurationData_jclinit(), EmailServerConfigurationData_NAME);
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        vector.add(((JString)((void * (*)(void *))JR_method(this.emailServerConfigurationInterface, "getSmtpServer"))(this.emailServerConfigurationInterface)));
        return vector;
   }
};


void EmailServerConfigurationMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


