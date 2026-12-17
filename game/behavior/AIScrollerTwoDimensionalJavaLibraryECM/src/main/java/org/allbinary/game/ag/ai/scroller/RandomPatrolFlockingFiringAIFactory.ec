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
// package org.allbinary.game.ag.ai.scroller
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ArtificialIntelligenceInterfaceFactoryInterface"
import "ArtificialIntelligenceInterface"
import "RandomPatrolAI"
import "TimedFireAI"
import "ArrayAI"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"

public class RandomPatrolFlockingFiringAIFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ArtificialIntelligenceInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   RandomPatrolFlockingFiringAIFactory jinit_RandomPatrolFlockingFiringAIFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getInstance3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
        JObject * artificialIntelligenceInterface;
        artificialIntelligenceInterface = ((JObject *) JR_newArray(sizeof(JObject), 2));
        artificialIntelligenceInterface[JR_index((void *)(artificialIntelligenceInterface), 0)] = (RandomPatrolAI { }).jinit_RandomPatrolAI_3(hashtable, ownerLayerInterface, gameInput);
        artificialIntelligenceInterface[JR_index((void *)(artificialIntelligenceInterface), 1)] = (TimedFireAI { }).jinit_TimedFireAI_3(1800, ownerLayerInterface, gameInput);
        return (ArrayAI { }).jinit_ArrayAI_3((void *)(artificialIntelligenceInterface), ownerLayerInterface, gameInput);
   }
};


void RandomPatrolFlockingFiringAIFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


