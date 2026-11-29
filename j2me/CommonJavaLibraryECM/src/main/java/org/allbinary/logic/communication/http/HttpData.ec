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
// package org.allbinary.logic.communication.http
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonSeps"

public class HttpData : JObject
{
public:
   JString EQUALS;
   JString PARAM_SEP;
   JString URL_PARAM_SEP;
   JString URL_LABEL;

   void jfields_HttpData()
   {
    this.URL_LABEL = JR_lit("Url: ");
   }
   HttpData jinit_HttpData_0()
   {
      jinit_JObject_0();
      jfields_HttpData();
      {
        CommonSeps commonSeps;
        commonSeps = CommonSeps_getInstance();
        this.EQUALS = commonSeps.EQUALS;
        this.PARAM_SEP = commonSeps.AMPERSAND;
        this.URL_PARAM_SEP = commonSeps.QUESTION;
      }
      return this;
   }
};

HttpData HttpData_instance;

void HttpData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HttpData_instance = (HttpData { }).jinit_HttpData_0();
}

HttpData HttpData_getInstance()
{
        return (HttpData_jclinit(), HttpData_instance);
}


