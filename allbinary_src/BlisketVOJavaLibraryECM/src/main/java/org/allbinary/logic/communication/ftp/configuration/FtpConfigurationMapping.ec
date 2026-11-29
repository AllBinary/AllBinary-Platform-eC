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
// package org.allbinary.logic.communication.ftp.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TableMappingInterface"
import "FtpConfigurationInterface"
import "StdUtil"
import "HashMap"
import "FtpConfigurationData"
import "BasicArrayListD"
import "BasicArrayList"

public class FtpConfigurationMapping : JObject
{
public:
   JObject ftpConfigurationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }
   FtpConfigurationMapping jinit_FtpConfigurationMapping_1(JObject ftpConfigurationInterface)
   {
      jinit_JObject_0();
      {
        this.ftpConfigurationInterface = ftpConfigurationInterface;
      }
      return this;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp1;
        HashMap hashMap;
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        hashMap.put((FtpConfigurationData_jclinit(), FtpConfigurationData_SERVER), ((JString)((void * (*)(void *))JR_method(this.ftpConfigurationInterface, "getServer"))(this.ftpConfigurationInterface)));
        hashMap.put((FtpConfigurationData_jclinit(), FtpConfigurationData_USERNAME), ((JString)((void * (*)(void *))JR_method(this.ftpConfigurationInterface, "getUserName"))(this.ftpConfigurationInterface)));
        hashMap.put((FtpConfigurationData_jclinit(), FtpConfigurationData_PASSWORD), ((JString)((void * (*)(void *))JR_method(this.ftpConfigurationInterface, "getPassword"))(this.ftpConfigurationInterface)));
        hashMap.put((FtpConfigurationData_jclinit(), FtpConfigurationData_PATH), ((JString)((void * (*)(void *))JR_method(this.ftpConfigurationInterface, "getPath"))(this.ftpConfigurationInterface)));
        return hashMap;
   }
   virtual JObject getKey()
   {
        return (FtpConfigurationData_jclinit(), FtpConfigurationData_NAME);
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList vector;
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        vector.add(((JString)((void * (*)(void *))JR_method(this.ftpConfigurationInterface, "getServer"))(this.ftpConfigurationInterface)));
        vector.add(((JString)((void * (*)(void *))JR_method(this.ftpConfigurationInterface, "getUserName"))(this.ftpConfigurationInterface)));
        vector.add(((JString)((void * (*)(void *))JR_method(this.ftpConfigurationInterface, "getPassword"))(this.ftpConfigurationInterface)));
        vector.add(((JString)((void * (*)(void *))JR_method(this.ftpConfigurationInterface, "getPath"))(this.ftpConfigurationInterface)));
        return vector;
   }
};


void FtpConfigurationMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


