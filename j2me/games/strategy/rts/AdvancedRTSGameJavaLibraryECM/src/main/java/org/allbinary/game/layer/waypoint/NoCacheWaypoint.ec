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
// package org.allbinary.game.layer.waypoint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "WaypointBase"
import "BuildingEventListenerInterface"
import "PathFindingLayerInterface"
import "Sound"
import "AllBinaryGameLayerManager"
import "BasicArrayListUtil"
import "BasicArrayList"
import "GeographicMapCellPosition"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "RaceTrackGeographicMap"
import "GeographicMapCellTypeFactory"
import "CustomMapGenerator"
import "PathFindingInfoFactory"
import "PathFindingInfo"
import "PathGenerator"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "RTSLayerEvent"
import "UnitWaypointBehavior"
import "CollidableDestroyableDamageableLayer"

public class NoCacheWaypoint : WaypointBase
{
public:
   JObject ownerLayer;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BuildingEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || WaypointBase::jimplements(jname);
   }
   NoCacheWaypoint jinit_NoCacheWaypoint_2(JObject ownerLayer, Sound sound)
   {
      {
        jinit_WaypointBase_1(sound);
        this.ownerLayer = ownerLayer;
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        WaypointBase::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
   }
   virtual void releaseCachedPaths()
   {
   }
   virtual BasicArrayList getPathsListFromCacheOnly(GeographicMapCellPosition geographicMapCellPosition)
   {
      BasicArrayListUtil jtemp1;
        jtemp1 = BasicArrayListUtil_getInstance();
        return jtemp1.getImmutableInstance();
   }
   virtual BasicArrayList getPathsListRunnable(GeographicMapCellPosition geographicMapCellPosition)
   {
        return this.createPaths(geographicMapCellPosition);
   }
   virtual GeographicMapCellPosition getEndGeographicMapCellPosition(GeographicMapCellPosition startGeographicMapCellPosition)
   {
      BasicArrayListUtil jtemp2;
        BasicArrayList endList;
        GeographicMapCellPosition endGeographicMapCellPosition;
        endList = ((BasicArrayList)((void * (*)(void *))JR_method(this.ownerLayer, "getEndGeographicMapCellPositionList"))(this.ownerLayer));
        jtemp2 = BasicArrayListUtil_getInstance();
        endGeographicMapCellPosition = ((GeographicMapCellPosition)(jtemp2.getRandom(endList)));
        if (startGeographicMapCellPosition == endGeographicMapCellPosition) {
            { int index; for (index = endList.size() - 1; index >= 0; index--) {
                endGeographicMapCellPosition = ((GeographicMapCellPosition)(endList.get_(index)));
                if (startGeographicMapCellPosition != endGeographicMapCellPosition) {
                    break;
                }
            } }
        }
        return endGeographicMapCellPosition;
   }
   BasicArrayList createPaths(GeographicMapCellPosition startGeographicMapCellPosition)
   {
      BasicArrayListUtil jtemp3;
      BasicArrayListUtil jtemp4;
      PathFindingInfoFactory jtemp5;
      PathGenerator jtemp6;
        GeographicMapCellPosition endGeographicMapCellPosition;
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        RaceTrackGeographicMap raceTrackGeographicMap;
        GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
        CustomMapGenerator customMapGenerator;
        int * * customMapArray;
        PathFindingInfo pathFindingInfo;
        BasicArrayList list;
        endGeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition);
        if (endGeographicMapCellPosition == null) {
            jtemp3 = BasicArrayListUtil_getInstance();
            return jtemp3.getImmutableInstance();
        }
        if (startGeographicMapCellPosition == endGeographicMapCellPosition) {
            if (((bool (*)(void *))JR_method(this.ownerLayer, "shouldHandleStartSameAsEnd"))(this.ownerLayer)) {
                jtemp4 = BasicArrayListUtil_getInstance();
                return jtemp4.getImmutableInstance();
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Start should not be End: ")), JR_ofObject(endGeographicMapCellPosition))));
            }
        }
        geographicMapCompositeInterface = ((JObject)(this.allBinaryGameLayerManagerP));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        raceTrackGeographicMap = ((RaceTrackGeographicMap)(geographicMapInterface));
        raceTrackGeographicMapCellTypeFactory = raceTrackGeographicMap.getGeographicMapCellTypeFactory();
        customMapGenerator = ((CustomMapGenerator)(raceTrackGeographicMap.getCustomMapGenerator()));
        customMapGenerator.copyMapIntoCustomMap();
        customMapArray = (void *)(customMapGenerator.getCustomMapArray());
        customMapArray[JR_index((void *)(customMapArray), startGeographicMapCellPosition.getRow())][startGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getStartType();
        customMapArray[JR_index((void *)(customMapArray), endGeographicMapCellPosition.getRow())][endGeographicMapCellPosition.getColumn()] = raceTrackGeographicMapCellTypeFactory.getEndType();
        jtemp5 = PathFindingInfoFactory_getInstance();
        pathFindingInfo = jtemp5.getInstancePathFindingInfo(raceTrackGeographicMap, (void *)(customMapArray));
        jtemp6 = PathGenerator_getInstance();
        list = jtemp6.getInstanceNoCache(geographicMapInterface, pathFindingInfo, 2);
        if (list.size() < 1) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Path may have been cleared by clearing caching")));
        }
        return list;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp7;
        jtemp7 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp7.PERFORMANCE_MESSAGE, this);
   }
   virtual void onBuildingEvent(RTSLayerEvent event)
   {
   }
   virtual void reset()
   {
      BasicArrayList jtemp8;
        jtemp8 = this.getConnectedWaypointList();
        jtemp8.clear();
   }
   virtual void visit(JObject unitLayer)
   {
      BasicArrayList jtemp9;
      BasicArrayList jtemp10;
      BasicArrayList jtemp11;
      BasicArrayList jtemp12;
        int size;
        if (((Group *)((void * (*)(void *))JR_method(unitLayer, "getGroupInterface"))(unitLayer))[0] != ((Group *)((void * (*)(void *))JR_method(this.ownerLayer, "getGroupInterface"))(this.ownerLayer))[0]) {
            return;
        }
        jtemp9 = this.getConnectedWaypointList();
        size = jtemp9.size();
        if (size > 0) {
            UnitWaypointBehavior unitWaypointBehavior;
            unitWaypointBehavior = ((UnitWaypointBehavior)(((WaypointBehaviorBase)((void * (*)(void *))JR_method(unitLayer, "getWaypointBehavior"))(unitLayer))));
            jtemp12 = this.getConnectedWaypointList();
            while (jtemp12.size() > 0) {
                CollidableDestroyableDamageableLayer rtsLayer;
                jtemp10 = this.getConnectedWaypointList();
                rtsLayer = ((CollidableDestroyableDamageableLayer)(jtemp10.get_(0)));
                if (rtsLayer.isDestroyed()) {
                    jtemp11 = this.getConnectedWaypointList();
                    jtemp11.remove(rtsLayer);
                } else {
                    ((void (*)(void *, void *))JR_method(unitLayer, "handleCost"))(unitLayer, this.ownerLayer);
                    unitWaypointBehavior.insertWaypoint(0, rtsLayer);
                    break;
                }
            }
        }
   }
};


void NoCacheWaypoint_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


