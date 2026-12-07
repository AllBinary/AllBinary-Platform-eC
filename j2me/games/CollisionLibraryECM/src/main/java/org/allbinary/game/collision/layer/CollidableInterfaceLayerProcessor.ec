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
// package org.allbinary.game.collision.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LayerProcessor"
import "CollidableInterfaceLayerManager"
import "CollidableInterfaceCompositeInterface"
import "CollidableCompositeLayer"
import "AllBinaryCollisionManager"
import "AllBinaryLayerManager"
import "AllBinaryLayer"

public class CollidableInterfaceLayerProcessor : LayerProcessor
{
public:
   CollidableInterfaceLayerProcessor jinit_CollidableInterfaceLayerProcessor_0()
   {
      {
        jinit_LayerProcessor_1((CollidableInterfaceLayerManager { }).jinit_CollidableInterfaceLayerManager_0());
      }
      return this;
   }
   virtual void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int index)
   {
      CollidableBaseBehavior jtemp1;
      AllBinaryCollisionManager jtemp2;
        JObject collidableInterfaceCompositeInterface;
        collidableInterfaceCompositeInterface = ((JObject)(layerInterface));
        jtemp1 = ((CollidableBaseBehavior)((void * (*)(void *))JR_method(collidableInterfaceCompositeInterface, "getCollidableInferface"))(collidableInterfaceCompositeInterface));
        if (jtemp1.isCollidable(((CollidableCompositeLayer)(collidableInterfaceCompositeInterface)))) {
            jtemp2 = AllBinaryCollisionManager_getInstance();
            jtemp2.process(this.getLayerManager(), collidableInterfaceCompositeInterface, index);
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


void CollidableInterfaceLayerProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


