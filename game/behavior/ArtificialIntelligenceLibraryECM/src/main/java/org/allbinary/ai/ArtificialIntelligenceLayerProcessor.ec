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
// package org.allbinary.ai
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LayerProcessor"
import "ArtificialIntelligenceLayerManager"
import "ArtificialIntelligenceCompositeInterface"
import "AllBinaryLayerManager"
import "AllBinaryLayer"

public class ArtificialIntelligenceLayerProcessor : LayerProcessor
{
public:
   ArtificialIntelligenceLayerProcessor jinit_ArtificialIntelligenceLayerProcessor_0()
   {
      {
        jinit_LayerProcessor_1((ArtificialIntelligenceLayerManager { }).jinit_ArtificialIntelligenceLayerManager_0());
      }
      return this;
   }
   virtual void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int index)
   {
        JObject artificialIntelligenceCompositeInterface;
        artificialIntelligenceCompositeInterface = ((JObject)(layerInterface));
        
        ((void (*)(void *, void *))JR_method(((JObject)((void * (*)(void *))JR_method(artificialIntelligenceCompositeInterface, "getArtificialIntelligenceInterface"))(artificialIntelligenceCompositeInterface)), "processAI"))(((JObject)((void * (*)(void *))JR_method(artificialIntelligenceCompositeInterface, "getArtificialIntelligenceInterface"))(artificialIntelligenceCompositeInterface)), allBinaryLayerManager);
   }
   virtual bool isProcessorLayer(AllBinaryLayer layerInterface)
   {
        if (layerInterface.implmentsArtificialIntelligenceCompositeInterface()) {
            return true;
        } else {
            return false;
        }
   }
};


void ArtificialIntelligenceLayerProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


