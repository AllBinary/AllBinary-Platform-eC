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
// package org.allbinary.game.ag.ai.tactical
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicAI"
import "AllBinaryLayer"
import "GameInput"
import "DisplayInfoSingleton"
import "Canvas"
import "AllBinaryLayerManager"

public class LurchAI : BasicAI
{
public:
   int currentRelativeAngle;
   int currentSpeed;

   void jfields_LurchAI()
   {
    this.currentRelativeAngle = 0;
   }
   LurchAI jinit_LurchAI_2(AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
        jfields_LurchAI();
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
      DisplayInfoSingleton jtemp1;
        AllBinaryLayer ownerLayerInterface;
        int x;
        if (this.currentSpeed == -1) {
            this.currentSpeed = 5;
        } else {
            this.currentSpeed = -1;
        }
        ownerLayerInterface = this.getOwnerLayerInterface();
        x = ownerLayerInterface.getXP();
        if (ownerLayerInterface.getXP() - this.currentSpeed <= 0) {
            this.reverse();
            this.drop();
        }
        jtemp1 = DisplayInfoSingleton_getInstance();
        if (ownerLayerInterface.getX2() + this.currentSpeed > jtemp1.getLastWidth()) {
            this.reverse();
            this.accelerate();
            this.drop();
        }
        if (this.currentRelativeAngle == 0) {
            x += this.currentSpeed;
        } else if (this.currentRelativeAngle == 180) {
            x -= this.currentSpeed;
        }
        ownerLayerInterface.setPosition_3(x, ownerLayerInterface.getYP(), ownerLayerInterface.getZP());
        if (this.currentRelativeAngle == 0) {
            BasicAI::processKeyAI((Canvas_jclinit(), Canvas_KEY_NUM0));
        } else if (this.currentRelativeAngle == 180) {
            BasicAI::processKeyAI((Canvas_jclinit(), Canvas_KEY_POUND));
        }
   }
   virtual void reverse()
   {
        if (this.currentRelativeAngle == 180) {
            this.currentRelativeAngle = 0;
        } else if (this.currentRelativeAngle == 0) {
            this.currentRelativeAngle = 180;
        }
   }
   void accelerate()
   {
        if (this.currentSpeed < 20) {
            this.currentSpeed++;
        }
   }
   void drop()
   {
      DisplayInfoSingleton jtemp2;
        AllBinaryLayer ownerLayerInterface;
        int y;
        ownerLayerInterface = this.getOwnerLayerInterface();
        y = ownerLayerInterface.getYP();
        jtemp2 = DisplayInfoSingleton_getInstance();
        if (ownerLayerInterface.getY2() + ownerLayerInterface.getHeight() > jtemp2.getLastHeight()) {
            y = 0;
        } else {
            y += ownerLayerInterface.getHeight() + 1;
        }
        ownerLayerInterface.setPosition_3(ownerLayerInterface.getXP(), y, ownerLayerInterface.getZP());
   }
};


void LurchAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


