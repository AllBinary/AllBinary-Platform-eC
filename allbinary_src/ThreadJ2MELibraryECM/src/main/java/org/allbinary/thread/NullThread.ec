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
// package org.allbinary.thread
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class NullThread : JObject
{
public:

   NullThread jinit_NullThread_0()
   {
      jinit_JObject_0();
      return this;
   }
};

Thread NullThread_NULL_THREAD;

void NullThread_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullThread_NULL_THREAD = (Thread { }).jinit_Thread_0();
}


