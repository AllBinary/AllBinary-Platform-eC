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

//ActualPlatform
public class SystemProperties : JObject
{
public:
   JString OS_NAME;
   JString OS_ARCH;
   JString OS_VERSION;
   JString USER_HOME;

   void jfields_SystemProperties()
   {
    this.OS_NAME = JR_lit("os.name");
    this.OS_ARCH = JR_lit("os.arch");
    this.OS_VERSION = JR_lit("os.version");
    this.USER_HOME = JR_lit("user.home");
   }
   SystemProperties jinit_SystemProperties_0()
   {
      jinit_JObject_0();
      jfields_SystemProperties();
      {
      }
      return this;
   }
   virtual JString getName()
   {
        return JR_getProperty(this.OS_NAME);
   }
   virtual JString getArch()
   {
        return JR_getProperty(this.OS_ARCH);
   }
   virtual JString getVersion()
   {
        return JR_getProperty(this.OS_VERSION);
   }
   virtual JString getUserHomePath()
   {
        return JR_getProperty(this.USER_HOME);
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


