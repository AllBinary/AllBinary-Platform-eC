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

public class LicenseStrings : JObject
{
public:
   JString LOCKED;

   void jfields_LicenseStrings()
   {
    this.LOCKED = JR_lit("Demo Locked Feature");
   }

   LicenseStrings jinit_LicenseStrings_0()
   {
      jinit_JObject_0();
      jfields_LicenseStrings();
      return this;
   }
};

LicenseStrings LicenseStrings_instance;

void LicenseStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LicenseStrings_instance = (LicenseStrings { }).jinit_LicenseStrings_0();
}

LicenseStrings LicenseStrings_getInstance()
{
        return (LicenseStrings_jclinit(), LicenseStrings_instance);
}


