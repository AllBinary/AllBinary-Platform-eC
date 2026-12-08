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
// package org.allbinary.game.ag.ai.sequence
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NumberLayersSequenceAI"
import "ArtificialIntelligenceInterface"
import "AllBinaryLayer"
import "GameInput"

public class NumberLayersSequenceAIFactory : JObject
{
public:

   NumberLayersSequenceAIFactory jinit_NumberLayersSequenceAIFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getInstance4(int numberOfEnemiesLeft, JObject * artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
        return (NumberLayersSequenceAI { }).jinit_NumberLayersSequenceAI_4(numberOfEnemiesLeft, (void *)(artificialIntelligenceInterface), ownerLayerInterface, gameInput);
   }
};


void NumberLayersSequenceAIFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


