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
import "Waypoint"
import "SmallIntegerSingletonFactory"
import "WorkSound"
import "PathFindingLayerInterface"
import "BasicArrayList"
import "GeologicalGeographicMapCellPosition"
import "GeologicalResource"
import "WaypointInfoHudPaintable"
import "UnitWaypointBehavior"
import "RTSLayer"
import "UnitLayer"

public class WorkWaypoint : Waypoint
{
public:
   WorkWaypoint jinit_WorkWaypoint_1(JObject ownerLayer)
   {
      {
        jinit_Waypoint_2(ownerLayer, WorkSound_getInstance());
      }
      return this;
   }
   virtual void visit(UnitLayer unitLayer)
   {
      BasicArrayList jtemp2;
      GeographicMapCellPositionAreaBase jtemp3;
      BasicArrayList jtemp5;
      BasicArrayList jtemp6;
      BasicArrayList jtemp7;
        int size;
        if (unitLayer.getGroupInterface()[0] != ((Group *)((void * (*)(void *))JR_method(this.ownerLayer, "getGroupInterface"))(this.ownerLayer))[0]) {
            return;
        }
        jtemp2 = this.getConnectedWaypointList();
        size = jtemp2.size();
        if (size > 0) {
            BasicArrayList occupyList;
            bool outOfResources;
            GeologicalGeographicMapCellPosition geologicalGeographicMapCellPosition;
            GeologicalResource geologicalResource;
            WaypointInfoHudPaintable waypointInfoHudPaintable;
            jtemp3 = ((GeographicMapCellPositionAreaBase)((void * (*)(void *))JR_method(this.ownerLayer, "getGeographicMapCellPositionArea"))(this.ownerLayer));
            occupyList = jtemp3.getOccupyingGeographicMapCellPositionList();
            outOfResources = true;
            geologicalGeographicMapCellPosition = null;
            geologicalResource = null;
            
            { int index; for (index = occupyList.size(); --index >= 0; ) {
                geologicalGeographicMapCellPosition = ((GeologicalGeographicMapCellPosition)(occupyList.get_(index)));
                geologicalResource = geologicalGeographicMapCellPosition.getGeologicalResource();
                if (geologicalResource.getTotal() >= 1) {
                    int maxResourceLoad;
                    outOfResources = false;
                    maxResourceLoad = ((int) unitLayer.getMaxResourceLoad());
                    geologicalResource.remove(maxResourceLoad);
                    unitLayer.setLoad(maxResourceLoad);
                }
            } }
            waypointInfoHudPaintable = ((WaypointInfoHudPaintable)(((SelectionHudPaintable)((void * (*)(void *))JR_method(this.ownerLayer, "getHudPaintable"))(this.ownerLayer))));
            if (this.ownerLayer == waypointInfoHudPaintable.getRtsLayer()) {
                waypointInfoHudPaintable.updateSelectionInfo();
            }
            if (!outOfResources) {
                UnitWaypointBehavior unitWaypointBehavior;
                RTSLayer rtsLayer;
                unitWaypointBehavior = ((UnitWaypointBehavior)(unitLayer.getWaypointBehavior()));
                rtsLayer = null;
                jtemp7 = this.getConnectedWaypointList();
                while (jtemp7.size() > 0) {
                    jtemp5 = this.getConnectedWaypointList();
                    rtsLayer = ((RTSLayer)(jtemp5.get_(0)));
                    if (rtsLayer.isDestroyed()) {
                        jtemp6 = this.getConnectedWaypointList();
                        jtemp6.remove(rtsLayer);
                    } else {
                        unitWaypointBehavior.insertWaypoint(0, rtsLayer);
                        break;
                    }
                }
            }
        }
   }
   virtual int getType()
   {
        return 2;
   }
};

Integer WorkWaypoint_ID;

void WorkWaypoint_jclinit()
{
   static bool jdone = false;
      SmallIntegerSingletonFactory jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = SmallIntegerSingletonFactory_getInstance();
    
   WorkWaypoint_ID = jtemp1.getAt(25);
}


