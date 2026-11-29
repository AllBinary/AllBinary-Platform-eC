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

public class RequestData : JObject
{
public:
   RequestData jinit_RequestData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString RequestData_REQUEST;
JString RequestData_PARAMETER;
JString RequestData_VIEWS;
JString RequestData_VISITORS;

void RequestData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RequestData_REQUEST = JR_lit("REQUESTDATA_REQUEST");
   
   RequestData_PARAMETER = JR_lit("REQUESTDATA_PARAMETER");
   
   RequestData_VIEWS = JR_lit("REQUESTDATA_VIEWS");
   
   RequestData_VISITORS = JR_lit("REQUESTDATA_VISITORS");
}


