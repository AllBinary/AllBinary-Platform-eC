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
import "HorizontalScreenPatrolAI"
import "ArtificialIntelligenceInterface"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"

public class HorizontalScreenPatrolFiringAIFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ArtificialIntelligenceInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   HorizontalScreenPatrolFiringAIFactory jinit_HorizontalScreenPatrolFiringAIFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getInstance3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
        return (HorizontalScreenPatrolAI { }).jinit_HorizontalScreenPatrolAI_3(hashtable, ownerLayerInterface, gameInput);
   }
};


void HorizontalScreenPatrolFiringAIFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


