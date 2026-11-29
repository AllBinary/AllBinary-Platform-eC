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
// package org.allbinary.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LayerProcessorInterface"
import "CommonStrings"
import "LayerManager"
import "AllBinaryLayerManager"
import "AllBinaryLayer"

public class LayerProcessor : JObject
{
public:
   CommonStrings commonStrings;
   LayerManager layerManager;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "LayerProcessorInterface") || !strcmp(jname, "BasicLayerProcessorInterface") || JObject::jimplements(jname);
   }

   void jfields_LayerProcessor()
   {
    this.commonStrings = CommonStrings_getInstance();
   }
   LayerProcessor jinit_LayerProcessor_1(LayerManager layerManager)
   {
      jinit_JObject_0();
      jfields_LayerProcessor();
      {
        this.layerManager = layerManager;
      }
      return this;
   }
   virtual void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int index)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual bool isProcessorLayer(AllBinaryLayer layerInterface)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual LayerManager getLayerManager()
   {
        return this.layerManager;
   }
   virtual void process(AllBinaryLayerManager allBinaryLayerManager)
   {
        LayerManager layerManager;
        int size;
        layerManager = this.getLayerManager();
        size = layerManager.getSize();
        { int index; for (index = 0; index < size; index++) {
            this.processAt(allBinaryLayerManager, ((AllBinaryLayer)(layerManager.getLayerAt(index))), index);
        } }
   }
};


void LayerProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


