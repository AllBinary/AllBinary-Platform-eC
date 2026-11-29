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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "GameInfo"
import "MyCanvas"

public class EndGameInfo : JObject
{
public:
   JString NORMAL_GAME_OVER_WIN;
   JString TEASER_DEMO_GAME_END_LAST_LEVEL;
   JString TEASER_DEMO_GAME_END;
   JString gameOverStr;
   JString winStr;

   void jfields_EndGameInfo()
   {
      StringUtil jtemp1;
    this.NORMAL_GAME_OVER_WIN = JR_lit("You Won");
    this.TEASER_DEMO_GAME_END_LAST_LEVEL = JR_lit("End of Demo.");
    this.TEASER_DEMO_GAME_END = JR_lit("Demo Game Over.");
    jtemp1 = StringUtil_getInstance();
    this.gameOverStr = jtemp1.EMPTY_STRING;
    this.winStr = this.gameOverStr;
   }

   EndGameInfo jinit_EndGameInfo_0()
   {
      jinit_JObject_0();
      jfields_EndGameInfo();
      return this;
   }
   virtual void update(GameInfo gameInfo, MyCanvas myCanvas)
   {
        if (gameInfo.isLastLevel()) {
            this.setWinStr(this.TEASER_DEMO_GAME_END_LAST_LEVEL);
            this.setGameOverStr(this.TEASER_DEMO_GAME_END_LAST_LEVEL);
        } else {
            this.setWinStr(this.NORMAL_GAME_OVER_WIN);
            this.setGameOverStr(this.TEASER_DEMO_GAME_END);
        }
   }
   virtual JString getGameOverStr()
   {
        return this.gameOverStr;
   }
   virtual void setGameOverStr(JString gameOverStr)
   {
        this.gameOverStr = gameOverStr;
   }
   virtual JString getWinStr()
   {
        return this.winStr;
   }
   virtual void setWinStr(JString winStr)
   {
        this.winStr = winStr;
   }
};


void EndGameInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


