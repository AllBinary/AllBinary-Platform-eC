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

public class FtpConfigurationData : JObject
{
public:
   FtpConfigurationData jinit_FtpConfigurationData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString FtpConfigurationData_NAME;
JString FtpConfigurationData_SERVER;
JString FtpConfigurationData_PATH;
JString FtpConfigurationData_USERNAME;
JString FtpConfigurationData_PASSWORD;

void FtpConfigurationData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FtpConfigurationData_NAME = JR_lit("FTP_NAME");
   
   FtpConfigurationData_SERVER = JR_lit("FTP_SERVER");
   
   FtpConfigurationData_PATH = JR_lit("FTP_PATH");
   
   FtpConfigurationData_USERNAME = JR_lit("FTP_USERNAME");
   
   FtpConfigurationData_PASSWORD = JR_lit("FTP_PASSWORD");
}


