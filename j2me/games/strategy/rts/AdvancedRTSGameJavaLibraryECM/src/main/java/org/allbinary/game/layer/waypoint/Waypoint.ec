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
import "BasicArrayListUtil"
import "PathFindingLayerInterface"
import "BasicArrayList"
import "Sound"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "AllBinaryTiledLayer"
import "AllBinaryGameLayerManager"
import "BasicGeographicMapExtractedPathsCacheFactory"
import "GeographicMapCellPosition"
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

public class Waypoint : WaypointBase
{
public:
   LogUtil logUtil;
   BasicArrayListUtil basicArrayListUtil;
   JObject ownerLayer;
   BasicArrayList endList;
   BasicArrayList * * paths;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BuildingEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || WaypointBase::jimplements(jname);
   }

   void jfields_Waypoint()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicArrayListUtil = BasicArrayListUtil_getInstance();
    this.endList = this.basicArrayListUtil.getImmutableInstance();
    this.paths = this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY;
   }
   Waypoint jinit_Waypoint_2(JObject ownerLayer, Sound sound)
   {
      {
        jinit_WaypointBase_1(sound);
        jfields_Waypoint();
        this.ownerLayer = ownerLayer;
      }
      return this;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        AllBinaryTiledLayer tiledLayer;
        WaypointBase::setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        geographicMapCompositeInterface = ((JObject)(allBinaryGameLayerManager));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        if (this.paths != this.basicArrayListUtil.NULL_ARRAY_OF_ARRAY) {
            JR_throw((RuntimeException { }).jinit_RuntimeException_0());
        }
        this.endList = ((BasicArrayList)((void * (*)(void *))JR_method(this.ownerLayer, "getEndGeographicMapCellPositionList"))(this.ownerLayer));
        this.paths = ((BasicArrayList * *) JR_newArray2(sizeof(BasicArrayList), 2, tiledLayer.getColumns(), tiledLayer.getRows()));
        this.clearPaths();
   }
   virtual void releaseCachedPaths()
   {
      BasicGeographicMapExtractedPathsCacheFactory jtemp1;
        
        { int columnIndex; for (columnIndex = JR_len(this.paths); --columnIndex >= 0; ) {
            
            { int rowIndex; for (rowIndex = JR_len(this.paths); --rowIndex >= 0; ) {
                BasicArrayList pathsList;
                pathsList = this.paths[JR_index((void *)(this.paths), columnIndex)][rowIndex];
                if (pathsList != this.basicArrayListUtil.getImmutableInstance()) {
                    jtemp1 = BasicGeographicMapExtractedPathsCacheFactory_getInstance();
                    jtemp1.release(pathsList);
                }
            } }
        } }
   }
   virtual BasicArrayList getPathsListFromCacheOnly(GeographicMapCellPosition geographicMapCellPosition)
   {
        return this.paths[JR_index((void *)(this.paths), geographicMapCellPosition.getColumn())][geographicMapCellPosition.getRow()];
   }
   virtual BasicArrayList getPathsListRunnable(GeographicMapCellPosition geographicMapCellPosition)
   {
        BasicArrayList pathsList;
        pathsList = this.paths[JR_index((void *)(this.paths), geographicMapCellPosition.getColumn())][geographicMapCellPosition.getRow()];
        if (pathsList == this.basicArrayListUtil.getImmutableInstance()) {
            pathsList = this.createPaths(geographicMapCellPosition);
            this.paths[JR_index((void *)(this.paths), geographicMapCellPosition.getColumn())][geographicMapCellPosition.getRow()] = pathsList;
        }
        return pathsList;
   }
   virtual GeographicMapCellPosition getEndGeographicMapCellPosition(GeographicMapCellPosition startGeographicMapCellPosition)
   {
        GeographicMapCellPosition endGeographicMapCellPosition;
        endGeographicMapCellPosition = ((GeographicMapCellPosition)(this.basicArrayListUtil.getRandom(this.endList)));
        if (startGeographicMapCellPosition == endGeographicMapCellPosition) {
            { int index; for (index = this.endList.size() - 1; index >= 0; index--) {
                endGeographicMapCellPosition = ((GeographicMapCellPosition)(this.endList.get_(index)));
                if (startGeographicMapCellPosition != endGeographicMapCellPosition) {
                    break;
                }
            } }
        }
        return endGeographicMapCellPosition;
   }
   BasicArrayList createPaths(GeographicMapCellPosition startGeographicMapCellPosition)
   {
      PathFindingInfoFactory jtemp4;
      PathGenerator jtemp5;
        GeographicMapCellPosition endGeographicMapCellPosition;
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        RaceTrackGeographicMap raceTrackGeographicMap;
        GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
        CustomMapGenerator customMapGenerator;
        int * * customMapArray;
        PathFindingInfo pathFindingInfo;
        BasicArrayList list;
        if (this.endList.size() == 0) {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        endGeographicMapCellPosition = this.getEndGeographicMapCellPosition(startGeographicMapCellPosition);
        if (endGeographicMapCellPosition == null) {
            return this.basicArrayListUtil.getImmutableInstance();
        }
        if (startGeographicMapCellPosition == endGeographicMapCellPosition) {
            if (((bool (*)(void *))JR_method(this.ownerLayer, "shouldHandleStartSameAsEnd"))(this.ownerLayer)) {
                return this.basicArrayListUtil.getImmutableInstance();
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Start should not be End: ")), JR_ofInt(this.endList.size()))));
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
        jtemp4 = PathFindingInfoFactory_getInstance();
        pathFindingInfo = jtemp4.getInstancePathFindingInfo(raceTrackGeographicMap, (void *)(customMapArray));
        jtemp5 = PathGenerator_getInstance();
        list = jtemp5.getInstanceNoCache(geographicMapInterface, pathFindingInfo, 2);
        if (list.size() < 1) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Path may have been cleared by clearing caching")));
        }
        return list;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp6;
        jtemp6 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp6.PERFORMANCE_MESSAGE, this);
   }
   virtual void onBuildingEvent(RTSLayerEvent event)
   {
        this.clearPaths();
   }
   void clearPaths()
   {
        
        { int columnIndex; for (columnIndex = JR_len(this.paths); --columnIndex >= 0; ) {
            
            { int rowIndex; for (rowIndex = JR_len(this.paths); --rowIndex >= 0; ) {
                this.paths[JR_index((void *)(this.paths), columnIndex)][rowIndex] = this.basicArrayListUtil.getImmutableInstance();
            } }
        } }
   }
   virtual void reset()
   {
      BasicArrayList jtemp9;
        jtemp9 = this.getConnectedWaypointList();
        jtemp9.clear();
        this.releaseCachedPaths();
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


void Waypoint_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


