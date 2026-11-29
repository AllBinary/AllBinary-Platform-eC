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
// package org.allbinary.game.physics.acceleration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class BasicAccelerationProperties : JObject
{
public:
   int forward;
   int reverse;
   BasicAccelerationProperties jinit_BasicAccelerationProperties_2(int forward, int reverse)
   {
      jinit_JObject_0();
      {
        this.setForward(forward);
        this.setReverse(reverse);
      }
      return this;
   }
   virtual void setReverse(int reverse)
   {
        this.reverse = reverse;
   }
   virtual int getReverse()
   {
        return this.reverse;
   }
   virtual void setForward(int forward)
   {
        this.forward = forward;
   }
   virtual int getForward()
   {
        return this.forward;
   }
};


void BasicAccelerationProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


