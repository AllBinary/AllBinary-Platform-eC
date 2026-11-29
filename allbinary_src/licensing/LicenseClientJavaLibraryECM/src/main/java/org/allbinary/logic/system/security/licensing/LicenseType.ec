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

public class LicenseType : JObject
{
public:
   JString name;
   LicenseType jinit_LicenseType_1(JString name)
   {
      jinit_JObject_0();
      {
        this.setName(name);
      }
      return this;
   }
   void setName(JString name)
   {
        this.name = name;
   }
   virtual JString getName()
   {
        return this.name;
   }
};


void LicenseType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


