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
import "ScaleFactorFactory"
import "MathUtil"
import "AllBinaryGameLayer"

public class PreciseConstantVelocityMovement : BasicConstantVelocityMovement
{
public:
   int accumulatedX;
   int accumulatedY;
   int accumulatedZ;
   int factorValue;

   void jfields_PreciseConstantVelocityMovement()
   {
      ScaleFactorFactory jtemp1;
    jtemp1 = ScaleFactorFactory_getInstance();
    this.factorValue = jtemp1.DEFAULT_SCALE_VALUE;
   }
   PreciseConstantVelocityMovement jinit_PreciseConstantVelocityMovement_2(BasicDecimal basicDecimal, BasicVelocityProperties velocityProperties)
   {
      {
        jinit_BasicConstantVelocityMovement_2(basicDecimal, velocityProperties);
        jfields_PreciseConstantVelocityMovement();
      }
      return this;
   }
   virtual void init(BasicDecimal speedBasicDecimal, int angle, int otherAngle)
   {
   }
   virtual void process(AllBinaryGameLayer layer)
   {
      BasicDecimal jtemp2;
      BasicDecimal jtemp3;
      BasicDecimal jtemp4;
        MathUtil mathUtil;
        BasicVelocityProperties velocityProperties;
        mathUtil = MathUtil_getInstance();
        velocityProperties = this.getVelocityProperties();
        jtemp2 = velocityProperties.getVelocityXBasicDecimalP();
        this.accumulatedX = ((int) (((int64) this.accumulatedX) + jtemp2.getUnscaled()));
        jtemp3 = velocityProperties.getVelocityYBasicDecimalP();
        this.accumulatedY = ((int) (((int64) this.accumulatedY) + jtemp3.getUnscaled()));
        jtemp4 = velocityProperties.getVelocityZBasicDecimalP();
        this.accumulatedZ = ((int) (((int64) this.accumulatedZ) + jtemp4.getUnscaled()));
        layer.moveDXYZ(this.accumulatedX / this.factorValue, this.accumulatedY / this.factorValue, this.accumulatedZ / this.factorValue);
        if (mathUtil.abs(this.accumulatedX) > this.factorValue) {
            this.accumulatedX = 0;
        }
        if (mathUtil.abs(this.accumulatedY) > this.factorValue) {
            this.accumulatedY = 0;
        }
        if (mathUtil.abs(this.accumulatedZ) > this.factorValue) {
            this.accumulatedZ = 0;
        }
   }
};


void PreciseConstantVelocityMovement_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


