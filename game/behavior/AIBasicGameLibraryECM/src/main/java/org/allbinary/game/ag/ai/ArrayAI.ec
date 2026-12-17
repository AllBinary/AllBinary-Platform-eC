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
import "ArtificialIntelligenceInterface"
import "AllBinaryLayer"
import "GameInput"
import "AllBinaryLayerManager"

public class ArrayAI : BasicAI
{
public:
   JObject * artificialIntelligenceInterfaceArray;
   ArrayAI jinit_ArrayAI_3(JObject * artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
        this.artificialIntelligenceInterfaceArray = artificialIntelligenceInterface;
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
      JObject jtemp1;
        int size;
        size = JR_len(this.artificialIntelligenceInterfaceArray);
        { int index; for (index = 0; index < size; index++) {
            jtemp1 = this.artificialIntelligenceInterfaceArray[JR_index((void *)(this.artificialIntelligenceInterfaceArray), index)];
            ((void (*)(void *, void *))JR_method(jtemp1, "processAI"))(jtemp1, allBinaryLayerManager);
        } }
   }
   virtual JObject * getArtificialIntelligenceInterface()
   {
        return this.artificialIntelligenceInterfaceArray;
   }
};


void ArrayAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


