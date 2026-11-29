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
import "TimeDelayHelper"
import "BasicDecimal"
import "BasicVelocityProperties"
import "GameTickTimeDelayHelperFactory"
import "AllBinaryGameLayer"

public class DelayedConstantVelocityMovement : BasicConstantVelocityMovement
{
public:
   TimeDelayHelper timeDelayHelper;

   void jfields_DelayedConstantVelocityMovement()
   {
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(60);
   }
   DelayedConstantVelocityMovement jinit_DelayedConstantVelocityMovement_2(BasicDecimal basicDecimal, BasicVelocityProperties velocityProperties)
   {
      {
        jinit_BasicConstantVelocityMovement_2(basicDecimal, velocityProperties);
        jfields_DelayedConstantVelocityMovement();
      }
      return this;
   }
   virtual void init(BasicDecimal speedBasicDecimal, int angle, int otherAngle)
   {
   }
   virtual void process(AllBinaryGameLayer layer)
   {
      GameTickTimeDelayHelper jtemp1;
        jtemp1 = GameTickTimeDelayHelperFactory_getInstance();
        if (this.timeDelayHelper.isTime(jtemp1.startTime)) {
            BasicConstantVelocityMovement::process(layer);
        }
   }
};


void DelayedConstantVelocityMovement_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


