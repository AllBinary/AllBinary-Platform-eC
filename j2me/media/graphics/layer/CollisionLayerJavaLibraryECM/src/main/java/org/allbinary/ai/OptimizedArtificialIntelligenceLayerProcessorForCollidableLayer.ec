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
import "OptimizedArtificialIntelligenceLayerManager"
import "CollidableCompositeLayer"
import "AllBinaryLayerManager"
import "AllBinaryLayer"

public class OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer : LayerProcessor
{
public:
   OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_0()
   {
      {
        jinit_LayerProcessor_1((OptimizedArtificialIntelligenceLayerManager { }).jinit_OptimizedArtificialIntelligenceLayerManager_0());
      }
      return this;
   }
   virtual void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int index)
   {
        CollidableCompositeLayer artificialIntelligenceCompositeInterface;
        artificialIntelligenceCompositeInterface = ((CollidableCompositeLayer)(layerInterface));
        
        ((void (*)(void *, void *))JR_method(artificialIntelligenceCompositeInterface.getArtificialIntelligenceInterface(), "processAI"))(artificialIntelligenceCompositeInterface.getArtificialIntelligenceInterface(), allBinaryLayerManager);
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


void OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


