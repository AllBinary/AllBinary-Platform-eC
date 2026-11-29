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
import "BasicArrayList"
import "CollidableDestroyableDamageableLayer"
import "WaypointBehaviorBase"
import "GeographicMapCellPosition"

public class WaypointLogHelper : JObject
{
public:

   WaypointLogHelper jinit_WaypointLogHelper_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void onWaypointEvent(JObject associatedAdvancedRTSGameLayer, JObject advancedRTSGameLayer)
   {
   }
   virtual void addWaypointFromBuilding(JObject associatedAdvancedRTSGameLayer, JObject advancedRTSGameLayer)
   {
   }
   virtual void addWaypointFromBuildingList(JObject associatedAdvancedRTSGameLayer, JObject advancedRTSGameLayer, BasicArrayList list)
   {
   }
   virtual void insertWaypoint(JObject associatedAdvancedRTSGameLayer, int index, CollidableDestroyableDamageableLayer rtsLayer, JString waypointName)
   {
   }
   virtual void insertWaypointList(JObject associatedAdvancedRTSGameLayer, int index, CollidableDestroyableDamageableLayer rtsLayer, JString waypointName, BasicArrayList list)
   {
   }
   virtual void setRandomGeographicMapCellHistoryList(JObject associatedAdvancedRTSGameLayer, BasicArrayList pathsList)
   {
   }
   virtual void moveAwayFromBuilding(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void needToMove(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior)
   {
   }
   virtual void setRandomGeographicMapCellHistory(JObject associatedAdvancedRTSGameLayer)
   {
   }
   virtual void setCurrentPathGeographicMapCellPosition(JObject associatedAdvancedRTSGameLayer, GeographicMapCellPosition existingCurrentPathGeographicMapCellPosition, GeographicMapCellPosition currentPathGeographicMapCellPosition)
   {
   }
   virtual void setNextUnvisitedPathGeographicMapCellPosition(JObject associatedAdvancedRTSGameLayer, GeographicMapCellPosition existingNextUnvisitedPathGeographicMapCellPosition, GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition)
   {
   }
};

WaypointLogHelper WaypointLogHelper_instance;

void WaypointLogHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WaypointLogHelper_instance = (WaypointLogHelper { }).jinit_WaypointLogHelper_0();
}

WaypointLogHelper WaypointLogHelper_getInstance()
{
        return (WaypointLogHelper_jclinit(), WaypointLogHelper_instance);
}


