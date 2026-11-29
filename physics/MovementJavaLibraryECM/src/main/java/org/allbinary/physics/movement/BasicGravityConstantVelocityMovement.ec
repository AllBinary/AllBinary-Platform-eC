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
import "VelocityProperties"
import "BasicDecimal"
import "GravityUtil"
import "AllBinaryGameLayer"

public class BasicGravityConstantVelocityMovement : BasicConstantVelocityMovement
{
public:
   GravityUtil gravityUtil;

   void jfields_BasicGravityConstantVelocityMovement()
   {
    this.gravityUtil = GravityUtil_getInstance();
   }
   BasicGravityConstantVelocityMovement jinit_BasicGravityConstantVelocityMovement_1(BasicDecimal speedBasicDecimal)
   {
      {
        jinit_BasicConstantVelocityMovement_2(speedBasicDecimal, (VelocityProperties { }).jinit_VelocityProperties_2(((int) speedBasicDecimal.getUnscaled()), ((int) speedBasicDecimal.getUnscaled())));
        jfields_BasicGravityConstantVelocityMovement();
      }
      return this;
   }
   virtual void process(AllBinaryGameLayer layer)
   {
        BasicConstantVelocityMovement::process(layer);
        this.gravityUtil.process(this.getVelocityProperties(), this.gravityUtil.GAME_GRAVITY_VELOCITY);
   }
};


void BasicGravityConstantVelocityMovement_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


