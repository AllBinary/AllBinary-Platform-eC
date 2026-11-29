// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "GameStateFactory"
import "GameState"
import "StringMaker"
import "CommonLabels"
import "StringUtil"

public class GameMidletStateFactory : JObject
{
public:
   LogUtil logUtil;
   GameState currentGameState;

   void jfields_GameMidletStateFactory()
   {
      GameStateFactory jtemp1;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = GameStateFactory_getInstance();
    this.currentGameState = jtemp1.NO_GAME_STATE;
   }
   GameMidletStateFactory jinit_GameMidletStateFactory_0()
   {
      jinit_JObject_0();
      jfields_GameMidletStateFactory();
      {
      }
      return this;
   }
   virtual GameState getCurrentGameState()
   {
        return this.currentGameState;
   }
   virtual void setCurrentGameState(GameState currentGameState)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      CommonLabels jtemp6;
      StringUtil jtemp7;
        jtemp6 = CommonLabels_getInstance();
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp7 = StringUtil_getInstance();
        jtemp4 = jtemp5.append(jtemp6.CURRENT);
        jtemp3 = jtemp4.append(JR_lit(" GameState: "));
        jtemp2 = jtemp3.append(jtemp7.toString1(currentGameState));
        this.logUtil.putF(jtemp2.toString(), this, JR_lit("setCurrentGameState"));
        this.currentGameState = currentGameState;
   }
};

GameMidletStateFactory GameMidletStateFactory_INSTANCE;

void GameMidletStateFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameMidletStateFactory_INSTANCE = (GameMidletStateFactory { }).jinit_GameMidletStateFactory_0();
}

GameMidletStateFactory GameMidletStateFactory_getInstance()
{
        return (GameMidletStateFactory_jclinit(), GameMidletStateFactory_INSTANCE);
}


