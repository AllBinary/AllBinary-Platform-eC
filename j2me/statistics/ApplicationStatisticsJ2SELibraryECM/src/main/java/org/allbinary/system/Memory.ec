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
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Memory: Free: "));
        
        stringBuffer.appendlong(Runtime_getRuntime().freeMemory());
        stringBuffer.append(JR_lit(" Max: "));
        
        stringBuffer.appendlong(Runtime_getRuntime().maxMemory());
        stringBuffer.append(JR_lit(" Total: "));
        
        stringBuffer.appendlong(Runtime_getRuntime().totalMemory());
        return stringBuffer.toString();
}


