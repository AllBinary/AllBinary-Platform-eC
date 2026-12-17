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
import "SequenceAI"
import "ArtificialIntelligenceInterface"
import "AllBinaryLayer"
import "GameInput"
import "AllBinaryLayerManager"

public class ComboSequenceAI : SequenceAI
{
public:
   ComboSequenceAI jinit_ComboSequenceAI_3(JObject * artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        jinit_SequenceAI_3((void *)(artificialIntelligenceInterface), ownerLayerInterface, gameInput);
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
        JObject * artificialIntelligenceInterfaceArray;
        int size;
        artificialIntelligenceInterfaceArray = (void *)(this.getArtificialIntelligenceInterface());
        size = JR_len(artificialIntelligenceInterfaceArray);
        { int index; for (index = 0; index < size; index++) {
            this.setIndex(index);
            SequenceAI::processAI(allBinaryLayerManager);
        } }
   }
};


void ComboSequenceAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


