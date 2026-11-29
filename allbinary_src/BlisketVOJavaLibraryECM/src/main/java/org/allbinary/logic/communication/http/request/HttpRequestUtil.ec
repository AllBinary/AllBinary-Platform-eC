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
import "AbPathData"

public class HttpRequestUtil : JObject
{
public:
   HttpRequestUtil jinit_HttpRequestUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual int getLastSeparatorIndex(JString requestPath)
   {
      AbPathData jtemp1;
        int beginIndex;
        jtemp1 = AbPathData_getInstance();
        beginIndex = requestPath.lastIndexOf_1(jtemp1.SEPARATOR);
        if (beginIndex < 0) {
            beginIndex = requestPath.lastIndexOf_1(JR_lit("\\"));
        }
        return beginIndex;
   }
   virtual JString generateFileName(JString requestPath)
   {
        int beginIndex;
        beginIndex = this.getLastSeparatorIndex(requestPath);
        if (beginIndex < 0) {
            return requestPath;
        } else {
            return requestPath.substring_1(beginIndex + 1);
        }
   }
};

HttpRequestUtil HttpRequestUtil_instance;

void HttpRequestUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HttpRequestUtil_instance = (HttpRequestUtil { }).jinit_HttpRequestUtil_0();
}

HttpRequestUtil HttpRequestUtil_getInstance()
{
        return (HttpRequestUtil_jclinit(), HttpRequestUtil_instance);
}


