/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "PathFindingLayerInterface"
import "BasicArrayList"
import "GeographicMapCellPositionAreaBase"
import "SelectionHudPaintable"
import "RTSLayer2LogHelper"
import "GeographicMapCellHistory"
import "GeographicMapCellPosition"
import "AllBinaryLayer"
import "TrackingEvent"
import "CaptionAnimationHelperBase"
import "WaypointBehaviorBase"
import "WaypointLogHelper"
import "Waypoint2LogHelper"
import "WaypointRunnableLogHelper"
import "Group"

public class NullPathFindingLayer : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PathFindingLayerInterface") || !strcmp(jname, "WaypointLayerInterface") || !strcmp(jname, "GameKeyEventSourceInterface") || !strcmp(jname, "GroupInterfaceCompositeInterface") || !strcmp(jname, "DestroyableInterface") || !strcmp(jname, "NamedInterface") || JObject::jimplements(jname);
   }

   NullPathFindingLayer jinit_NullPathFindingLayer_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JString getName()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicArrayList getEndGeographicMapCellPositionList()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool shouldHandleStartSameAsEnd()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual GeographicMapCellPositionAreaBase getGeographicMapCellPositionArea()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual SelectionHudPaintable getHudPaintable()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void handleCost(JObject ownerLayer)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getParentLayer()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual RTSLayer2LogHelper getRTSLayer2LogHelper()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setTarget(JObject targetGameLayer)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void init(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList geographicMapCellPositionBasicArrayList)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicArrayList getMoveOutOfBuildAreaPath(GeographicMapCellPosition geographicMapCellPosition)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setClosestGeographicMapCellHistory(BasicArrayList pathsList)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void teleportTo(GeographicMapCellPosition geographicMapCellPosition)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setLoad(int resource)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicArrayList getSurroundingGeographicMapCellPositionList()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isSelected()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool shouldAddWaypointFromBuilding()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isShowMoreCaptionStates()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void trackTo(JString reason)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void trackToDXY(int dx, int dy)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual TrackingEvent getTrackingEvent()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void allStop()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isWaypointListEmptyOrOnlyTargets()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual GeographicMapCellPosition getCurrentGeographicMapCellPosition()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual GeographicMapCellPosition getTopLeftGeographicMapCellPosition()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual CaptionAnimationHelperBase getCaptionAnimationHelper()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual WaypointBehaviorBase getWaypointBehavior()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual WaypointLogHelper getWaypointLogHelper()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual Waypoint2LogHelper getWaypoint2LogHelper()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual WaypointRunnableLogHelper getWaypointRunnableLogHelper()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual Group * getGroupInterface()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isDestroyed()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getSourceId()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

NullPathFindingLayer NullPathFindingLayer_NULL_PATH_FINDING_LAYER;

void NullPathFindingLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullPathFindingLayer_NULL_PATH_FINDING_LAYER = (NullPathFindingLayer { }).jinit_NullPathFindingLayer_0();
}


