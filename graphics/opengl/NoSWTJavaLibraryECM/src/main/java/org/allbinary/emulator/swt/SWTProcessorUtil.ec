/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.emulator.swt
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SWTProcessor"

public class SWTProcessorUtil : JObject
{
public:
   SWTProcessor swtProcessor;

   void jfields_SWTProcessorUtil()
   {
    this.swtProcessor = SWTProcessor_getInstance();
   }

   SWTProcessorUtil jinit_SWTProcessorUtil_0()
   {
      jinit_JObject_0();
      jfields_SWTProcessorUtil();
      return this;
   }
};

SWTProcessorUtil SWTProcessorUtil_instance;

void SWTProcessorUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SWTProcessorUtil_instance = (SWTProcessorUtil { }).jinit_SWTProcessorUtil_0();
}

SWTProcessorUtil SWTProcessorUtil_getInstance()
{
        return (SWTProcessorUtil_jclinit(), SWTProcessorUtil_instance);
}


