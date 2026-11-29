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
// package org.allbinary.physics.movement
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MovementInterface"
import "BasicDecimal"
import "AllBinaryGameLayer"

public class Movement : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MovementInterface") || JObject::jimplements(jname);
   }
   Movement jinit_Movement_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void init(BasicDecimal speedBasicDecimal, int angle, int otherAngle)
   {
   }
   virtual void process(AllBinaryGameLayer layer)
   {
   }
   virtual void stop()
   {
   }
};


void Movement_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


