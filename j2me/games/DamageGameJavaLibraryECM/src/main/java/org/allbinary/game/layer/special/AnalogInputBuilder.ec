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
import "Canvas"
import "SpecialUpGameInputProcessor"
import "SpecialDownGameInputProcessor"
import "SpecialRightGameInputProcessor"
import "SpecialLeftGameInputProcessor"
import "Special1GameInputProcessor"
import "Special3GameInputProcessor"
import "GameInputProcessor"
import "CollidableDestroyableDamageableLayer"
import "SpecialAnalogUpGameInputProcessor"
import "SpecialAnalogDownGameInputProcessor"
import "SpecialAnalogRightGameInputProcessor"
import "SpecialAnalogLeftGameInputProcessor"
import "SpecialAnalogLeftTriggerGameInputProcessor"
import "SpecialAnalogRightTriggerGameInputProcessor"

public class AnalogInputBuilder : JObject
{
public:

   AnalogInputBuilder jinit_AnalogInputBuilder_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void disable(GameInputProcessor * inputProcessorArray, CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer)
   {
        inputProcessorArray[JR_index((void *)(inputProcessorArray), (Canvas_jclinit(), Canvas_UP))] = (SpecialUpGameInputProcessor { }).jinit_SpecialUpGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[JR_index((void *)(inputProcessorArray), (Canvas_jclinit(), Canvas_DOWN))] = (SpecialDownGameInputProcessor { }).jinit_SpecialDownGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[JR_index((void *)(inputProcessorArray), (Canvas_jclinit(), Canvas_RIGHT))] = (SpecialRightGameInputProcessor { }).jinit_SpecialRightGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[JR_index((void *)(inputProcessorArray), (Canvas_jclinit(), Canvas_LEFT))] = (SpecialLeftGameInputProcessor { }).jinit_SpecialLeftGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[JR_index((void *)(inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM0))] = (Special1GameInputProcessor { }).jinit_Special1GameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[JR_index((void *)(inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM5))] = (Special3GameInputProcessor { }).jinit_Special3GameInputProcessor_1(collidableDestroyableDamageableLayer);
   }
   virtual void enable(GameInputProcessor * inputProcessorArray, CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer)
   {
        inputProcessorArray[JR_index((void *)(inputProcessorArray), (Canvas_jclinit(), Canvas_UP))] = (SpecialAnalogUpGameInputProcessor { }).jinit_SpecialAnalogUpGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[JR_index((void *)(inputProcessorArray), (Canvas_jclinit(), Canvas_DOWN))] = (SpecialAnalogDownGameInputProcessor { }).jinit_SpecialAnalogDownGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[JR_index((void *)(inputProcessorArray), (Canvas_jclinit(), Canvas_RIGHT))] = (SpecialAnalogRightGameInputProcessor { }).jinit_SpecialAnalogRightGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[JR_index((void *)(inputProcessorArray), (Canvas_jclinit(), Canvas_LEFT))] = (SpecialAnalogLeftGameInputProcessor { }).jinit_SpecialAnalogLeftGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[JR_index((void *)(inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM0))] = (SpecialAnalogLeftTriggerGameInputProcessor { }).jinit_SpecialAnalogLeftTriggerGameInputProcessor_1(collidableDestroyableDamageableLayer);
        inputProcessorArray[JR_index((void *)(inputProcessorArray), (Canvas_jclinit(), Canvas_KEY_NUM5))] = (SpecialAnalogRightTriggerGameInputProcessor { }).jinit_SpecialAnalogRightTriggerGameInputProcessor_1(collidableDestroyableDamageableLayer);
   }
};

AnalogInputBuilder AnalogInputBuilder_instance;

void AnalogInputBuilder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AnalogInputBuilder_instance = (AnalogInputBuilder { }).jinit_AnalogInputBuilder_0();
}

AnalogInputBuilder AnalogInputBuilder_getInstance()
{
        return (AnalogInputBuilder_jclinit(), AnalogInputBuilder_instance);
}


