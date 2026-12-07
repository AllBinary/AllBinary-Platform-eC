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
import "Waypoint2LogHelper"
import "LogUtil"
import "CommonSeps"
import "PositionStrings"
import "StringUtil"
import "StringMaker"
import "PathFindingLayerInterface"
import "CollidableDestroyableDamageableLayer"
import "WaypointBehaviorBase"
import "GeographicMapCellPosition"
import "BasicArrayList"

public class Waypoint2SelectedLogHelper : Waypoint2LogHelper
{
public:
   LogUtil logUtil;
   CommonSeps commonSeps;
   PositionStrings positionStrings;
   StringUtil stringUtil;
   JString ENEMY_POSSIBLE_TARGET;
   JString CLOSE_RANGE;
   JString SENSOR_RANGE;
   JString ONLY_TARGETS;
   JString SHORTER_THAN_CURRENT_TARGET_DISTANCE;
   JString CURRENT_TARGET_DESTROYED;
   JString CURRENT_TARGET_NOT_AVAILABLE;
   JString PROCESS_POSSIBLE_TARGET;

   void jfields_Waypoint2SelectedLogHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.positionStrings = PositionStrings_getInstance();
    this.stringUtil = StringUtil_getInstance();
    this.ENEMY_POSSIBLE_TARGET = JR_lit(" Enemy Possible Target: ");
    this.CLOSE_RANGE = JR_lit("closeRange: ");
    this.SENSOR_RANGE = JR_lit(" sensorRange: ");
    this.ONLY_TARGETS = JR_lit(" Only Targets: ");
    this.SHORTER_THAN_CURRENT_TARGET_DISTANCE = JR_lit(" isShorterThanCurrentTargetDistance: ");
    this.CURRENT_TARGET_DESTROYED = JR_lit(" isCurrentTargetDestroyed: ");
    this.CURRENT_TARGET_NOT_AVAILABLE = JR_lit(" isCurrentTargetNotAvailable: ");
    this.PROCESS_POSSIBLE_TARGET = JR_lit("selected: processPossibleTarget1");
   }

   Waypoint2SelectedLogHelper jinit_Waypoint2SelectedLogHelper_0()
   {
      jinit_Waypoint2LogHelper_0();
      jfields_Waypoint2SelectedLogHelper();
      return this;
   }
   virtual void initRange(JObject associatedAdvancedRTSGameLayer, int closeRange, int sensorRange)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(this.CLOSE_RANGE);
        stringBuffer.appendint(closeRange);
        stringBuffer.append(this.SENSOR_RANGE);
        stringBuffer.appendint(sensorRange);
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: initRange"));
   }
   virtual void processPossibleTarget(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, JObject layerInterface, int anotherTargetDistance, bool isShorterThanCurrentTargetDistance, bool isCurrentTargetDestroyed)
   {
        if (waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets() && waypointBehaviorBase.isInSensorRange(((CollidableDestroyableDamageableLayer)(layerInterface)), anotherTargetDistance)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
            stringBuffer.append(this.ONLY_TARGETS);
            stringBuffer.appendboolean(waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets());
            stringBuffer.append(this.SHORTER_THAN_CURRENT_TARGET_DISTANCE);
            stringBuffer.appendboolean(isShorterThanCurrentTargetDistance);
            stringBuffer.append(this.CURRENT_TARGET_DESTROYED);
            stringBuffer.appendboolean(isCurrentTargetDestroyed);
            stringBuffer.append(this.CURRENT_TARGET_NOT_AVAILABLE);
            stringBuffer.appendboolean((waypointBehaviorBase.getCurrentTargetLayerInterface() == null));
            this.logUtil.putF(stringBuffer.toString(), this, this.PROCESS_POSSIBLE_TARGET);
        }
   }
   virtual void processSetTarget(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, JObject layerInterface, int anotherTargetDistance)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString());
        stringBuffer.append(this.ENEMY_POSSIBLE_TARGET);
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(layerInterface, "getName"))(layerInterface)));
        stringBuffer.append(JR_lit(" anotherTargetDistance: "));
        stringBuffer.appendint(anotherTargetDistance);
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: processPossibleTarget2"));
   }
   virtual void processPossibleTargetCloser(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, JObject layerInterface, int anotherTargetDistance)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString());
        stringBuffer.append(this.ENEMY_POSSIBLE_TARGET);
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(layerInterface, "getName"))(layerInterface)));
        stringBuffer.append(JR_lit(" anotherTargetDistance: "));
        stringBuffer.appendint(anotherTargetDistance);
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: processPossibleTarget3"));
   }
   virtual void setTarget(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, JObject layerInterface, int anotherTargetDistance)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointBehaviorBase.getName());
        stringBuffer.append(JR_lit(" targeting: "));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(layerInterface, "getName"))(layerInterface)));
        stringBuffer.append(JR_lit(" at: "));
        stringBuffer.appendint(anotherTargetDistance);
        stringBuffer.append(JR_lit(" instead of: "));
        stringBuffer.append(waypointBehaviorBase.getCurrentTargetingStateString());
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: setTarget"));
   }
   virtual void setTargetPath(JObject associatedAdvancedRTSGameLayer)
   {
        this.logUtil.putF(JR_lit("Target Destroyed"), this, JR_lit("selected: setTargetPath"));
   }
   virtual void setTargetPathIgnoreNewPath(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase)
   {
      CollidableDestroyableDamageableLayer jtemp1;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(JR_lit(" Set Path To Target: "));
        jtemp1 = waypointBehaviorBase.getCurrentTargetLayerInterface();
        stringBuffer.append(jtemp1.getName());
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.stringUtil.toString1(waypointBehaviorBase.getCurrentTargetLayerInterface()));
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: setTargetPath"));
   }
   virtual void processWaypoint(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, JObject targetLayer, int size)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(JR_lit(" Size: "));
        stringBuffer.appendint(size);
        stringBuffer.append(JR_lit(" Waypoint: "));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(targetLayer, "getName"))(targetLayer)));
        stringBuffer.append(JR_lit(" Target: "));
        stringBuffer.append(this.stringUtil.toString1(waypointBehaviorBase.getCurrentTargetLayerInterface()));
        stringBuffer.append(JR_lit(" isTrackingWaypoint: "));
        stringBuffer.appendboolean(waypointBehaviorBase.isTrackingWaypoint());
        stringBuffer.append(JR_lit(" WaypointOverridesAttacking: "));
        stringBuffer.appendboolean(waypointBehaviorBase.isWaypointOverridesAttacking());
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: processWaypoint"));
   }
   virtual void processWaypointTracked(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase)
   {
      GeographicMapCellHistory jtemp2;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(JR_lit(" currentPathGeographicMapCellPosition: "));
        stringBuffer.append(this.stringUtil.toString1(waypointBehaviorBase.getCurrentPathGeographicMapCellPosition()));
        stringBuffer.append(JR_lit(" nextUnvisitedPathGeographicMapCellPosition: "));
        stringBuffer.append(this.stringUtil.toString1(waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()));
        stringBuffer.append(JR_lit(" Tracked: "));
        jtemp2 = waypointBehaviorBase.getCurrentGeographicMapCellHistory();
        stringBuffer.append(this.stringUtil.toString1(jtemp2.getTracked()));
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: processWaypoint"));
   }
   virtual void processWaypointTrackedVisit(JObject associatedAdvancedRTSGameLayer, GeographicMapCellPosition geographicMapCellPosition)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(JR_lit(" Visited: "));
        stringBuffer.append(this.stringUtil.toString1(geographicMapCellPosition));
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: processWaypoint"));
   }
   virtual void processWaypointTrackedWithoutProgress(JObject associatedAdvancedRTSGameLayer, JString reason)
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp3 = jtemp4.append(reason);
        this.logUtil.putF(jtemp3.toString(), this, JR_lit("turnTo"));
   }
   virtual void wander(JObject associatedAdvancedRTSGameLayer)
   {
        this.logUtil.putF(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)), this, JR_lit("wander"));
   }
   virtual void targetDestroyed(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
        jtemp8 = (StringMaker { }).jinit_StringMaker_0();
        jtemp7 = jtemp8.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp6 = jtemp7.append(JR_lit(" Target Destroyed"));
        this.logUtil.putF(jtemp6.toString(), this, JR_lit("selected: processTargeting"));
   }
   virtual void processTargeting(JObject associatedAdvancedRTSGameLayer, int dx, int dy)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: processTargeting"));
   }
   virtual void processTargetingNonWayPoint(JObject associatedAdvancedRTSGameLayer, int dx, int dy)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(JR_lit(" Targeting Non Waypoint "));
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: processTargeting"));
   }
   virtual void removeWaypoint(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, JObject waypointLayer, JString reason)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(unitWaypointBehavior2.getName());
        stringBuffer.append(JR_lit(" remove: "));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(waypointLayer, "getName"))(waypointLayer)));
        stringBuffer.append(JR_lit(" because: "));
        stringBuffer.append(reason);
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: removeWaypoint"));
   }
   virtual void removeWaypointList(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, BasicArrayList list)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(unitWaypointBehavior2.getName());
        stringBuffer.append(JR_lit(" Waypoints: "));
        stringBuffer.append(this.stringUtil.toString1(list));
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: removeWaypoint"));
   }
   virtual void removeWaypointClear(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
        jtemp11 = (StringMaker { }).jinit_StringMaker_0();
        jtemp10 = jtemp11.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp9 = jtemp10.append(JR_lit(" Clearing removed waypoint"));
        this.logUtil.putF(jtemp9.toString(), this, JR_lit("selected: removeWaypoint"));
   }
   virtual void clearTarget(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
        jtemp14 = (StringMaker { }).jinit_StringMaker_0();
        jtemp13 = jtemp14.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp12 = jtemp13.append(JR_lit(" Cleared Target"));
        this.logUtil.putF(jtemp12.toString(), this, JR_lit("selected: clearTarget"));
   }
   virtual void addWaypointFromUser(JObject associatedAdvancedRTSGameLayer, JObject advancedRTSGameLayer)
   {
      JObject jtemp15;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(JR_lit(" Adding Waypoint to Selected: "));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(advancedRTSGameLayer, "getName"))(advancedRTSGameLayer)));
        if (((JObject)((void * (*)(void *))JR_method(advancedRTSGameLayer, "getParentLayer"))(advancedRTSGameLayer)) != null) {
            stringBuffer.append(JR_lit(" With Parent: "));
            jtemp15 = ((JObject)((void * (*)(void *))JR_method(advancedRTSGameLayer, "getParentLayer"))(advancedRTSGameLayer));
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(jtemp15, "getName"))(jtemp15)));
        }
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: onWaypointEvent"));
   }
   virtual void targetMovedSoRetarget(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
        jtemp18 = (StringMaker { }).jinit_StringMaker_0();
        jtemp17 = jtemp18.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp16 = jtemp17.append(JR_lit(" - target moved so retargeting"));
        this.logUtil.putF(jtemp16.toString(), this, JR_lit("turnTo"));
   }
};

Waypoint2SelectedLogHelper Waypoint2SelectedLogHelper_instanceC;

void Waypoint2SelectedLogHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   Waypoint2SelectedLogHelper_instanceC = (Waypoint2SelectedLogHelper { }).jinit_Waypoint2SelectedLogHelper_0();
}

Waypoint2LogHelper Waypoint2SelectedLogHelper_getInstance()
{
        return (Waypoint2SelectedLogHelper_jclinit(), Waypoint2SelectedLogHelper_instanceC);
}


