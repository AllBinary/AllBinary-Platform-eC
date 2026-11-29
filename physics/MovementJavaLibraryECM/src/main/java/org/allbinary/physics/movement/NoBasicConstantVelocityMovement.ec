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
import "BasicConstantVelocityMovement"
import "BasicDecimal"
import "BasicVelocityProperties"
import "AllBinaryGameLayer"

public class NoBasicConstantVelocityMovement : BasicConstantVelocityMovement
{
public:
   NoBasicConstantVelocityMovement jinit_NoBasicConstantVelocityMovement_0()
   {
      {
        jinit_BasicConstantVelocityMovement_2((BasicDecimal_jclinit(), BasicDecimal_ZERO_BIGDECIMAL), (BasicVelocityProperties { }).jinit_BasicVelocityProperties_0());
      }
      return this;
   }
   virtual void process(AllBinaryGameLayer layer)
   {
   }
};


void NoBasicConstantVelocityMovement_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


