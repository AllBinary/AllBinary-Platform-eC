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
import "BasePatrolAI"
import "SmallIntegerSingletonFactory"
import "TerrainPatrolAI"
import "ArtificialIntelligenceInterface"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"

public class TerrainPatrolAIFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ArtificialIntelligenceInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   TerrainPatrolAIFactory jinit_TerrainPatrolAIFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getInstance3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      SmallIntegerSingletonFactory jtemp1;
        jtemp1 = SmallIntegerSingletonFactory_getInstance();
        hashtable.put_2_ObjectObject((BasePatrolAI_jclinit(), BasePatrolAI_MAX_DISTANCE), jtemp1.getAt(220));
        return (TerrainPatrolAI { }).jinit_TerrainPatrolAI_3(hashtable, ownerLayerInterface, gameInput);
   }
};


void TerrainPatrolAIFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


