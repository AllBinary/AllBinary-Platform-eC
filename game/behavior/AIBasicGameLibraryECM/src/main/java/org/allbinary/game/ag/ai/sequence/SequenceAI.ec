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
import "ArrayAI"
import "ArtificialIntelligenceInterface"
import "AllBinaryLayer"
import "GameInput"
import "AllBinaryLayerManager"
import "ArtificialIntelligence"
import "ArtificialIntelligenceTransitionInterface"
import "StringMaker"
import "StringUtil"

public class SequenceAI : ArrayAI
{
public:
   int index;
   SequenceAI jinit_SequenceAI_3(JObject * artificialIntelligenceInterfaceArray, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        jinit_ArrayAI_3((void *)(artificialIntelligenceInterfaceArray), ownerLayerInterface, gameInput);
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
      JObject jtemp1;
        jtemp1 = this.getArtificialIntelligenceInterface()[this.index];
        ((void (*)(void *, void *))JR_method(jtemp1, "processAI"))(jtemp1, allBinaryLayerManager);
   }
   virtual void next()
   {
        JObject artificialIntelligenceInterface;
        this.index++;
        artificialIntelligenceInterface = this.getSelectedArtificialIntelligenceInterface();
        if (((int (*)(void *))JR_method(artificialIntelligenceInterface, "getId"))(artificialIntelligenceInterface) == (ArtificialIntelligence_jclinit(), ArtificialIntelligence_AI_ID)) {
            JObject artificialIntelligenceTransitionInterface;
            artificialIntelligenceTransitionInterface = ((JObject)(artificialIntelligenceInterface));
            ((void (*)(void *))JR_method(artificialIntelligenceTransitionInterface, "transition"))(artificialIntelligenceTransitionInterface);
        }
   }
   virtual int getIndex()
   {
        return this.index;
   }
   virtual void setIndex(int index)
   {
        this.index = index;
   }
   virtual JObject getSelectedArtificialIntelligenceInterface()
   {
        return this.getArtificialIntelligenceInterface()[this.index];
   }
   virtual JString getName()
   {
        return (SequenceAI_jclinit(), SequenceAI_SEQUENCE_AI);
   }
   virtual JString toString()
   {
      StringUtil jtemp2;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(ArrayAI::toString());
        stringBuffer.append(JR_lit(" Selected AI: "));
        jtemp2 = StringUtil_getInstance();
        stringBuffer.append(jtemp2.toString1(this.getSelectedArtificialIntelligenceInterface()));
        return stringBuffer.toString();
   }
};

JString SequenceAI_SEQUENCE_AI;

void SequenceAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SequenceAI_SEQUENCE_AI = JR_lit("Sequence AI");
}


