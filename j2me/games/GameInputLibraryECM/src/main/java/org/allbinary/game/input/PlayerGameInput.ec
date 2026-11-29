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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameInput"
import "GameKeyEventListenerInterface"
import "GameInputStrings"
import "BasicArrayList"
import "GameKeyEvent"
import "PreLogUtil"
import "StringMaker"
import "CommonLabels"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"

public class PlayerGameInput : GameInput
{
public:
   GameInputStrings gameInputStrings;
   int playerInputId;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameKeyEventListenerInterface") || !strcmp(jname, "DownGameKeyEventListenerInterface") || !strcmp(jname, "UpGameKeyEventListenerInterface") || !strcmp(jname, "PressGameKeyEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || GameInput::jimplements(jname);
   }

   void jfields_PlayerGameInput()
   {
    this.gameInputStrings = GameInputStrings_getInstance();
   }
   PlayerGameInput jinit_PlayerGameInput_3(BasicArrayList gameKeyEventList, BasicArrayList removalGameKeyEventList, int playerInputId)
   {
      {
        jinit_GameInput_2(gameKeyEventList, removalGameKeyEventList);
        jfields_PlayerGameInput();
        this.playerInputId = playerInputId;
      }
      return this;
   }
   virtual void onPressGameKeyEvent(GameKeyEvent gameKeyEvent)
   {
        this.add(gameKeyEvent);
        this.addForRemoval(gameKeyEvent);
   }
   virtual void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
   {
        this.add(gameKeyEvent);
   }
   virtual void onDownKeyEvent(GameKeyEvent gameKeyEvent)
   {
        this.add(gameKeyEvent);
        this.addForRemoval(gameKeyEvent);
   }
   virtual void onDownKey(Integer gameKeyEvent)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      CommonLabels jtemp4;
        jtemp4 = CommonLabels_getInstance();
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(jtemp4.START_LABEL);
        jtemp1 = jtemp2.append(gameKeyEvent.toString());
        PreLogUtil_put(jtemp1.toString(), this, this.gameInputStrings.ON_DOWN_GAME_KEY);
   }
   virtual void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
   {
        this.addForRemoval(gameKeyEvent);
   }
   virtual void onUpKeyEvent(Integer gameKeyEvent)
   {
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp5;
        jtemp5 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp5.PERFORMANCE_MESSAGE, this);
   }
   virtual int getPlayerInputId()
   {
        return this.playerInputId;
   }
};


void PlayerGameInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


