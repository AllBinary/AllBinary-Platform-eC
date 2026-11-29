/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.input.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullPathFindingLayer"
import "PathFindingLayerInterface"
import "WaypointLayer"

public class PrimaryWaypointHelper : JObject
{
public:
   JObject waypointLayer;

   void jfields_PrimaryWaypointHelper()
   {
    this.waypointLayer = (NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER);
   }
   PrimaryWaypointHelper jinit_PrimaryWaypointHelper_0()
   {
      jinit_JObject_0();
      jfields_PrimaryWaypointHelper();
      {
      }
      return this;
   }
   virtual JObject getWaypointLayer()
   {
        return this.waypointLayer;
   }
   virtual void setWaypointLayer(WaypointLayer waypointLayer)
   {
        this.waypointLayer = waypointLayer;
   }
};

PrimaryWaypointHelper PrimaryWaypointHelper_instance;

void PrimaryWaypointHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PrimaryWaypointHelper_instance = (PrimaryWaypointHelper { }).jinit_PrimaryWaypointHelper_0();
}

PrimaryWaypointHelper PrimaryWaypointHelper_getInstance()
{
        return (PrimaryWaypointHelper_jclinit(), PrimaryWaypointHelper_instance);
}


