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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LayerProcessor"
import "OptimizedGameInputLayerManager"
import "AllBinaryGameLayer"
import "AllBinaryLayerManager"
import "AllBinaryLayer"

public class OptimizedGameInputLayerProcessorForCollidableLayer : LayerProcessor
{
public:
   OptimizedGameInputLayerProcessorForCollidableLayer jinit_OptimizedGameInputLayerProcessorForCollidableLayer_0()
   {
      {
        jinit_LayerProcessor_1((OptimizedGameInputLayerManager { }).jinit_OptimizedGameInputLayerManager_0());
      }
      return this;
   }
   virtual void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int index)
   {
        AllBinaryGameLayer gameInputInterface;
        gameInputInterface = ((AllBinaryGameLayer)(layerInterface));
        gameInputInterface.processInput(allBinaryLayerManager);
   }
   virtual bool isProcessorLayer(AllBinaryLayer layerInterface)
   {
        if (layerInterface.implmentsGameInputInterface()) {
            return true;
        } else {
            return false;
        }
   }
};


void OptimizedGameInputLayerProcessorForCollidableLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


