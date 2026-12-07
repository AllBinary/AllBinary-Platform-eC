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
import "CompleteMotionGestureInputEvent"
import "GameKeyEventSourceInterface"
import "GameKeyEventFactory"
import "GameKey"
import "GameKeyEvent"
import "InputToGameKeyMapping"
import "GameKeyCompleteMotionGestureInputEventFactory"
import "MotionGestureInput"
import "CommonStrings"

public class GameKeyCompleteMotionGestureInputEvent : CompleteMotionGestureInputEvent
{
public:
   GameKeyEventFactory gameKeyEventFactory;
   int SOURCE_ID;
   GameKey gameKey;
   GameKeyEvent gameKeyEvent;
   InputToGameKeyMapping inputToGameKeyMapping;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameKeyEventSourceInterface") || CompleteMotionGestureInputEvent::jimplements(jname);
   }

   void jfields_GameKeyCompleteMotionGestureInputEvent()
   {
    this.gameKeyEventFactory = GameKeyEventFactory_getInstance();
    this.SOURCE_ID = this.gameKeyEventFactory.MOTION_GESTURE_SOURCE_ID;
    this.gameKey = (GameKey_jclinit(), GameKey_NULL_GAME_KEY);
    this.gameKeyEvent = (GameKeyEvent_jclinit(), GameKeyEvent_NONE);
   }
   GameKeyCompleteMotionGestureInputEvent jinit_GameKeyCompleteMotionGestureInputEvent_3(JString name, MotionGestureInput motionGestureInput, InputToGameKeyMapping inputToGameKeyMapping)
   {
      GameKeyCompleteMotionGestureInputEventFactory jtemp1;
      {
        jinit_CompleteMotionGestureInputEvent_2(name, motionGestureInput);
        jfields_GameKeyCompleteMotionGestureInputEvent();
        this.inputToGameKeyMapping = inputToGameKeyMapping;
        jtemp1 = GameKeyCompleteMotionGestureInputEventFactory_getInstance();
        jtemp1.add(this);
        this.update();
      }
      return this;
   }
   virtual int getSourceId()
   {
        return this.SOURCE_ID;
   }
   virtual void update()
   {
      MotionGestureInput jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp2 = this.getMotionGestureInput();
            this.setGameKey(this.inputToGameKeyMapping.getInstance1(jtemp2.getId()));
            this.setGameKeyEvent(this.gameKeyEventFactory.getInstanceForInput(this, this.getGameKey()));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void setGameKeyEvent(GameKeyEvent gameKeyEvent)
   {
        this.gameKeyEvent = gameKeyEvent;
   }
   virtual GameKeyEvent getGameKeyEvent()
   {
        return this.gameKeyEvent;
   }
   virtual void setGameKey(GameKey gameKey)
   {
        this.gameKey = gameKey;
   }
   virtual GameKey getGameKey()
   {
        return this.gameKey;
   }
};


void GameKeyCompleteMotionGestureInputEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


