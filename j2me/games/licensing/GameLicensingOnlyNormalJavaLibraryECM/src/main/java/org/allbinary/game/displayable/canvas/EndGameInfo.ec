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
   JString NORMAL_GAME_OVER;
   JString NORMAL_GAME_OVER_WIN;
   JString gameOverStr;
   JString winStr;

   void jfields_EndGameInfo()
   {
      StringUtil jtemp1;
    this.NORMAL_GAME_OVER = JR_lit("Game Over");
    this.NORMAL_GAME_OVER_WIN = JR_lit("You Won");
    jtemp1 = StringUtil_getInstance();
    this.gameOverStr = jtemp1.EMPTY_STRING;
    this.winStr = this.gameOverStr;
   }
   EndGameInfo jinit_EndGameInfo_0()
   {
      jinit_JObject_0();
      jfields_EndGameInfo();
      {
      }
      return this;
   }
   virtual void update(GameInfo gameInfo, MyCanvas myCanvas)
   {
        this.setGameOverStr(this.NORMAL_GAME_OVER);
        this.setWinStr(this.NORMAL_GAME_OVER_WIN);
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


