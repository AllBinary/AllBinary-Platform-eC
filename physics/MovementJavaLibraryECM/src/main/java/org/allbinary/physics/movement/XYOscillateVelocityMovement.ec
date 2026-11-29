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
        BasicConstantVelocityMovement::process(layer);
        if (this.oscillate < this.oscillateMin) {
            this.oscillatePositive = true;
            
            
            this.getVelocityProperties().getVelocityYBasicDecimalP().addint(3000);
        } else if (this.oscillate > this.oscillateMax) {
            this.oscillatePositive = false;
            
            
            this.getVelocityProperties().getVelocityYBasicDecimalP().subtractint(3000);
        }
        if (this.oscillatePositive) {
            this.oscillate++;
            
            
            this.getVelocityProperties().getVelocityXBasicDecimalP().addint(5000);
        } else {
            this.oscillate--;
            
            
            this.getVelocityProperties().getVelocityXBasicDecimalP().subtractint(5000);
        }
   }
};


void XYOscillateVelocityMovement_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


