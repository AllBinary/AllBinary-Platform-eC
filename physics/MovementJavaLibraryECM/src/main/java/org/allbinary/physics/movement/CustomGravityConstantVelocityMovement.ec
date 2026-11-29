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

public class CustomGravityConstantVelocityMovement : BasicConstantVelocityMovement
{
public:
   int customGravity;
   GravityUtil gravityUtil;

   void jfields_CustomGravityConstantVelocityMovement()
   {
    this.gravityUtil = GravityUtil_getInstance();
   }
   CustomGravityConstantVelocityMovement jinit_CustomGravityConstantVelocityMovement_2(BasicDecimal speedBasicDecimal, int customGravity)
   {
      {
        jinit_BasicConstantVelocityMovement_2(speedBasicDecimal, (VelocityProperties { }).jinit_VelocityProperties_2(((int) speedBasicDecimal.getUnscaled()), ((int) speedBasicDecimal.getUnscaled())));
        jfields_CustomGravityConstantVelocityMovement();
        this.customGravity = customGravity;
      }
      return this;
   }
   virtual void process(AllBinaryGameLayer layer)
   {
        VelocityProperties velocityProperties;
        BasicConstantVelocityMovement::process(layer);
        this.gravityUtil.process(this.getVelocityProperties(), this.customGravity);
        velocityProperties = ((VelocityProperties)(this.getVelocityProperties()));
        velocityProperties.limitMaxYForwardVelocity();
   }
};


void CustomGravityConstantVelocityMovement_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


