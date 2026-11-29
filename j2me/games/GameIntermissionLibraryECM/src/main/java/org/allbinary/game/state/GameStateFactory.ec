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
// package org.allbinary.game.state
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "GameState"

public class GameStateFactory : JObject
{
public:
   int index;
   GameState NO_GAME_STATE;
   GameState PLAYING_GAME_STATE;
   GameState SHOW_END_RESULT_GAME_STATE;
   GameState SHOW_HIGH_SCORE_GAME_STATE;

   void jfields_GameStateFactory()
   {
    this.index = 0;
    this.NO_GAME_STATE = this.createGameState(JR_lit("NO_GAME_STATE"));
    this.PLAYING_GAME_STATE = this.createGameState(JR_lit("PLAYING_GAME_STATE"));
    this.SHOW_END_RESULT_GAME_STATE = this.createGameState(JR_lit("SHOW_END_RESULT_GAME_STATE"));
    this.SHOW_HIGH_SCORE_GAME_STATE = this.createGameState(JR_lit("SHOW_HIGH_SCORE_GAME_STATE"));
   }
   GameStateFactory jinit_GameStateFactory_0()
   {
      jinit_JObject_0();
      jfields_GameStateFactory();
      {
      }
      return this;
   }
   virtual GameState createGameState(JString name)
   {
      int jtemp3;
        jtemp3 = this.index; this.index++;
        return (GameState { }).jinit_GameState_2(name, jtemp3);
   }
};

JObject GameStateFactory_instance;

void GameStateFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   GameStateFactory_instance = jtemp1.NULL_OBJECT;
}

GameStateFactory GameStateFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((GameStateFactory_jclinit(), GameStateFactory_instance) == jtemp2.NULL_OBJECT) {
            GameStateFactory_instance = (GameStateFactory { }).jinit_GameStateFactory_0();
        }
        return ((GameStateFactory)((GameStateFactory_jclinit(), GameStateFactory_instance)));
}


