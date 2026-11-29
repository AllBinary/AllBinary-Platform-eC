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
import "DisplayInfoSingleton"
import "AllBinaryLayerManager"

public class ScrollOverAtHalfAI : BasicAI
{
public:
   ScrollOverAtHalfAI jinit_ScrollOverAtHalfAI_2(AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
        AllBinaryLayer ownerLayerInterface;
        int x;
        int y;
        int halfWidth;
        int halfHeight;
        DisplayInfoSingleton displayInfo;
        ownerLayerInterface = this.getOwnerLayerInterface();
        x = ownerLayerInterface.getXP();
        y = ownerLayerInterface.getYP();
        halfWidth = ownerLayerInterface.getHalfWidth();
        halfHeight = ownerLayerInterface.getHalfHeight();
        displayInfo = DisplayInfoSingleton_getInstance();
        if (x > displayInfo.getLastWidth() - halfWidth) {
            ownerLayerInterface.setPosition_3(halfWidth + 1, y, ownerLayerInterface.getZP());
        }
        if (y > displayInfo.getLastHeight() - halfHeight) {
            ownerLayerInterface.setPosition_3(x, halfHeight + 1, ownerLayerInterface.getZP());
        }
        if (x < -halfWidth) {
            ownerLayerInterface.setPosition_3(displayInfo.getLastWidth() - halfWidth, y, ownerLayerInterface.getZP());
        }
        if (y < -halfHeight) {
            ownerLayerInterface.setPosition_3(x, displayInfo.getLastHeight() - halfHeight, ownerLayerInterface.getZP());
        }
   }
};


void ScrollOverAtHalfAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


