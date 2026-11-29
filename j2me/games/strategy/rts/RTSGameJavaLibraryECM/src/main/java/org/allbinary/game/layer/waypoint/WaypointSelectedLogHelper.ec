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
import "WaypointLogHelper"
import "LogUtil"
import "CommonSeps"
import "StringUtil"
import "StringMaker"
import "PathFindingLayerInterface"
import "BasicArrayList"
import "CollidableDestroyableDamageableLayer"
import "CommonLabels"
import "WaypointBehaviorBase"
import "GeographicMapCellPosition"

public class WaypointSelectedLogHelper : WaypointLogHelper
{
public:
   LogUtil logUtil;
   CommonSeps commonSeps;
   StringUtil stringUtil;

   void jfields_WaypointSelectedLogHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.stringUtil = StringUtil_getInstance();
   }

   WaypointSelectedLogHelper jinit_WaypointSelectedLogHelper_0()
   {
      jinit_WaypointLogHelper_0();
      jfields_WaypointSelectedLogHelper();
      return this;
   }
   virtual void onWaypointEvent(JObject associatedAdvancedRTSGameLayer, JObject advancedRTSGameLayer)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(JR_lit(" onWaypointEvent: "));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(advancedRTSGameLayer, "getName"))(advancedRTSGameLayer)));
        if (((JObject)((void * (*)(void *))JR_method(advancedRTSGameLayer, "getParentLayer"))(advancedRTSGameLayer)) != null) {
            stringBuffer.append(JR_lit(" With Parent: "));
            
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(advancedRTSGameLayer, "getParentLayer"))(advancedRTSGameLayer)), "getName"))(((JObject)((void * (*)(void *))JR_method(advancedRTSGameLayer, "getParentLayer"))(advancedRTSGameLayer)))));
        }
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("onWaypointEvent"));
   }
   virtual void addWaypointFromBuilding(JObject associatedAdvancedRTSGameLayer, JObject advancedRTSGameLayer)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(JR_lit(" Adding Waypoint: "));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(advancedRTSGameLayer, "getName"))(advancedRTSGameLayer)));
        if (((JObject)((void * (*)(void *))JR_method(advancedRTSGameLayer, "getParentLayer"))(advancedRTSGameLayer)) != null) {
            stringBuffer.append(JR_lit(" With Parent: "));
            
            stringBuffer.append(((JString)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(advancedRTSGameLayer, "getParentLayer"))(advancedRTSGameLayer)), "getName"))(((JObject)((void * (*)(void *))JR_method(advancedRTSGameLayer, "getParentLayer"))(advancedRTSGameLayer)))));
        }
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: onWaypointEvent"));
   }
   virtual void addWaypointFromBuildingList(JObject associatedAdvancedRTSGameLayer, JObject advancedRTSGameLayer, BasicArrayList list)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(JR_lit(" Waypoints: "));
        stringBuffer.append(this.stringUtil.toString1(list));
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: onWaypointEvent"));
   }
   virtual void insertWaypoint(JObject associatedAdvancedRTSGameLayer, int index, CollidableDestroyableDamageableLayer rtsLayer, JString waypointName)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointName);
        stringBuffer.append(JR_lit(" Insert: "));
        stringBuffer.append(rtsLayer.getName());
        stringBuffer.append(JR_lit(" for Waypoint: "));
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: insertWaypoint"));
   }
   virtual void insertWaypointList(JObject associatedAdvancedRTSGameLayer, int index, CollidableDestroyableDamageableLayer rtsLayer, JString waypointName, BasicArrayList list)
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(waypointName);
        stringBuffer.append(JR_lit(" Insert: "));
        stringBuffer.append(rtsLayer.getName());
        stringBuffer.append(JR_lit(" Waypoints: "));
        stringBuffer.append(this.stringUtil.toString1(list));
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: insertWaypoint"));
   }
   virtual void setRandomGeographicMapCellHistoryList(JObject associatedAdvancedRTSGameLayer, BasicArrayList pathsList)
   {
      CommonLabels jtemp3;
        int size;
        StringMaker stringBuffer;
        size = pathsList.size();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(this.commonSeps.SPACE);
        jtemp3 = CommonLabels_getInstance();
        stringBuffer.append(jtemp3.START);
        stringBuffer.appendint(size);
        stringBuffer.append(JR_lit(" -> "));
        stringBuffer.append(this.stringUtil.toString1(pathsList));
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: setRandomGeographicMapCellHistory"));
   }
   virtual void moveAwayFromBuilding(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp4 = jtemp5.append(JR_lit(" Trying to move away from building"));
        this.logUtil.putF(jtemp4.toString(), this, JR_lit("selected: moveAwayFromBuilding"));
   }
   virtual void needToMove(JObject associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior)
   {
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
        jtemp9 = (StringMaker { }).jinit_StringMaker_0();
        jtemp8 = jtemp9.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp7 = jtemp8.append(unitWaypointBehavior.getMovementLogicAsString());
        this.logUtil.putF(jtemp7.toString(), this, JR_lit("needToMove"));
   }
   virtual void setRandomGeographicMapCellHistory(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
        jtemp12 = (StringMaker { }).jinit_StringMaker_0();
        jtemp11 = jtemp12.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp10 = jtemp11.append(JR_lit(" pathsList is null"));
        this.logUtil.putF(jtemp10.toString(), this, JR_lit("setRandomGeographicMapCellHistory"));
   }
   virtual void setCurrentPathGeographicMapCellPosition(JObject associatedAdvancedRTSGameLayer, GeographicMapCellPosition existingCurrentPathGeographicMapCellPosition, GeographicMapCellPosition currentPathGeographicMapCellPosition)
   {
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
        if (existingCurrentPathGeographicMapCellPosition == null) {
            jtemp16 = (StringMaker { }).jinit_StringMaker_0();
        jtemp15 = jtemp16.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp14 = jtemp15.append(JR_lit(" currentPathGeographicMapCellPosition: "));
        jtemp13 = jtemp14.append(this.stringUtil.toString1(currentPathGeographicMapCellPosition));
        this.logUtil.putF(jtemp13.toString(), this, JR_lit("setCurrentPathGeographicMapCellPosition"));
        }
   }
   virtual void setNextUnvisitedPathGeographicMapCellPosition(JObject associatedAdvancedRTSGameLayer, GeographicMapCellPosition existingNextUnvisitedPathGeographicMapCellPosition, GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition)
   {
      StringMaker jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
        if (existingNextUnvisitedPathGeographicMapCellPosition != nextUnvisitedPathGeographicMapCellPosition) {
            jtemp20 = (StringMaker { }).jinit_StringMaker_0();
        jtemp19 = jtemp20.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp18 = jtemp19.append(JR_lit(" nextUnvisitedPathGeographicMapCellPosition: "));
        jtemp17 = jtemp18.append(this.stringUtil.toString1(nextUnvisitedPathGeographicMapCellPosition));
        this.logUtil.putF(jtemp17.toString(), this, JR_lit("setNextUnvisitedPathGeographicMapCellPosition"));
        }
   }
};

WaypointSelectedLogHelper WaypointSelectedLogHelper_instanceC;

void WaypointSelectedLogHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WaypointSelectedLogHelper_instanceC = (WaypointSelectedLogHelper { }).jinit_WaypointSelectedLogHelper_0();
}

WaypointSelectedLogHelper WaypointSelectedLogHelper_getInstance()
{
        return (WaypointSelectedLogHelper_jclinit(), WaypointSelectedLogHelper_instanceC);
}


