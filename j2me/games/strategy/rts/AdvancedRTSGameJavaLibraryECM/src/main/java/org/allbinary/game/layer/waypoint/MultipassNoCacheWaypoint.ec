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
import "LogUtil"
import "PathFindingLayerInterface"
import "Sound"
import "AllBinaryGameLayerManager"
import "GeographicMapCellPosition"
import "PathFindingInfo"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "RaceTrackGeographicMap"
import "GeographicMapCellTypeFactory"
import "CustomMapGenerator"
import "PathFindingInfoFactory"
import "BasicArrayListUtil"
import "PathGenerator"
import "BasicArrayList"
import "CommonStrings"
import "MultipassState"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "RTSLayerEvent"
import "UnitWaypointBehavior"
import "CollidableDestroyableDamageableLayer"

public class MultipassNoCacheWaypoint : WaypointBase
{
public:
   LogUtil logUtil;
   JObject ownerLayer;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BuildingEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || WaypointBase::jimplements(jname);
   }

   void jfields_MultipassNoCacheWaypoint()
   {
    this.logUtil = LogUtil_getInstance();
   }
   MultipassNoCacheWaypoint jinit_MultipassNoCacheWaypoint_2(JObject ownerLayer, Sound sound)
   {
      {
        jinit_WaypointBase_1(sound);
        jfields_MultipassNoCacheWaypoint();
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
   virtual PathFindingInfo getPathFindingInfo(GeographicMapCellPosition geographicMapCellPosition)
   {
      PathFindingInfoFactory jtemp1;
        GeographicMapCellPosition startGeographicMapCellPosition;
        GeographicMapCellPosition endGeographicMapCellPosition;
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        RaceTrackGeographicMap raceTrackGeographicMap;
        GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
        CustomMapGenerator customMapGenerator;
        int * * customMapArray;
        PathFindingInfo pathFindingInfo;
        startGeographicMapCellPosition = geographicMapCellPosition;
        endGeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition);
        if (endGeographicMapCellPosition == null) {
            return (PathFindingInfo_jclinit(), PathFindingInfo_NULL_PATH_FINDING_INFO);
        }
        if (startGeographicMapCellPosition == endGeographicMapCellPosition) {
            if (((bool (*)(void *))JR_method(this.ownerLayer, "shouldHandleStartSameAsEnd"))(this.ownerLayer)) {
                return (PathFindingInfo_jclinit(), PathFindingInfo_NULL_PATH_FINDING_INFO);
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
        jtemp1 = PathFindingInfoFactory_getInstance();
        pathFindingInfo = jtemp1.getInstancePathFindingInfo(raceTrackGeographicMap, (void *)(customMapArray));
        return pathFindingInfo;
   }
   virtual BasicArrayList getPathsList(GeographicMapCellPosition geographicMapCellPosition, PathFindingInfo pathFindingInfo, MultipassState multipassState)
   {
      BasicArrayListUtil jtemp2;
      PathGenerator jtemp3;
      BasicArrayListUtil jtemp4;
      BasicArrayListUtil jtemp5;
      BasicArrayListUtil jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject geographicMapCompositeInterface;
            BasicGeographicMap geographicMapInterface;
            BasicArrayList list;
            if (pathFindingInfo == null) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("pathFindingInfo: ")), JR_ofObject(pathFindingInfo)), this, JR_lit("getPathsList"));
                jtemp2 = BasicArrayListUtil_getInstance();
                { BasicArrayList jreturnValue = jtemp2.getImmutableInstance(); JR_pop(&jtry1); return jreturnValue; }
            }
            geographicMapCompositeInterface = ((JObject)(this.allBinaryGameLayerManagerP));
            geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
            jtemp3 = PathGenerator_getInstance();
            list = jtemp3.createN(geographicMapInterface, pathFindingInfo, 2, multipassState);
            jtemp4 = BasicArrayListUtil_getInstance();
            if (list != null && list != jtemp4.getImmutableInstance()) {
                if (list.size() < 1) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("Path may have been cleared by clearing caching")));
                }
                { BasicArrayList jreturnValue = list; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp5 = BasicArrayListUtil_getInstance();
            { BasicArrayList jreturnValue = jtemp5.getImmutableInstance(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("getPathsList"), e);
            jtemp6 = BasicArrayListUtil_getInstance();
            return jtemp6.getImmutableInstance();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual GeographicMapCellPosition getEndGeographicMapCellPosition(GeographicMapCellPosition startGeographicMapCellPosition)
   {
      BasicArrayListUtil jtemp7;
        BasicArrayList endList;
        GeographicMapCellPosition endGeographicMapCellPosition;
        endList = ((BasicArrayList)((void * (*)(void *))JR_method(this.ownerLayer, "getEndGeographicMapCellPositionList"))(this.ownerLayer));
        jtemp7 = BasicArrayListUtil_getInstance();
        endGeographicMapCellPosition = ((GeographicMapCellPosition)(jtemp7.getRandom(endList)));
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
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp8;
        jtemp8 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp8.PERFORMANCE_MESSAGE, this);
   }
   virtual void onBuildingEvent(RTSLayerEvent event)
   {
   }
   virtual void reset()
   {
      BasicArrayList jtemp9;
        jtemp9 = this.getConnectedWaypointList();
        jtemp9.clear();
   }
   virtual void visit(JObject unitLayer)
   {
      BasicArrayList jtemp10;
      BasicArrayList jtemp11;
      BasicArrayList jtemp12;
      BasicArrayList jtemp13;
        int size;
        if (((Group *)((void * (*)(void *))JR_method(unitLayer, "getGroupInterface"))(unitLayer))[0] != ((Group *)((void * (*)(void *))JR_method(this.ownerLayer, "getGroupInterface"))(this.ownerLayer))[0]) {
            return;
        }
        jtemp10 = this.getConnectedWaypointList();
        size = jtemp10.size();
        if (size > 0) {
            UnitWaypointBehavior unitWaypointBehavior;
            unitWaypointBehavior = ((UnitWaypointBehavior)(((WaypointBehaviorBase)((void * (*)(void *))JR_method(unitLayer, "getWaypointBehavior"))(unitLayer))));
            jtemp13 = this.getConnectedWaypointList();
            while (jtemp13.size() > 0) {
                CollidableDestroyableDamageableLayer rtsLayer;
                jtemp11 = this.getConnectedWaypointList();
                rtsLayer = ((CollidableDestroyableDamageableLayer)(jtemp11.get_(0)));
                if (rtsLayer.isDestroyed()) {
                    jtemp12 = this.getConnectedWaypointList();
                    jtemp12.remove(rtsLayer);
                } else {
                    ((void (*)(void *, void *))JR_method(unitLayer, "handleCost"))(unitLayer, this.ownerLayer);
                    unitWaypointBehavior.insertWaypoint(0, rtsLayer);
                    break;
                }
            }
        }
   }
};


void MultipassNoCacheWaypoint_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


