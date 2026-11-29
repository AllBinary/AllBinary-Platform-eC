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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class TouchScreenType : JObject
{
public:
   JString name;
   TouchScreenType jinit_TouchScreenType_1(JString name)
   {
      jinit_JObject_0();
      {
        this.name = name;
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString toString()
   {
        return this.getName();
   }
};


void TouchScreenType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


