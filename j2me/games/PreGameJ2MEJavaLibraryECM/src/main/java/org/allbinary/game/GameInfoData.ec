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

public class GameInfoData : JObject
{
public:
   JString GAME_TYPE;
   JString GAME_MODE;
   JString PLAYER_TYPE;
   JString HIGHEST_LEVEL;
   JString CURRENT_LEVEL;
   JString SOFTWARE_INFORMATION;

   void jfields_GameInfoData()
   {
    this.GAME_TYPE = JR_lit("GAME_TYPE");
    this.GAME_MODE = JR_lit("GAME_MODE");
    this.PLAYER_TYPE = JR_lit("PLAYER_TYPE");
    this.HIGHEST_LEVEL = JR_lit("HIGHEST_LEVEL");
    this.CURRENT_LEVEL = JR_lit("CURRENT_LEVEL");
    this.SOFTWARE_INFORMATION = JR_lit("SOFTWARE_INFORMATION");
   }
   GameInfoData jinit_GameInfoData_0()
   {
      jinit_JObject_0();
      jfields_GameInfoData();
      {
      }
      return this;
   }
};

GameInfoData GameInfoData_instance;

void GameInfoData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameInfoData_instance = (GameInfoData { }).jinit_GameInfoData_0();
}

GameInfoData GameInfoData_getInstance()
{
        return (GameInfoData_jclinit(), GameInfoData_instance);
}


