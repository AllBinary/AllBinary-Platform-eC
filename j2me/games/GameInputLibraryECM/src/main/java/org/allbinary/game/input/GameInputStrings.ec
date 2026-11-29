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

public class GameInputStrings : JObject
{
public:
   JString PROCESS_INPUT;
   JString KEY_PRESSED;
   JString KEY_RELEASED;
   JString KEY_REPEATED;
   JString ON_PRESS_GAME_KEY;
   JString ON_DOWN_GAME_KEY;
   JString ON_UP_GAME_KEY;
   JString NO_KEY;
   JString ADD_KEY_EVENT;
   JString REMOVE_KEY_EVENT;
   JString STRAFE_LEFT;
   JString STRAFE_RIGHT;
   JString PROCESS_MOTION_INPUT;
   JString UDPATE_CURRENT_TOUCH_INPUT_FACTORY;
   JString ENABLE_PLAYER_GAME_INPUTS;
   JString ENABLE_PLAYER_GAME_INPUT;

   void jfields_GameInputStrings()
   {
    this.PROCESS_INPUT = JR_lit("processInput");
    this.KEY_PRESSED = JR_lit("keyPressed");
    this.KEY_RELEASED = JR_lit("keyReleased");
    this.KEY_REPEATED = JR_lit("keyRepeated");
    this.ON_PRESS_GAME_KEY = JR_lit("onPressGameKeyEvent");
    this.ON_DOWN_GAME_KEY = JR_lit("onDownGameKeyEvent");
    this.ON_UP_GAME_KEY = JR_lit("onUpGameKeyEvent");
    this.NO_KEY = JR_lit("Key Code Not Mapped For Game: ");
    this.ADD_KEY_EVENT = JR_lit("addGameKeyEvent");
    this.REMOVE_KEY_EVENT = JR_lit("removeGameKeyEvent");
    this.STRAFE_LEFT = JR_lit("strafeLeft");
    this.STRAFE_RIGHT = JR_lit("strafeRight");
    this.PROCESS_MOTION_INPUT = JR_lit("processMotionInput");
    this.UDPATE_CURRENT_TOUCH_INPUT_FACTORY = JR_lit("updateCurrentTouchInputFactory");
    this.ENABLE_PLAYER_GAME_INPUTS = JR_lit("Enabling PlayerGameInputs: ");
    this.ENABLE_PLAYER_GAME_INPUT = JR_lit("Enabling PlayerGameInput: ");
   }

   GameInputStrings jinit_GameInputStrings_0()
   {
      jinit_JObject_0();
      jfields_GameInputStrings();
      return this;
   }
};

GameInputStrings GameInputStrings_instance;

void GameInputStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameInputStrings_instance = (GameInputStrings { }).jinit_GameInputStrings_0();
}

GameInputStrings GameInputStrings_getInstance()
{
        return (GameInputStrings_jclinit(), GameInputStrings_instance);
}


