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
import "LayerManager"
import "LayerManagerEventHandler"
import "LayerManagerEvent"
import "LayerProcessor"
import "LayerManagerNoDebug"
import "AllBinaryLayer"

public class AllBinaryLayerManager : LayerManager
{
public:
   LayerManagerEventHandler layerManagerEventHandler;
   LayerManagerEvent createLayerManagerEvent;
   LayerManagerEvent deleteLayerManagerEvent;
   LayerProcessor * basicLayerProcessorArray;

   void jfields_AllBinaryLayerManager()
   {
    this.layerManagerEventHandler = LayerManagerEventHandler_getInstance();
    this.createLayerManagerEvent = (LayerManagerEvent { }).jinit_LayerManagerEvent_2(this, this.layerManagerEventHandler.CREATE);
    this.deleteLayerManagerEvent = (LayerManagerEvent { }).jinit_LayerManagerEvent_2(this, this.layerManagerEventHandler.DELETE);
    this.basicLayerProcessorArray = ((LayerProcessor *) JR_newArray(sizeof(LayerProcessor), 0));
   }
   AllBinaryLayerManager jinit_AllBinaryLayerManager_0()
   {
      {
        jinit_LayerManager_1(LayerManagerNoDebug_getInstance());
        jfields_AllBinaryLayerManager();
      }
      return this;
   }
   virtual LayerProcessor * getLayerProcessorArray()
   {
        return this.basicLayerProcessorArray;
   }
   virtual void setLayerProcessorArray(LayerProcessor * layerProcessorArray)
   {
        this.basicLayerProcessorArray = layerProcessorArray;
   }
   virtual void log()
   {
        int size;
        size = JR_len(this.basicLayerProcessorArray);
        { int index; for (index = 0; index < size; index++) {
            LayerProcessor layerProcessorInterface;
            layerProcessorInterface = this.basicLayerProcessorArray[index];
        } }
   }
   virtual void append(AllBinaryLayer layerInterface)
   {
        if (!this.contains(layerInterface)) {
            this.appendProcessors(layerInterface);
            LayerManager::append(layerInterface);
        }
   }
   virtual void appendAt(AllBinaryLayer layerInterface, int index)
   {
        if (!this.contains(layerInterface)) {
            this.appendProcessors(layerInterface);
            LayerManager::appendAt(layerInterface, index);
        }
   }
   void appendProcessors(AllBinaryLayer layerInterface)
   {
      int jtemp2;
        LayerProcessor layerProcessorInterface;
        this.createLayerManagerEvent.setLayerInterface(layerInterface);
        this.layerManagerEventHandler.fireEvent(this.createLayerManagerEvent);
        layerProcessorInterface = null;
        index--; jtemp2 = index;
        { int index; for (index = JR_len(this.basicLayerProcessorArray); jtemp2 >= 0; ) {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            if (layerProcessorInterface.isProcessorLayer(layerInterface)) {
                
                layerProcessorInterface.getLayerManager().append(layerInterface);
            }
        } }
   }
   virtual void remove(AllBinaryLayer layerInterface)
   {
      int jtemp4;
        LayerProcessor layerProcessorInterface;
        this.deleteLayerManagerEvent.setLayerInterface(layerInterface);
        this.layerManagerEventHandler.fireDeleteEvent(this.deleteLayerManagerEvent);
        layerProcessorInterface = null;
        index--; jtemp4 = index;
        { int index; for (index = JR_len(this.basicLayerProcessorArray); jtemp4 >= 0; ) {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            
            layerProcessorInterface.getLayerManager().remove(layerInterface);
        } }
        LayerManager::remove(layerInterface);
   }
   virtual void process()
   {
        LayerProcessor layerProcessorInterface;
        int size;
        layerProcessorInterface = null;
        size = JR_len(this.basicLayerProcessorArray);
        { int index; for (index = 0; index < size; index++) {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            layerProcessorInterface.process(this);
        } }
   }
   virtual void cleanup()
   {
        LayerProcessor layerProcessorInterface;
        int size;
        layerProcessorInterface = null;
        size = JR_len(this.basicLayerProcessorArray);
        { int index; for (index = 0; index < size; index++) {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            
            layerProcessorInterface.getLayerManager().cleanup();
        } }
        LayerManager::cleanup();
   }
};


void AllBinaryLayerManager_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


