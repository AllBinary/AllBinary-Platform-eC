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
import "AllBinaryGameLayer"

public class XYOscillateVelocityMovement : BasicConstantVelocityMovement
{
public:
   int oscillateMin;
   int oscillateMax;
   int oscillate;
   bool oscillatePositive;
   XYOscillateVelocityMovement jinit_XYOscillateVelocityMovement_3(BasicDecimal speedBasicDecimal, int oscillateMin, int oscillateMax)
   {
      {
        jinit_BasicConstantVelocityMovement_2(speedBasicDecimal, (VelocityProperties { }).jinit_VelocityProperties_2(((int) speedBasicDecimal.getUnscaled()), ((int) speedBasicDecimal.getUnscaled())));
        this.oscillateMin = oscillateMin;
        this.oscillateMax = oscillateMax;
      }
      return this;
   }
   virtual void process(AllBinaryGameLayer layer)
   {
      BasicDecimal jtemp1;
      BasicVelocityProperties jtemp2;
      BasicDecimal jtemp3;
      BasicVelocityProperties jtemp4;
      BasicDecimal jtemp5;
      BasicVelocityProperties jtemp6;
      BasicDecimal jtemp7;
      BasicVelocityProperties jtemp8;
        BasicConstantVelocityMovement::process(layer);
        if (this.oscillate < this.oscillateMin) {
            this.oscillatePositive = true;
            jtemp4 = this.getVelocityProperties();
            jtemp3 = jtemp4.getVelocityYBasicDecimalP();
            jtemp3.addint(3000);
        } else if (this.oscillate > this.oscillateMax) {
            this.oscillatePositive = false;
            jtemp2 = this.getVelocityProperties();
            jtemp1 = jtemp2.getVelocityYBasicDecimalP();
            jtemp1.subtractint(3000);
        }
        if (this.oscillatePositive) {
            this.oscillate++;
            jtemp8 = this.getVelocityProperties();
            jtemp7 = jtemp8.getVelocityXBasicDecimalP();
            jtemp7.addint(5000);
        } else {
            this.oscillate--;
            jtemp6 = this.getVelocityProperties();
            jtemp5 = jtemp6.getVelocityXBasicDecimalP();
            jtemp5.subtractint(5000);
        }
   }
};


void XYOscillateVelocityMovement_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


