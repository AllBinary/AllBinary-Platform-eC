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
import "PathFindingLayerInterface"
import "WaypointBehaviorBase"
import "GeographicMapCellPosition"
import "BasicArrayList"

public class Waypoint2LogHelper : JObject
{
public:

   Waypoint2LogHelper jinit_Waypoint2LogHelper_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void initRange(JObject associatedAdvancedRTSGameLayer, int closeRange, int sensorRange)
   {
   }
   virtual void processPossibleTarget(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, JObject layerInterface, int anotherTargetDistance, bool isShorterThanCurrentTargetDistance, bool isCurrentTargetDestroyed)
   {
   }
   virtual void processSetTarget(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, JObject layerInterface, int anotherTargetDistance)
   {
   }
   virtual void processPossibleTargetCloser(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, JObject layerInterface, int anotherTargetDistance)
   {
   }
   virtual void setTarget(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, JObject layerInterface, int anotherTargetDistance)
   {
   }
   virtual void setTargetPath(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void setTargetPathIgnoreNewPath(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2)
   {
   }
   virtual void processWaypoint(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, JObject targetLayer, int size)
   {
   }
   virtual void processWaypointTracked(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2)
   {
   }
   virtual void processWaypointTrackedVisit(JObject associatedAdvancedRTSGameLayer, GeographicMapCellPosition geographicMapCellPosition)
   {
   }
   virtual void processWaypointTrackedWithoutProgress(JObject associatedAdvancedRTSGameLayer, JString reason)
   {
   }
   virtual void wander(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void targetDestroyed(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void processTargeting(JObject associatedAdvancedRTSGameLayer, int dx, int dy)
   {
   }
   virtual void processTargetingNonWayPoint(JObject associatedAdvancedRTSGameLayer, int dx, int dy)
   {
   }
   virtual void removeWaypoint(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, JObject waypointLayer, JString reason)
   {
   }
   virtual void removeWaypointList(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, BasicArrayList list)
   {
   }
   virtual void removeWaypointClear(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void clearTarget(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void addWaypointFromUser(JObject associatedAdvancedRTSGameLayer, JObject advancedRTSGameLayer)
   {
   }
   virtual void targetMovedSoRetarget(JObject associatedAdvancedRTSGameLayer)
   {
   }
};

Waypoint2LogHelper Waypoint2LogHelper_instance;

void Waypoint2LogHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   Waypoint2LogHelper_instance = (Waypoint2LogHelper { }).jinit_Waypoint2LogHelper_0();
}

Waypoint2LogHelper Waypoint2LogHelper_getInstance()
{
        return (Waypoint2LogHelper_jclinit(), Waypoint2LogHelper_instance);
}


