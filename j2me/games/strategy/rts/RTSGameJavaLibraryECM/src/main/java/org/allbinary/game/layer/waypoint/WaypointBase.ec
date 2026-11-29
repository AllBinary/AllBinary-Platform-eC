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
// package org.allbinary.game.layer.waypoint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "EventListenerInterface"
import "NoSound"
import "BasicArrayListD"
import "BasicArrayList"
import "Sound"
import "AllBinaryGameLayerManager"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "PathFindingInfo"
import "GeographicMapCellPosition"
import "MultipassState"
import "PathFindingLayerInterface"

public class WaypointBase : JObject
{
public:
   BasicArrayList connectedWaypointList;
   Sound sound;
   AllBinaryGameLayerManager allBinaryGameLayerManagerP;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   void jfields_WaypointBase()
   {
    this.connectedWaypointList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager_getNullInstance();
   }
   WaypointBase jinit_WaypointBase_1(Sound sound)
   {
      jinit_JObject_0();
      jfields_WaypointBase();
      {
        this.sound = sound;
      }
      return this;
   }
   virtual Sound getSound()
   {
        return this.sound;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
   }
   virtual BasicArrayList getConnectedWaypointList()
   {
        return this.connectedWaypointList;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp1;
        jtemp1 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp1.PERFORMANCE_MESSAGE, this);
   }
   virtual PathFindingInfo getPathFindingInfo(GeographicMapCellPosition geographicMapCellPosition)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicArrayList getPathsList(GeographicMapCellPosition geographicMapCellPosition, PathFindingInfo pathFindingInfo, MultipassState multipassState)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicArrayList getPathsListRunnable(GeographicMapCellPosition geographicMapCellPosition)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicArrayList getPathsListFromCacheOnly(GeographicMapCellPosition geographicMapCellPosition)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void visit(JObject unitLayer)
   {
   }
   virtual void reset()
   {
   }
   virtual int getType()
   {
        return 0;
   }
};

WaypointBase WaypointBase_NULL_WAYPOINT_BASE;

void WaypointBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WaypointBase_NULL_WAYPOINT_BASE = (WaypointBase { }).jinit_WaypointBase_1(NoSound_getInstance());
}


