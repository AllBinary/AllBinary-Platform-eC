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
import "RTSLayer2LogHelper"
import "LogUtil"
import "StringMaker"
import "PathFindingLayerInterface"

public class RTSLayer2SelectedLogHelper : RTSLayer2LogHelper
{
public:
   LogUtil logUtil;
   JString TRACK_TO_FIRE_OR_MOVE;
   JString BUILDING_CHASE;

   void jfields_RTSLayer2SelectedLogHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.TRACK_TO_FIRE_OR_MOVE = JR_lit("trackTo:fireOrMove");
    this.BUILDING_CHASE = JR_lit("buildingChase");
   }

   RTSLayer2SelectedLogHelper jinit_RTSLayer2SelectedLogHelper_0()
   {
      jinit_RTSLayer2LogHelper_0();
      jfields_RTSLayer2SelectedLogHelper();
      return this;
   }
   virtual void steeringUp(JObject pathFindingLayerInterface)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(((JString)((void * (*)(void *))JR_method(pathFindingLayerInterface, "getName"))(pathFindingLayerInterface)));
        jtemp1 = jtemp2.append(JR_lit(" steering - Up"));
        this.logUtil.putF(jtemp1.toString(), this, this.TRACK_TO_FIRE_OR_MOVE);
   }
   virtual void steeringFireOrStop(JObject pathFindingLayerInterface)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(((JString)((void * (*)(void *))JR_method(pathFindingLayerInterface, "getName"))(pathFindingLayerInterface)));
        jtemp4 = jtemp5.append(JR_lit(" steering - Fire/All Stop"));
        this.logUtil.putF(jtemp4.toString(), this, this.TRACK_TO_FIRE_OR_MOVE);
   }
   virtual void buildingAbove(JObject pathFindingLayerInterface)
   {
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
        jtemp9 = (StringMaker { }).jinit_StringMaker_0();
        jtemp8 = jtemp9.append(((JString)((void * (*)(void *))JR_method(pathFindingLayerInterface, "getName"))(pathFindingLayerInterface)));
        jtemp7 = jtemp8.append(JR_lit(" Building Above"));
        this.logUtil.putF(jtemp7.toString(), this, this.BUILDING_CHASE);
   }
   virtual void buildingChaseLeft(JObject pathFindingLayerInterface, int angle)
   {
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
        jtemp13 = (StringMaker { }).jinit_StringMaker_0();
        jtemp12 = jtemp13.append(((JString)((void * (*)(void *))JR_method(pathFindingLayerInterface, "getName"))(pathFindingLayerInterface)));
        jtemp11 = jtemp12.append(JR_lit(" steering - Going Left: "));
        jtemp10 = jtemp11.appendint(angle);
        this.logUtil.putF(jtemp10.toString(), this, this.BUILDING_CHASE);
   }
   virtual void buildingChaseRight(JObject pathFindingLayerInterface, int angle)
   {
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
        jtemp17 = (StringMaker { }).jinit_StringMaker_0();
        jtemp16 = jtemp17.append(((JString)((void * (*)(void *))JR_method(pathFindingLayerInterface, "getName"))(pathFindingLayerInterface)));
        jtemp15 = jtemp16.append(JR_lit(" steering - Going Right: "));
        jtemp14 = jtemp15.appendint(angle);
        this.logUtil.putF(jtemp14.toString(), this, this.BUILDING_CHASE);
   }
   virtual void buildingDown(JObject pathFindingLayerInterface)
   {
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
        jtemp20 = (StringMaker { }).jinit_StringMaker_0();
        jtemp19 = jtemp20.append(((JString)((void * (*)(void *))JR_method(pathFindingLayerInterface, "getName"))(pathFindingLayerInterface)));
        jtemp18 = jtemp19.append(JR_lit(" Building Below"));
        this.logUtil.putF(jtemp18.toString(), this, this.BUILDING_CHASE);
   }
   virtual void buildingChaseDown(JObject pathFindingLayerInterface, int angle)
   {
      StringMaker jtemp21;
      StringMaker jtemp22;
      StringMaker jtemp23;
      StringMaker jtemp24;
        jtemp24 = (StringMaker { }).jinit_StringMaker_0();
        jtemp23 = jtemp24.append(((JString)((void * (*)(void *))JR_method(pathFindingLayerInterface, "getName"))(pathFindingLayerInterface)));
        jtemp22 = jtemp23.append(JR_lit(" steering - Going Down: "));
        jtemp21 = jtemp22.appendint(angle);
        this.logUtil.putF(jtemp21.toString(), this, this.BUILDING_CHASE);
   }
   virtual void buildingChaseUp(JObject pathFindingLayerInterface, int angle)
   {
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringMaker jtemp27;
      StringMaker jtemp28;
        jtemp28 = (StringMaker { }).jinit_StringMaker_0();
        jtemp27 = jtemp28.append(((JString)((void * (*)(void *))JR_method(pathFindingLayerInterface, "getName"))(pathFindingLayerInterface)));
        jtemp26 = jtemp27.append(JR_lit(" steering - Going Up: "));
        jtemp25 = jtemp26.appendint(angle);
        this.logUtil.putF(jtemp25.toString(), this, this.BUILDING_CHASE);
   }
   virtual void buildingLeft_1(JObject pathFindingLayerInterface)
   {
      StringMaker jtemp29;
      StringMaker jtemp30;
      StringMaker jtemp31;
        jtemp31 = (StringMaker { }).jinit_StringMaker_0();
        jtemp30 = jtemp31.append(((JString)((void * (*)(void *))JR_method(pathFindingLayerInterface, "getName"))(pathFindingLayerInterface)));
        jtemp29 = jtemp30.append(JR_lit(" Building Left"));
        this.logUtil.putF(jtemp29.toString(), this, this.BUILDING_CHASE);
   }
   virtual void buildingRight_1(JObject pathFindingLayerInterface)
   {
      StringMaker jtemp32;
      StringMaker jtemp33;
      StringMaker jtemp34;
        jtemp34 = (StringMaker { }).jinit_StringMaker_0();
        jtemp33 = jtemp34.append(((JString)((void * (*)(void *))JR_method(pathFindingLayerInterface, "getName"))(pathFindingLayerInterface)));
        jtemp32 = jtemp33.append(JR_lit(" Building Right"));
        this.logUtil.putF(jtemp32.toString(), this, this.BUILDING_CHASE);
   }
};

RTSLayer2SelectedLogHelper RTSLayer2SelectedLogHelper_instanceC;

void RTSLayer2SelectedLogHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RTSLayer2SelectedLogHelper_instanceC = (RTSLayer2SelectedLogHelper { }).jinit_RTSLayer2SelectedLogHelper_0();
}

RTSLayer2SelectedLogHelper RTSLayer2SelectedLogHelper_getInstance()
{
        return (RTSLayer2SelectedLogHelper_jclinit(), RTSLayer2SelectedLogHelper_instanceC);
}


