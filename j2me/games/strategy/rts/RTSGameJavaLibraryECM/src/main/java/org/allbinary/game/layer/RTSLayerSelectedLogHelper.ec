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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RTSLayerLogHelper"
import "LogUtil"
import "CommonSeps"
import "PositionStrings"
import "StringMaker"
import "CommonLabels"
import "StringUtil"
import "PathFindingLayerInterface"
import "BasicArrayList"
import "GeographicMapCellPosition"
import "AngleInfo"
import "NamedAngle"
import "GeographicMapCellHistory"

public class RTSLayerSelectedLogHelper : RTSLayerLogHelper
{
public:
   LogUtil logUtil;
   CommonSeps commonSeps;
   PositionStrings positionStrings;
   JString TRACKTO_TURNTO;

   void jfields_RTSLayerSelectedLogHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.positionStrings = PositionStrings_getInstance();
    this.TRACKTO_TURNTO = JR_lit("trackTo:turnTo");
   }

   RTSLayerSelectedLogHelper jinit_RTSLayerSelectedLogHelper_0()
   {
      jinit_RTSLayerLogHelper_0();
      jfields_RTSLayerSelectedLogHelper();
      return this;
   }
   virtual void setClosestGeographicMapCellHistory(JObject associatedAdvancedRTSGameLayer, BasicArrayList pathsList)
   {
      CommonLabels jtemp1;
      StringUtil jtemp2;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(this.commonSeps.SPACE);
        jtemp1 = CommonLabels_getInstance();
        stringBuffer.append(jtemp1.START);
        stringBuffer.appendint(pathsList.size());
        stringBuffer.append(JR_lit(" -> "));
        jtemp2 = StringUtil_getInstance();
        stringBuffer.append(jtemp2.toString1(pathsList));
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: setClosestGeographicMapCellHistory"));
   }
   virtual void trackTo(JObject associatedAdvancedRTSGameLayer, GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition, int dx, int dy, JString reason)
   {
      StringUtil jtemp3;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(this.commonSeps.SPACE);
        jtemp3 = StringUtil_getInstance();
        stringBuffer.append(jtemp3.toString1(nextUnvisitedPathGeographicMapCellPosition));
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(reason);
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("selected: trackTo"));
   }
   virtual void turnTo(JObject associatedAdvancedRTSGameLayer, int dx, int dy, AngleInfo angleInfo, int angle, NamedAngle movementAngle, bool evading, int targetAngle)
   {
      AngleIncrementInfo jtemp4;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        stringBuffer.append(JR_lit(" steering - "));
        stringBuffer.append(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append(this.commonSeps.SPACE);
        stringBuffer.append(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append(JR_lit(" angle: "));
        stringBuffer.appendint(angle);
        stringBuffer.append(JR_lit(" movementAngle: "));
        stringBuffer.append(movementAngle.name);
        stringBuffer.append(this.commonSeps.FORWARD_SLASH);
        stringBuffer.appendshort(movementAngle.getValue());
        if (angleInfo != null) {
            short angleIncrement;
            jtemp4 = angleInfo.getAngleIncrementInfo();
            angleIncrement = jtemp4.getAngleIncrement();
            stringBuffer.append(JR_lit(" angleIncrement: "));
            stringBuffer.appendshort(angleIncrement);
        }
        stringBuffer.append(JR_lit(" Evading: "));
        stringBuffer.appendboolean(evading);
        this.logUtil.putF(stringBuffer.toString(), this, this.TRACKTO_TURNTO);
   }
   virtual void doneMoving(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
        jtemp7 = (StringMaker { }).jinit_StringMaker_0();
        jtemp6 = jtemp7.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp5 = jtemp6.append(JR_lit(" steering - done moving 0,0"));
        this.logUtil.putF(jtemp5.toString(), this, this.TRACKTO_TURNTO);
   }
   virtual void closeEnough(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
        jtemp10 = (StringMaker { }).jinit_StringMaker_0();
        jtemp9 = jtemp10.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp8 = jtemp9.append(JR_lit(" steering - close enough"));
        this.logUtil.putF(jtemp8.toString(), this, this.TRACKTO_TURNTO);
   }
   virtual void movingLeft(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
        jtemp13 = (StringMaker { }).jinit_StringMaker_0();
        jtemp12 = jtemp13.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp11 = jtemp12.append(JR_lit(" steering - allow movingLeft"));
        this.logUtil.putF(jtemp11.toString(), this, this.TRACKTO_TURNTO);
   }
   virtual void movingRight(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
        jtemp16 = (StringMaker { }).jinit_StringMaker_0();
        jtemp15 = jtemp16.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp14 = jtemp15.append(JR_lit(" steering - allow movingRight"));
        this.logUtil.putF(jtemp14.toString(), this, this.TRACKTO_TURNTO);
   }
   virtual void movingUp(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
        jtemp19 = (StringMaker { }).jinit_StringMaker_0();
        jtemp18 = jtemp19.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp17 = jtemp18.append(JR_lit(" steering - allow movingUp"));
        this.logUtil.putF(jtemp17.toString(), this, this.TRACKTO_TURNTO);
   }
   virtual void movingDown(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp20;
      StringMaker jtemp21;
      StringMaker jtemp22;
        jtemp22 = (StringMaker { }).jinit_StringMaker_0();
        jtemp21 = jtemp22.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp20 = jtemp21.append(JR_lit(" steering - allow movingDown"));
        this.logUtil.putF(jtemp20.toString(), this, this.TRACKTO_TURNTO);
   }
   virtual void currentMoveEnded(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp23;
      StringMaker jtemp24;
      StringMaker jtemp25;
        jtemp25 = (StringMaker { }).jinit_StringMaker_0();
        jtemp24 = jtemp25.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp23 = jtemp24.append(JR_lit(" steering - correct angle, but movement not needed for current deltas so reseting movement angle"));
        this.logUtil.putF(jtemp23.toString(), this, this.TRACKTO_TURNTO);
   }
   virtual void evade(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp26;
      StringMaker jtemp27;
      StringMaker jtemp28;
        jtemp28 = (StringMaker { }).jinit_StringMaker_0();
        jtemp27 = jtemp28.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp26 = jtemp27.append(JR_lit(" steering - evade"));
        this.logUtil.putF(jtemp26.toString(), this, this.TRACKTO_TURNTO);
   }
   virtual void rotateLeft(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp29;
      StringMaker jtemp30;
      StringMaker jtemp31;
        jtemp31 = (StringMaker { }).jinit_StringMaker_0();
        jtemp30 = jtemp31.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp29 = jtemp30.append(JR_lit(" steering - rotating left"));
        this.logUtil.putF(jtemp29.toString(), this, this.TRACKTO_TURNTO);
   }
   virtual void rotateRight(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp32;
      StringMaker jtemp33;
      StringMaker jtemp34;
        jtemp34 = (StringMaker { }).jinit_StringMaker_0();
        jtemp33 = jtemp34.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp32 = jtemp33.append(JR_lit(" steering - rotating right"));
        this.logUtil.putF(jtemp32.toString(), this, this.TRACKTO_TURNTO);
   }
   virtual void handle(JObject associatedAdvancedRTSGameLayer, NamedAngle movementAngle)
   {
      StringMaker jtemp35;
      StringMaker jtemp36;
      StringMaker jtemp37;
      StringMaker jtemp38;
      StringMaker jtemp39;
      StringMaker jtemp40;
        jtemp40 = (StringMaker { }).jinit_StringMaker_0();
        jtemp39 = jtemp40.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp38 = jtemp39.append(JR_lit(" steering - movementAngle: "));
        jtemp37 = jtemp38.append(movementAngle.name);
        jtemp36 = jtemp37.append(this.commonSeps.FORWARD_SLASH);
        jtemp35 = jtemp36.appendshort(movementAngle.getValue());
        this.logUtil.putF(jtemp35.toString(), this, this.TRACKTO_TURNTO);
   }
   virtual void noRotation(JObject associatedAdvancedRTSGameLayer)
   {
      StringMaker jtemp41;
      StringMaker jtemp42;
      StringMaker jtemp43;
        jtemp43 = (StringMaker { }).jinit_StringMaker_0();
        jtemp42 = jtemp43.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp41 = jtemp42.append(JR_lit(" steering - Do not rotate"));
        this.logUtil.putF(jtemp41.toString(), this, this.TRACKTO_TURNTO);
   }
   virtual void notOnPath(JObject associatedAdvancedRTSGameLayer, GeographicMapCellHistory geographicMapCellHistory, GeographicMapCellPosition currentGeographicMapCellPosition, BasicArrayList pathList)
   {
      StringMaker jtemp44;
      StringMaker jtemp45;
      StringMaker jtemp46;
      StringMaker jtemp47;
      StringMaker jtemp48;
      StringMaker jtemp49;
      StringMaker jtemp50;
      StringMaker jtemp51;
      CommonSeps jtemp52;
      CommonSeps jtemp53;
        StringUtil stringUtil;
        stringUtil = StringUtil_getInstance();
        jtemp52 = CommonSeps_getInstance();
        jtemp51 = (StringMaker { }).jinit_StringMaker_0();
        jtemp50 = jtemp51.append(((JString)((void * (*)(void *))JR_method(associatedAdvancedRTSGameLayer, "getName"))(associatedAdvancedRTSGameLayer)));
        jtemp53 = CommonSeps_getInstance();
        jtemp49 = jtemp50.append(jtemp52.SPACE);
        jtemp48 = jtemp49.appendint(geographicMapCellHistory.getTotalVisited());
        jtemp47 = jtemp48.append(jtemp53.SPACE);
        jtemp46 = jtemp47.append(stringUtil.toString1(currentGeographicMapCellPosition));
        jtemp45 = jtemp46.append(JR_lit(" - trying to move but not on path: "));
        jtemp44 = jtemp45.append(stringUtil.toString1(pathList));
        this.logUtil.putF(jtemp44.toString(), this, JR_lit("turnTo"));
   }
};

RTSLayerSelectedLogHelper RTSLayerSelectedLogHelper_instanceC;

void RTSLayerSelectedLogHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RTSLayerSelectedLogHelper_instanceC = (RTSLayerSelectedLogHelper { }).jinit_RTSLayerSelectedLogHelper_0();
}

RTSLayerSelectedLogHelper RTSLayerSelectedLogHelper_getInstance()
{
        return (RTSLayerSelectedLogHelper_jclinit(), RTSLayerSelectedLogHelper_instanceC);
}


