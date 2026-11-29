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
import "FtpConfigurationInterface"
import "FtpConfigurationData"
import "HashMap"

public class FtpConfiguration : JObject
{
public:
   JString ftpServer;
   JString ftpPath;
   JString ftpUserName;
   JString ftpPassword;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "FtpConfigurationInterface") || JObject::jimplements(jname);
   }
   FtpConfiguration jinit_FtpConfiguration_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   FtpConfiguration jinit_FtpConfiguration_1(HashMap hashMap)
   {
      jinit_JObject_0();
      {
        this.ftpServer = ((JString)(hashMap.get_((FtpConfigurationData_jclinit(), FtpConfigurationData_SERVER))));
        this.ftpPath = ((JString)(hashMap.get_((FtpConfigurationData_jclinit(), FtpConfigurationData_PATH))));
        this.ftpUserName = ((JString)(hashMap.get_((FtpConfigurationData_jclinit(), FtpConfigurationData_USERNAME))));
        this.ftpPassword = ((JString)(hashMap.get_((FtpConfigurationData_jclinit(), FtpConfigurationData_PASSWORD))));
      }
      return this;
   }
   virtual JString getServer()
   {
        return this.ftpServer;
   }
   virtual JString getPath()
   {
        return this.ftpPath;
   }
   virtual JString getUserName()
   {
        return this.ftpUserName;
   }
   virtual JString getPassword()
   {
        return this.ftpPassword;
   }
   virtual void setServer(JString value)
   {
        this.ftpServer = value;
   }
   virtual void setPath(JString value)
   {
        this.ftpPath = value;
   }
   virtual void setUserName(JString value)
   {
        this.ftpUserName = value;
   }
   virtual void setPassword(JString value)
   {
        this.ftpPassword = value;
   }
};


void FtpConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


