/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RunnableInterface"
import "PriorityRunnable"
import "LayerDistanceUtil"
import "NullPathFindingLayer"
import "PathFindingLayerInterface"
import "AllBinaryLayer"

public class WaypointPathRunnableBase : JObject
{
public:
   LayerDistanceUtil layerDistanceUtil;
   JObject pathFindingLayer;
   JObject targetPathFindingLayer;
   int priorityP;
   bool runningP;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RunnableInterface") || !strcmp(jname, "PriorityRunnable") || !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }

   void jfields_WaypointPathRunnableBase()
   {
    this.layerDistanceUtil = LayerDistanceUtil_getInstance();
    this.pathFindingLayer = (NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER);
    this.targetPathFindingLayer = (NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER);
    this.priorityP = (Integer_jclinit(), Integer_MAX_VALUE);
   }

   WaypointPathRunnableBase jinit_WaypointPathRunnableBase_0()
   {
      jinit_JObject_0();
      jfields_WaypointPathRunnableBase();
      return this;
   }
   virtual bool isRunning()
   {
        return this.runningP;
   }
   virtual void setRunning(bool isRunning)
   {
        this.runningP = isRunning;
   }
   virtual void setThread(Thread thread)
   {
   }
   virtual void setTargetLayer(JObject waypointLayer)
   {
        this.targetPathFindingLayer = waypointLayer;
        this.setPriority();
   }
   virtual void setPriority()
   {
        AllBinaryLayer pathFindingLayer;
        AllBinaryLayer targetLayer;
        pathFindingLayer = ((AllBinaryLayer)(this.pathFindingLayer));
        targetLayer = ((AllBinaryLayer)(this.targetPathFindingLayer));
        if (targetLayer != null) {
            int distance;
            int distanceCategory;
            distance = this.layerDistanceUtil.getDistance(targetLayer, pathFindingLayer);
            distanceCategory = distance / 70;
            this.priorityP = distanceCategory;
        }
   }
   virtual JObject getTargetLayer()
   {
        return this.targetPathFindingLayer;
   }
   virtual void setUnitLayer(JObject unitLayer)
   {
        this.pathFindingLayer = unitLayer;
   }
   virtual int getPriority()
   {
        return this.priorityP;
   }
   virtual bool isDone()
   {
        return true;
   }
   virtual void run()
   {
   }
   virtual void reset()
   {
   }
};


void WaypointPathRunnableBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


