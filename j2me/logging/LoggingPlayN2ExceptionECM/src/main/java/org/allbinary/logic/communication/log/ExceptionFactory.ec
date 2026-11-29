/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.logic.communication.log
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ExceptionFactory : JObject
{
public:

   ExceptionFactory jinit_ExceptionFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void ExceptionFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Throwable ExceptionFactory_createThrowable(JString message)
{
        return (Throwable { }).jinit_Throwable_1(message);
}


