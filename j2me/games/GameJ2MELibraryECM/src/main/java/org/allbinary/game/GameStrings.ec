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
// package org.allbinary.game
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class GameStrings : JObject
{
public:
   JString PROCESS_TICK;
   JString ON_GAME_INITIALIZED;
   JString UPDATESURFACE;
   JString ON_SET_DISPLAYABLE;
   JString UNPAUSE;
   JString TOGGLE_MENU;
   JString SET_GAME_OVER;
   JString GAME_STATE;
   JString SET_GAME_STATE;
   JString STOP_GAME_CANVAS_RUNNABLE_INTERFACE;

   void jfields_GameStrings()
   {
    this.PROCESS_TICK = JR_lit("processTick");
    this.ON_GAME_INITIALIZED = JR_lit("onGameInitialized");
    this.UPDATESURFACE = JR_lit("updateSurface");
    this.ON_SET_DISPLAYABLE = JR_lit("onSetDisplayable");
    this.UNPAUSE = JR_lit("unPause");
    this.TOGGLE_MENU = JR_lit("toggleMenu");
    this.SET_GAME_OVER = JR_lit("setGameOver");
    this.GAME_STATE = JR_lit("Game State: ");
    this.SET_GAME_STATE = JR_lit("setGameState");
    this.STOP_GAME_CANVAS_RUNNABLE_INTERFACE = JR_lit("stopGameCanvasRunnableInterface");
   }

   GameStrings jinit_GameStrings_0()
   {
      jinit_JObject_0();
      jfields_GameStrings();
      return this;
   }
};

GameStrings GameStrings_instance;

void GameStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameStrings_instance = (GameStrings { }).jinit_GameStrings_0();
}

GameStrings GameStrings_getInstance()
{
        return (GameStrings_jclinit(), GameStrings_instance);
}


