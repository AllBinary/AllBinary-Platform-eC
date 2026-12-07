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
// package org.allbinary.game.physics.velocity
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "VelocityBehaviorBase"
import "BasicDecimal"
import "BasicVelocityProperties"

public class DragVelocityBehavior : VelocityBehaviorBase
{
public:

   DragVelocityBehavior jinit_DragVelocityBehavior_0()
   {
      jinit_VelocityBehaviorBase_0();
      return this;
   }
   virtual void reduce(BasicVelocityProperties velocityProperties, int nominator, int denominator)
   {
      BasicDecimal jtemp1;
      BasicDecimal jtemp2;
        jtemp1 = velocityProperties.getVelocityXBasicDecimalP();
        if (jtemp1.getUnscaled() != 0LL) {
            BasicDecimal basicDecimal;
            basicDecimal = velocityProperties.getVelocityXBasicDecimalP();
            basicDecimal.multiplyint(nominator);
            basicDecimal.divideint(denominator);
        }
        jtemp2 = velocityProperties.getVelocityYBasicDecimalP();
        if (jtemp2.getUnscaled() != 0LL) {
            BasicDecimal basicDecimal;
            basicDecimal = velocityProperties.getVelocityYBasicDecimalP();
            basicDecimal.multiplyint(nominator);
            basicDecimal.divideint(denominator);
        }
   }
   virtual void reduceX(BasicVelocityProperties velocityProperties, int nominator, int denominator)
   {
        BasicDecimal basicDecimal;
        basicDecimal = velocityProperties.getVelocityXBasicDecimalP();
        if (basicDecimal.getUnscaled() != 0LL) {
            basicDecimal.multiplyint(nominator);
            basicDecimal.divideint(denominator);
        }
   }
   virtual void reduceY(BasicVelocityProperties velocityProperties, int nominator, int denominator)
   {
      BasicDecimal jtemp3;
        jtemp3 = velocityProperties.getVelocityYBasicDecimalP();
        if (jtemp3.getUnscaled() != 0LL) {
            BasicDecimal basicDecimal;
            basicDecimal = velocityProperties.getVelocityYBasicDecimalP();
            basicDecimal.multiplyint(nominator);
            basicDecimal.divideint(denominator);
        }
   }
};

DragVelocityBehavior DragVelocityBehavior_instance;

void DragVelocityBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DragVelocityBehavior_instance = (DragVelocityBehavior { }).jinit_DragVelocityBehavior_0();
}


