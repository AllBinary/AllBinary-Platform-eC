/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
import "TickableInterface"
import "BasicArrayList"
import "WaypointBase"
import "BasicArrayListS"
import "AllBinaryLayerManager"
import "CollidableDestroyableDamageableLayer"
import "GeographicMapCellPosition"
import "GeographicMapCellHistory"
import "PathFindingLayerInterface"
import "BasicArrayListD"

public class WaypointBehaviorBase : JObject
{
public:
   BasicArrayList ownedWaypointList;
   bool waypointOverridesAttacking;
   WaypointBase waypoint;
   BasicArrayList steeringVisitorList;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TickableInterface") || !strcmp(jname, "NamedInterface") || JObject::jimplements(jname);
   }

   void jfields_WaypointBehaviorBase()
   {
    this.waypointOverridesAttacking = true;
    this.waypoint = (WaypointBase_jclinit(), WaypointBase_NULL_WAYPOINT_BASE);
    this.steeringVisitorList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   WaypointBehaviorBase jinit_WaypointBehaviorBase_0()
   {
      jinit_JObject_0();
      jfields_WaypointBehaviorBase();
      {
        this.ownedWaypointList = (BasicArrayListS { }).jinit_BasicArrayListS_1(1);
      }
      return this;
   }
   virtual JString getName()
   {
        
        return JR_getClass(this).getName();
   }
   virtual bool isRunning()
   {
        return false;
   }
   virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
   {
   }
   virtual BasicArrayList getOwnedWaypointList()
   {
        return this.ownedWaypointList;
   }
   virtual WaypointBase getWaypoint()
   {
        return this.waypoint;
   }
   virtual void setWaypoint(WaypointBase waypoint)
   {
        this.waypoint = waypoint;
   }
   virtual BasicArrayList getSteeringVisitorList()
   {
        return this.steeringVisitorList;
   }
   virtual JString getMovementLogicAsString()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isWaypointListEmptyOrOnlyTargets()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isInSensorRange(CollidableDestroyableDamageableLayer layerInterface, int targetDistance)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual CollidableDestroyableDamageableLayer getCurrentTargetLayerInterface()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString getCurrentTargetingStateString()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isTrackingWaypoint()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual GeographicMapCellPosition getCurrentPathGeographicMapCellPosition()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual GeographicMapCellHistory getCurrentGeographicMapCellHistory()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool isWaypointOverridesAttacking()
   {
        return this.waypointOverridesAttacking;
   }
   virtual GeographicMapCellPosition getNextUnvisitedPathGeographicMapCellPosition()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool needToMove()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setWaypointPathsList(BasicArrayList waypointPathsList)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicArrayList getWaypointPathsList()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setTarget(JObject layerInterface)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setTargetWithDistance(JObject layerInterface, int anotherTargetDistance)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void clearTarget()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void updatePathOnTargetMove(JString reason)
   {
   }
};


void WaypointBehaviorBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


