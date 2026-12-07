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
import "LogUtil"
import "RTSLayerEvent"
import "NullPathFindingLayer"
import "BasicArrayList"
import "UnitWaypointBehavior"
import "RTSLayer"
import "PrimaryWaypointHelper"
import "PathFindingLayerInterface"
import "CommonStrings"
import "UnitLayer"
import "AdvancedRTSGameLayer"

public class AssignWaypointsUtil : JObject
{
public:
   LogUtil logUtil;
   RTSLayerEvent WAYPOINT_EVENT;

   void jfields_AssignWaypointsUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.WAYPOINT_EVENT = (RTSLayerEvent { }).jinit_RTSLayerEvent_1((NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER));
   }

   AssignWaypointsUtil jinit_AssignWaypointsUtil_0()
   {
      jinit_JObject_0();
      jfields_AssignWaypointsUtil();
      return this;
   }
   virtual void set_(UnitLayer unitLayer, AdvancedRTSGameLayer ownerAdvancedRTSGameLayer)
   {
      WaypointBehaviorBase jtemp1;
      PrimaryWaypointHelper jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList list;
            UnitWaypointBehavior unitWaypointBehavior;
            JObject waypointLayer;
            jtemp1 = ownerAdvancedRTSGameLayer.getWaypointBehavior();
            list = jtemp1.getOwnedWaypointList();
            unitWaypointBehavior = ((UnitWaypointBehavior)(unitLayer.getWaypointBehavior()));
            { int index; for (index = list.size() - 1; index >= 0; index--) {
                RTSLayer ownedWaypointLayer;
                ownedWaypointLayer = ((RTSLayer)(list.get_(index)));
                this.WAYPOINT_EVENT.setRtsLayer(ownedWaypointLayer);
                unitWaypointBehavior.onWaypointEvent(this.WAYPOINT_EVENT);
            } }
            jtemp2 = PrimaryWaypointHelper_getInstance();
            waypointLayer = jtemp2.getWaypointLayer();
            if (waypointLayer != (NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER)) {
                this.WAYPOINT_EVENT.setRtsLayer(waypointLayer);
                unitWaypointBehavior.onWaypointEvent(this.WAYPOINT_EVENT);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("set"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

AssignWaypointsUtil AssignWaypointsUtil_instance;

void AssignWaypointsUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AssignWaypointsUtil_instance = (AssignWaypointsUtil { }).jinit_AssignWaypointsUtil_0();
}

AssignWaypointsUtil AssignWaypointsUtil_getInstance()
{
        return (AssignWaypointsUtil_jclinit(), AssignWaypointsUtil_instance);
}


