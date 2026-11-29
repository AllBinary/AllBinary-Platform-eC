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
// package org.allbinary.business.error
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ErrorData : JObject
{
public:
   JString NAME;
   JString TEXT;

   void jfields_ErrorData()
   {
    this.NAME = JR_lit("ERROR_NAME");
    this.TEXT = JR_lit("ERROR_TEXT");
   }
   ErrorData jinit_ErrorData_0()
   {
      jinit_JObject_0();
      jfields_ErrorData();
      {
      }
      return this;
   }
};

ErrorData ErrorData_instance;

void ErrorData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ErrorData_instance = (ErrorData { }).jinit_ErrorData_0();
}

ErrorData ErrorData_getInstance()
{
        return (ErrorData_jclinit(), ErrorData_instance);
}


