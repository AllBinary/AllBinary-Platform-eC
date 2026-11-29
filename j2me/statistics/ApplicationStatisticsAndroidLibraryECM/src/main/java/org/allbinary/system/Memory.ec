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
// package org.allbinary.system
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"

//ActualPlatform
public class Memory : JObject
{
public:

   Memory jinit_Memory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void Memory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString Memory_getInfo()
{
        StringMaker stringBuffer;
        int64 maxUtilizedMemoryAvailable;
        int64 memoryUsed;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        
        maxUtilizedMemoryAvailable = Runtime_getRuntime().maxMemory();
        
        memoryUsed = Runtime_getRuntime().totalMemory();
        stringBuffer.append(JR_lit("APK Memory: Available: "));
        stringBuffer.appendlong(maxUtilizedMemoryAvailable);
        stringBuffer.append(JR_lit("/"));
        
        stringBuffer.appendlong(Runtime_getRuntime().maxMemory());
        stringBuffer.append(JR_lit(" Used: "));
        stringBuffer.appendlong(memoryUsed);
        stringBuffer.append(JR_lit(" Free: "));
        stringBuffer.appendlong(maxUtilizedMemoryAvailable - memoryUsed);
        stringBuffer.append(JR_lit("/"));
        
        stringBuffer.appendlong(Runtime_getRuntime().maxMemory() - memoryUsed);
        return stringBuffer.toString();
}


