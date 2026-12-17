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
import "SequenceAI"
import "ArtificialIntelligenceInterface"
import "AllBinaryLayer"
import "GameInput"
import "GroupLayerManagerListener"
import "AllBinaryLayerManager"

public class NumberOnOwnGroupSequenceAI : SequenceAI
{
public:
   Integer * numberOnSameTeam;
   NumberOnOwnGroupSequenceAI jinit_NumberOnOwnGroupSequenceAI_4(Integer * numberOnSameTeam, JObject * artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        jinit_SequenceAI_3((void *)(artificialIntelligenceInterface), ownerLayerInterface, gameInput);
        this.numberOnSameTeam = numberOnSameTeam;
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
      GroupLayerManagerListener jtemp1;
      Integer jtemp2;
        AllBinaryLayer layerInterface;
        int index;
        layerInterface = this.getOwnerLayerInterface();
        index = this.getIndex();
        if (JR_len(this.numberOnSameTeam) > index) {
            int size;
            jtemp1 = GroupLayerManagerListener_getInstance();
            size = jtemp1.getGroupSizeFromInterface(layerInterface);
            jtemp2 = this.numberOnSameTeam[JR_index((void *)(this.numberOnSameTeam), index)];
            if (jtemp2.intValue() > size) {
                this.next();
            }
        }
        SequenceAI::processAI(allBinaryLayerManager);
   }
};


void NumberOnOwnGroupSequenceAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


