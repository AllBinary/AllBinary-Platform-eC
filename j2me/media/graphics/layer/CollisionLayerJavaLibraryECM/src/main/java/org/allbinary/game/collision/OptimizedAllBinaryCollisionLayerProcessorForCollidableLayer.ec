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
// package org.allbinary.game.collision
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LayerProcessor"
import "OptimizedAllBinaryCollisionLayerManager"
import "CollidableCompositeLayer"
import "CollidableBaseBehavior"
import "LayerManager"
import "AllBinaryLayerManager"
import "AllBinaryLayer"

public class OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer : LayerProcessor
{
public:
   OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer jinit_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_0()
   {
      {
        jinit_LayerProcessor_1((OptimizedAllBinaryCollisionLayerManager { }).jinit_OptimizedAllBinaryCollisionLayerManager_0());
      }
      return this;
   }
   virtual void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int startIndex)
   {
        CollidableCompositeLayer collidableInterfaceCompositeInterface;
        CollidableBaseBehavior collidableBase;
        collidableInterfaceCompositeInterface = ((CollidableCompositeLayer)(layerInterface));
        collidableBase = collidableInterfaceCompositeInterface.getCollidableInferface();
        if (collidableBase.isCollidable(collidableInterfaceCompositeInterface)) {
            LayerManager layerManager;
            int size;
            CollidableCompositeLayer collidableInterfaceCompositeInterface2;
            CollidableBaseBehavior collidableBase2;
            layerManager = this.getLayerManager();
            size = layerManager.getSize();
            collidableInterfaceCompositeInterface2 = null;
            collidableBase2 = null;
            { int index; for (index = startIndex + 1; index < size; index++) {
                collidableInterfaceCompositeInterface2 = ((CollidableCompositeLayer)(layerManager.getLayerAt(index)));
                collidableBase2 = collidableInterfaceCompositeInterface2.getCollidableInferface();
                if (collidableBase2.isCollidable(collidableInterfaceCompositeInterface) && collidableBase.isCollision(collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2)) {
                    collidableBase.collide(collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2);
                    collidableBase2.collide(collidableInterfaceCompositeInterface2, collidableInterfaceCompositeInterface);
                }
            } }
        }
   }
   virtual bool isProcessorLayer(AllBinaryLayer layerInterface)
   {
        if (layerInterface.implmentsCollidableInterface()) {
            return true;
        } else {
            return false;
        }
   }
};


void OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


