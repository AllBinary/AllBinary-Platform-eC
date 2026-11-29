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
// package org.allbinary.logic.communication.http.request
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class AbeHttpRequestInfoData : JObject
{
public:
   JString HTTP_USER_AGENT;
   JString REMOTE_ADDRESS;
   JString REMOTE_HOST;
   JString REMOTE_HOST_BY_ADDRESS;
   JString REMOTE_PORT;
   JString REQUEST_FILE_PATH;

   void jfields_AbeHttpRequestInfoData()
   {
    this.HTTP_USER_AGENT = JR_lit("HTTP_USER_AGENT");
    this.REMOTE_ADDRESS = JR_lit("REMOTE_ADDRESS");
    this.REMOTE_HOST = JR_lit("REMOTE_HOST");
    this.REMOTE_HOST_BY_ADDRESS = JR_lit("REMOTE_HOST_BY_ADDRESS");
    this.REMOTE_PORT = JR_lit("REMOTE_PORT");
    this.REQUEST_FILE_PATH = JR_lit("REQUEST_FILE_PATH");
   }
   AbeHttpRequestInfoData jinit_AbeHttpRequestInfoData_0()
   {
      jinit_JObject_0();
      jfields_AbeHttpRequestInfoData();
      {
      }
      return this;
   }
};

AbeHttpRequestInfoData AbeHttpRequestInfoData_instance;

void AbeHttpRequestInfoData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbeHttpRequestInfoData_instance = (AbeHttpRequestInfoData { }).jinit_AbeHttpRequestInfoData_0();
}

AbeHttpRequestInfoData AbeHttpRequestInfoData_getInstance()
{
        return (AbeHttpRequestInfoData_jclinit(), AbeHttpRequestInfoData_instance);
}


