/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2009 AllBinary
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
// package org.allbinary.android.input.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MotionEvent"

public class MotionEventProcessor : JObject
{
public:
   MotionEventProcessor jinit_MotionEventProcessor_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void process(MotionEvent motionEvent)
   {
   }
};


void MotionEventProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


