/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameLayerBehavior"
import "VelocityProperties"
import "BasicAccelerationProperties"
import "InitialJumpBehavior"

public class TopViewGameLayerBehavior : GameLayerBehavior
{
public:
   int maxGravityActionIndex;
   bool isJumpAction;
   bool isJumpOver;
   bool isFallingWithoutJumpAttempt;
   int gravityActionIndex;

   void jfields_TopViewGameLayerBehavior()
   {
    this.isJumpAction = true;
    this.isJumpOver = false;
    this.isFallingWithoutJumpAttempt = false;
    this.gravityActionIndex = 0;
   }
   TopViewGameLayerBehavior jinit_TopViewGameLayerBehavior_1(int maxGravityActionIndex)
   {
      jinit_GameLayerBehavior_0();
      jfields_TopViewGameLayerBehavior();
      {
        this.maxGravityActionIndex = maxGravityActionIndex;
      }
      return this;
   }
   virtual void gravity()
   {
        if (this.gravityActionIndex == 0) {
            this.gravityActionIndex++;
            this.isFallingWithoutJumpAttempt = true;
        }
   }
   virtual void land(VelocityProperties velocityProperties)
   {
      BasicDecimal jtemp1;
        jtemp1 = velocityProperties.getVelocityYBasicDecimalP();
        jtemp1.setint(0);
        this.landReset();
   }
   virtual void landReset()
   {
        this.gravityActionIndex = 0;
        this.isFallingWithoutJumpAttempt = false;
        this.isJumpAction = true;
        this.isJumpOver = false;
   }
   virtual void up(VelocityProperties velocityProperties, BasicAccelerationProperties acceleration, InitialJumpBehavior jumpBehavior, int accelerationMultiplier)
   {
      BasicDecimal jtemp2;
        if (!this.isJumpOver) {
            if (this.gravityActionIndex < this.maxGravityActionIndex) {
                int acceleration2;
                acceleration2 = -acceleration.getForward() * accelerationMultiplier;
                jtemp2 = velocityProperties.getVelocityYBasicDecimalP();
                jtemp2.addint(acceleration2);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravityActionIndex++;
            } else {
            }
        } else {
        }
        if (this.isJumpAction) {
            jumpBehavior.process();
            this.isJumpAction = false;
        }
   }
   virtual void inputFrames(VelocityProperties velocityProperties)
   {
      BasicDecimal jtemp3;
        jtemp3 = velocityProperties.getVelocityYBasicDecimalP();
        if (this.gravityActionIndex > 0 && jtemp3.getUnscaled() > 0LL) {
            this.isJumpOver = true;
        }
   }
};


void TopViewGameLayerBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


