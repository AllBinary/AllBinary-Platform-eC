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
import "BasicAI"
import "BasicVelocityProperties"
import "VelocityInterfaceCompositeInterface"
import "AllBinaryLayer"
import "GameInput"
import "BasicDecimal"
import "AllBinaryLayerManager"

public class UpDownVectorAI : BasicAI
{
public:
   BasicVelocityProperties velocityInterface;
   int index;

   void jfields_UpDownVectorAI()
   {
    this.index = 0;
   }
   UpDownVectorAI jinit_UpDownVectorAI_2(AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      BasicDecimal jtemp1;
      {
        JObject velocityInterfaceCompositeInterface;
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
        jfields_UpDownVectorAI();
        velocityInterfaceCompositeInterface = ((JObject)(this.getOwnerLayerInterface()));
        this.velocityInterface = ((BasicVelocityProperties)((void * (*)(void *))JR_method(velocityInterfaceCompositeInterface, "getVelocityProperties"))(velocityInterfaceCompositeInterface));
        jtemp1 = this.velocityInterface.getVelocityYBasicDecimalP();
        jtemp1.setint(0);
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
      AllBinaryLayer jtemp2;
        int y;
        jtemp2 = this.getOwnerLayerInterface();
        y = jtemp2.getHeight() * 270;
        if (this.index < 5) {
            BasicDecimal basicDecimal;
            basicDecimal = this.velocityInterface.getVelocityYBasicDecimalP();
            basicDecimal.setint(0);
            basicDecimal.addint(y);
            this.index++;
        } else if (this.index < 10) {
            BasicDecimal basicDecimal;
            basicDecimal = this.velocityInterface.getVelocityYBasicDecimalP();
            basicDecimal.setint(0);
            basicDecimal.subtractint(y);
            this.index++;
        } else {
            this.index = 0;
            this.processAI(allBinaryLayerManager);
        }
   }
};


void UpDownVectorAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


