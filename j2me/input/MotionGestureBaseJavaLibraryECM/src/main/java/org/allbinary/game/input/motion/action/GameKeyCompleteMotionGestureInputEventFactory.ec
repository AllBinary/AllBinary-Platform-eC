/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.input.motion.action
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "GameKeyCompleteMotionGestureInputEvent"
import "StringMaker"
import "CommonLabels"

public class GameKeyCompleteMotionGestureInputEventFactory : JObject
{
public:
   LogUtil logUtil;
   BasicArrayList eventList;

   void jfields_GameKeyCompleteMotionGestureInputEventFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.eventList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   GameKeyCompleteMotionGestureInputEventFactory jinit_GameKeyCompleteMotionGestureInputEventFactory_0()
   {
      jinit_JObject_0();
      jfields_GameKeyCompleteMotionGestureInputEventFactory();
      return this;
   }
   virtual void add(GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent)
   {
        this.eventList.add(gameKeyCompleteMotionGestureInputEvent);
   }
   virtual void updateAll()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      CommonLabels jtemp4;
        jtemp4 = CommonLabels_getInstance();
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(jtemp4.START_LABEL);
        jtemp1 = jtemp2.appendint(this.eventList.size());
        this.logUtil.putF(jtemp1.toString(), this, JR_lit("updateAll"));
        { int index; for (index = this.eventList.size() - 1; index >= 0; index--) {
            GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent;
            gameKeyCompleteMotionGestureInputEvent = ((GameKeyCompleteMotionGestureInputEvent)(this.eventList.objectArray[JR_index((void *)(this.eventList.objectArray), index)]));
            gameKeyCompleteMotionGestureInputEvent.update();
        } }
   }
};

GameKeyCompleteMotionGestureInputEventFactory GameKeyCompleteMotionGestureInputEventFactory_SINGLETON;

void GameKeyCompleteMotionGestureInputEventFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameKeyCompleteMotionGestureInputEventFactory_SINGLETON = (GameKeyCompleteMotionGestureInputEventFactory { }).jinit_GameKeyCompleteMotionGestureInputEventFactory_0();
}

GameKeyCompleteMotionGestureInputEventFactory GameKeyCompleteMotionGestureInputEventFactory_getInstance()
{
        return (GameKeyCompleteMotionGestureInputEventFactory_jclinit(), GameKeyCompleteMotionGestureInputEventFactory_SINGLETON);
}


