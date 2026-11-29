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
// package org.allbinary.logic.io.path
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbPath"

public class AbPathUtil : JObject
{
public:
   AbPath NO_ABPATH;

   void jfields_AbPathUtil()
   {
    this.NO_ABPATH = AbPath_createAbPath();
   }

   AbPathUtil jinit_AbPathUtil_0()
   {
      jinit_JObject_0();
      jfields_AbPathUtil();
      return this;
   }
};

AbPathUtil AbPathUtil_instance;

void AbPathUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbPathUtil_instance = (AbPathUtil { }).jinit_AbPathUtil_0();
}

AbPathUtil AbPathUtil_getInstance()
{
        return (AbPathUtil_jclinit(), AbPathUtil_instance);
}


