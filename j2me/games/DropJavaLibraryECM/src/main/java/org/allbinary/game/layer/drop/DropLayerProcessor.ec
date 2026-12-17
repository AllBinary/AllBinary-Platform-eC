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
// package org.allbinary.game.layer.drop
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicLayerProcessor"
import "BasicArrayList"
import "AllBinaryLayer"
import "DropLayerInterface"
import "AllBinaryLayerManager"

public class DropLayerProcessor : BasicLayerProcessor
{
public:
   DropLayerProcessor jinit_DropLayerProcessor_0()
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
        AllBinaryLayer layerInterface;
        JObject dropLayerInterface;
        list = this.getList();
        size = list.size();
        layerInterface = null;
        dropLayerInterface = null;
        { int index; for (index = 0; index < size; index++) {
            layerInterface = ((AllBinaryLayer)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            dropLayerInterface = ((JObject)(layerInterface));
            layerInterface = ((AllBinaryLayer)(((JObject)((void * (*)(void *))JR_method(dropLayerInterface, "getDroppedLayer"))(dropLayerInterface))));
            allBinaryLayerManager.append(layerInterface);
        } }
        list.clear();
   }
};

BasicLayerProcessor DropLayerProcessor_LAYER_PROCESSOR;

void DropLayerProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DropLayerProcessor_LAYER_PROCESSOR = (DropLayerProcessor { }).jinit_DropLayerProcessor_0();
}

BasicLayerProcessor DropLayerProcessor_getInstance()
{
        return (DropLayerProcessor_jclinit(), DropLayerProcessor_LAYER_PROCESSOR);
}


