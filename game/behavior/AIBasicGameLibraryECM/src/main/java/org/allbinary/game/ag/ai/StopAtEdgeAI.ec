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
import "AllBinaryLayer"
import "GameInput"
import "VelocityInterfaceCompositeInterface"
import "BasicVelocityProperties"
import "DisplayInfoSingleton"
import "AllBinaryLayerManager"

public class StopAtEdgeAI : BasicAI
{
public:
   StopAtEdgeAI jinit_StopAtEdgeAI_2(AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
      BasicDecimal jtemp1;
      BasicDecimal jtemp2;
      BasicDecimal jtemp3;
      BasicDecimal jtemp4;
      BasicDecimal jtemp5;
      BasicDecimal jtemp6;
      BasicDecimal jtemp7;
      BasicDecimal jtemp8;
        AllBinaryLayer ownerLayerInterface;
        JObject velocityInterfaceCompositeInterface;
        BasicVelocityProperties velocityProperties;
        int x;
        int y;
        int x2;
        int y2;
        int width;
        int height;
        DisplayInfoSingleton displayInfo;
        ownerLayerInterface = this.getOwnerLayerInterface();
        velocityInterfaceCompositeInterface = (((JObject)(ownerLayerInterface)));
        velocityProperties = ((BasicVelocityProperties)((void * (*)(void *))JR_method(velocityInterfaceCompositeInterface, "getVelocityProperties"))(velocityInterfaceCompositeInterface));
        x = ownerLayerInterface.getXP();
        y = ownerLayerInterface.getYP();
        x2 = ownerLayerInterface.getX2();
        y2 = ownerLayerInterface.getY2();
        width = ownerLayerInterface.getWidth();
        height = ownerLayerInterface.getHeight();
        displayInfo = DisplayInfoSingleton_getInstance();
        jtemp1 = velocityProperties.getVelocityXBasicDecimalP();
        if (x2 + jtemp1.getScaled() > displayInfo.getLastWidth()) {
            ownerLayerInterface.setPosition(displayInfo.getLastWidth() - width, y, ownerLayerInterface.getZP());
            jtemp2 = velocityProperties.getVelocityYBasicDecimalP();
            jtemp2.setint(0);
        }
        jtemp3 = velocityProperties.getVelocityYBasicDecimalP();
        if (y2 + jtemp3.getScaled() > displayInfo.getLastHeight()) {
            ownerLayerInterface.setPosition(x, displayInfo.getLastHeight() - height, ownerLayerInterface.getZP());
            jtemp4 = velocityProperties.getVelocityXBasicDecimalP();
            jtemp4.setint(0);
        }
        jtemp5 = velocityProperties.getVelocityXBasicDecimalP();
        if (x + jtemp5.getScaled() < 0) {
            ownerLayerInterface.setPosition(0, y, ownerLayerInterface.getZP());
            jtemp6 = velocityProperties.getVelocityYBasicDecimalP();
            jtemp6.setint(0);
        }
        jtemp7 = velocityProperties.getVelocityYBasicDecimalP();
        if (y + jtemp7.getScaled() < 0) {
            ownerLayerInterface.setPosition(x, 0, ownerLayerInterface.getZP());
            jtemp8 = velocityProperties.getVelocityXBasicDecimalP();
            jtemp8.setint(0);
        }
   }
};


void StopAtEdgeAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


