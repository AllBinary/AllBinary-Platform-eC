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
// package org.allbinary.logic.system.os
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

//NoPlatform
public class SystemProperties : JObject
{
public:
   SystemProperties jinit_SystemProperties_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JString getName()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString getArch()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString getVersion()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString getUserHomePath()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

SystemProperties SystemProperties_instance;

void SystemProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SystemProperties_instance = (SystemProperties { }).jinit_SystemProperties_0();
}

SystemProperties SystemProperties_getInstance()
{
        return (SystemProperties_jclinit(), SystemProperties_instance);
}


