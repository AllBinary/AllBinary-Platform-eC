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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommandListener"

public class LicenseUtil : JObject
{
public:

   LicenseUtil jinit_LicenseUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void init()
   {
   }
   virtual bool isRunning()
   {
        return false;
   }
   virtual void setRunning(bool running)
   {
   }
   virtual bool shouldWait(JObject commandListener)
   {
        return this.isRunning();
   }
};

LicenseUtil LicenseUtil_instance;

void LicenseUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LicenseUtil_instance = (LicenseUtil { }).jinit_LicenseUtil_0();
}

LicenseUtil LicenseUtil_getInstance()
{
        return (LicenseUtil_jclinit(), LicenseUtil_instance);
}


