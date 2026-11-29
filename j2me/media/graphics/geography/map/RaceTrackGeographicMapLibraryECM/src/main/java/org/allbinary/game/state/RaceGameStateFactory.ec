/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.state
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "GameStateFactory"
import "GameState"

public class RaceGameStateFactory : JObject
{
public:
   GameState START_GAME_STATE;
   GameState YELLOW_LIGHT_GAME_STATE;
   GameState RED_LIGHT_GAME_STATE;

   void jfields_RaceGameStateFactory()
   {
      GameStateFactory jtemp3;
      GameStateFactory jtemp4;
      GameStateFactory jtemp5;
    jtemp3 = GameStateFactory_getInstance();
    this.START_GAME_STATE = jtemp3.createGameState(JR_lit("START_GAME_STATE"));
    jtemp4 = GameStateFactory_getInstance();
    this.YELLOW_LIGHT_GAME_STATE = jtemp4.createGameState(JR_lit("YELLOW_LIGHT_GAME_STATE"));
    jtemp5 = GameStateFactory_getInstance();
    this.RED_LIGHT_GAME_STATE = jtemp5.createGameState(JR_lit("RED_LIGHT_GAME_STATE"));
   }

   RaceGameStateFactory jinit_RaceGameStateFactory_0()
   {
      jinit_JObject_0();
      jfields_RaceGameStateFactory();
      return this;
   }
};

JObject RaceGameStateFactory_instance;

void RaceGameStateFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   RaceGameStateFactory_instance = jtemp1.NULL_OBJECT;
}

RaceGameStateFactory RaceGameStateFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((RaceGameStateFactory_jclinit(), RaceGameStateFactory_instance) == jtemp2.NULL_OBJECT) {
            RaceGameStateFactory_instance = (RaceGameStateFactory { }).jinit_RaceGameStateFactory_0();
        }
        return ((RaceGameStateFactory)((RaceGameStateFactory_jclinit(), RaceGameStateFactory_instance)));
}


