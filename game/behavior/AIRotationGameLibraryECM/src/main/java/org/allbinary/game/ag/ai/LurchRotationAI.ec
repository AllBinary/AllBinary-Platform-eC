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
// package org.allbinary.game.ag.ai
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LurchAI"
import "IndexedAnimation"
import "RotationAnimationInterfaceCompositeInterface"
import "AllBinaryLayer"
import "GameInput"
import "RotationAnimationInterface"
import "AngleIncrementInfo"

public class LurchRotationAI : LurchAI
{
public:
   IndexedAnimation rotationAnimationInterface;
   LurchRotationAI jinit_LurchRotationAI_2(AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        JObject rotationAnimationInterfaceCompositeInterface;
        jinit_LurchAI_2(ownerLayerInterface, gameInput);
        rotationAnimationInterfaceCompositeInterface = ((JObject)(this.getOwnerLayerInterface()));
        this.rotationAnimationInterface = ((RotationAnimation)((void * (*)(void *))JR_method(rotationAnimationInterfaceCompositeInterface, "getRotationAnimationInterface"))(rotationAnimationInterfaceCompositeInterface));
        this.update();
      }
      return this;
   }
   virtual void reverse()
   {
        LurchAI::reverse();
        this.update();
   }
   void update()
   {
      AngleInfo jtemp1;
      AngleInfo jtemp2;
        if (this.currentRelativeAngle == 0) {
            JObject rotationAnimationInterface;
            AngleIncrementInfo angleIncrementInfo;
            JObject rotationAnimationInterfaceCompositeInterface;
            rotationAnimationInterface = ((JObject)(this.rotationAnimationInterface));
            jtemp2 = ((AngleInfo)((void * (*)(void *))JR_method(rotationAnimationInterface, "getAngleInfoP"))(rotationAnimationInterface));
            angleIncrementInfo = jtemp2.getAngleIncrementInfo();
            rotationAnimationInterfaceCompositeInterface = ((JObject)(this.getOwnerLayerInterface()));
            ((void (*)(void *, int))JR_method(rotationAnimationInterfaceCompositeInterface, "setFrame"))(rotationAnimationInterfaceCompositeInterface, angleIncrementInfo.RIGHT_FRAME.intValue());
        } else if (this.currentRelativeAngle == 180) {
            JObject rotationAnimationInterface;
            AngleIncrementInfo angleIncrementInfo;
            JObject rotationAnimationInterfaceCompositeInterface;
            rotationAnimationInterface = ((JObject)(this.rotationAnimationInterface));
            jtemp1 = ((AngleInfo)((void * (*)(void *))JR_method(rotationAnimationInterface, "getAngleInfoP"))(rotationAnimationInterface));
            angleIncrementInfo = jtemp1.getAngleIncrementInfo();
            rotationAnimationInterfaceCompositeInterface = ((JObject)(this.getOwnerLayerInterface()));
            ((void (*)(void *, int))JR_method(rotationAnimationInterfaceCompositeInterface, "setFrame"))(rotationAnimationInterfaceCompositeInterface, angleIncrementInfo.LEFT_FRAME.intValue());
        }
   }
};


void LurchRotationAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


