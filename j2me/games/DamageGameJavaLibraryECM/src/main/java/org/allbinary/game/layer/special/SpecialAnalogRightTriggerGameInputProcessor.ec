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
// package org.allbinary.game.layer.special
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SpecialGameInputProcessor"
import "CollidableDestroyableDamageableLayer"
import "AllBinaryLayerManager"
import "GameKeyEvent"

public class SpecialAnalogRightTriggerGameInputProcessor : SpecialGameInputProcessor
{
public:
   SpecialAnalogRightTriggerGameInputProcessor jinit_SpecialAnalogRightTriggerGameInputProcessor_1(CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer)
   {
      {
        jinit_SpecialGameInputProcessor_1(collidableDestroyableDamageableLayer);
      }
      return this;
   }
   virtual void processAnalog(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent, int yAnalogValue)
   {
        this.collidableDestroyableDamageableLayer.rightTrigger(allbinaryLayerManager, gameKeyEvent, yAnalogValue);
   }
};


void SpecialAnalogRightTriggerGameInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


