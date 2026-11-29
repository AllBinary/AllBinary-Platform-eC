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
import "GameKey"
import "GameKeyEvent"
import "MotionGestureInput"
import "InputToGameKeyMapping"

public class GameKeyCompleteMotionGestureInputEvent : CompleteMotionGestureInputEvent
{
public:
   GameKey gameKey;
   GameKeyEvent gameKeyEvent;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameKeyEventSourceInterface") || CompleteMotionGestureInputEvent::jimplements(jname);
   }

   void jfields_GameKeyCompleteMotionGestureInputEvent()
   {
    this.gameKey = (GameKey_jclinit(), GameKey_NULL_GAME_KEY);
    this.gameKeyEvent = (GameKeyEvent_jclinit(), GameKeyEvent_NONE);
   }
   GameKeyCompleteMotionGestureInputEvent jinit_GameKeyCompleteMotionGestureInputEvent_3(JString name, MotionGestureInput motionGestureInput, InputToGameKeyMapping inputToGameKeyMapping)
   {
      {
        jinit_CompleteMotionGestureInputEvent_2(name, motionGestureInput);
        jfields_GameKeyCompleteMotionGestureInputEvent();
      }
      return this;
   }
   virtual int getSourceId()
   {
        return 0;
   }
   virtual void update()
   {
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


