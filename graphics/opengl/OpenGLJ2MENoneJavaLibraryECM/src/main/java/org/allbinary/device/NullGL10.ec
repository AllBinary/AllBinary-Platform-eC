/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.device
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GL10"

public class NullGL10 : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GL10") || !strcmp(jname, "GL") || JObject::jimplements(jname);
   }

   NullGL10 jinit_NullGL10_0()
   {
      jinit_JObject_0();
      return this;
   }
};

NullGL10 NullGL10_NULL_GL10;

void NullGL10_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullGL10_NULL_GL10 = (NullGL10 { }).jinit_NullGL10_0();
}


