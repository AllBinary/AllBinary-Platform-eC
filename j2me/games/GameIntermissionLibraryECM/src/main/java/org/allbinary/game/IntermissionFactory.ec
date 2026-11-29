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
import "GameStateFactory"
import "GameState"

public class IntermissionFactory : JObject
{
public:
   GameState START_LEVEL_INTERMISSION_GAME_STATE;
   GameState WAIT_LEVEL_INTERMISSION_GAME_STATE;
   GameState SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE;
   GameState SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE;

   void jfields_IntermissionFactory()
   {
      GameStateFactory jtemp1;
      GameStateFactory jtemp2;
      GameStateFactory jtemp3;
      GameStateFactory jtemp4;
    jtemp1 = GameStateFactory_getInstance();
    this.START_LEVEL_INTERMISSION_GAME_STATE = jtemp1.createGameState(JR_lit("START_LEVEL_INTERMISSION_GAME_STATE"));
    jtemp2 = GameStateFactory_getInstance();
    this.WAIT_LEVEL_INTERMISSION_GAME_STATE = jtemp2.createGameState(JR_lit("WAIT_LEVEL_INTERMISSION_GAME_STATE"));
    jtemp3 = GameStateFactory_getInstance();
    this.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE = jtemp3.createGameState(JR_lit("SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE"));
    jtemp4 = GameStateFactory_getInstance();
    this.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE = jtemp4.createGameState(JR_lit("SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE"));
   }

   IntermissionFactory jinit_IntermissionFactory_0()
   {
      jinit_JObject_0();
      jfields_IntermissionFactory();
      return this;
   }
};

IntermissionFactory IntermissionFactory_instance;

void IntermissionFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   IntermissionFactory_instance = (IntermissionFactory { }).jinit_IntermissionFactory_0();
}

IntermissionFactory IntermissionFactory_getInstance()
{
        return (IntermissionFactory_jclinit(), IntermissionFactory_instance);
}


