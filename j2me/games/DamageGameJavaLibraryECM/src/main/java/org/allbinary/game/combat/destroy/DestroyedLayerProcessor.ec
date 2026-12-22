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
// package org.allbinary.game.combat.destroy
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicLayerProcessor"
import "BasicArrayList"
import "DestroyedEventHandler"
import "DestroyEventCircularStaticPool"
import "DestroyedEvent"
import "AllBinaryLayer"
import "CommonStrings"
import "AllBinaryLayerManager"

public class DestroyedLayerProcessor : BasicLayerProcessor
{
public:
   DestroyedLayerProcessor jinit_DestroyedLayerProcessor_0()
   {
      jinit_BasicLayerProcessor_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryLayerManager allBinaryLayerManager)
   {
        BasicArrayList list;
        int size;
        DestroyedEventHandler destroyedEventHandler;
        DestroyEventCircularStaticPool destroyEventCircularStaticPool;
        DestroyedEvent destroyedEvent;
        AllBinaryLayer layerInterface;
        list = this.getList();
        size = list.size();
        destroyedEventHandler = DestroyedEventHandler_getInstance();
        destroyEventCircularStaticPool = DestroyEventCircularStaticPool_getInstance();
        destroyedEvent = null;
        layerInterface = null;
        { int index; for (index = 0; index < size; index++) {
            JObject layerInterfaceCanBeNull;
            layerInterfaceCanBeNull = list.objectArray[JR_index((void *)(list.objectArray), index)];
            if (layerInterfaceCanBeNull != null) {
                layerInterface = ((AllBinaryLayer)(layerInterfaceCanBeNull));
                allBinaryLayerManager.remove(layerInterface);
                destroyedEvent = destroyEventCircularStaticPool.getInstanceForLayer(layerInterface);
                destroyedEventHandler.fireEvent(destroyedEvent);
                layerInterface.release();
            } else {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
            }
        } }
        list.clear();
   }
};

BasicLayerProcessor DestroyedLayerProcessor_DESTROYED_LAYER_PROCESSOR;

void DestroyedLayerProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DestroyedLayerProcessor_DESTROYED_LAYER_PROCESSOR = (BasicLayerProcessor_jclinit(), BasicLayerProcessor_NULL_LAYER_PROCESSOR);
}

void DestroyedLayerProcessor_init()
{
        DestroyedLayerProcessor_DESTROYED_LAYER_PROCESSOR = (DestroyedLayerProcessor { }).jinit_DestroyedLayerProcessor_0();
}

BasicLayerProcessor DestroyedLayerProcessor_getInstance()
{
        return (DestroyedLayerProcessor_jclinit(), DestroyedLayerProcessor_DESTROYED_LAYER_PROCESSOR);
}


