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
import "GameInfo"

public class GameInfoCopyFactory : JObject
{
public:

   GameInfoCopyFactory jinit_GameInfoCopyFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void GameInfoCopyFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

GameInfo GameInfoCopyFactory_getInstanceMaxLevel(GameInfo gameInfo, int maxLevel)
{
        return (GameInfo { }).jinit_GameInfo_5(gameInfo.getGameType(), gameInfo.getGameMode(), gameInfo.getPlayerType(), maxLevel, gameInfo.getCurrentLevel());
}

GameInfo GameInfoCopyFactory_getInstance1(GameInfo gameInfo)
{
        return (GameInfo { }).jinit_GameInfo_5(gameInfo.getGameType(), gameInfo.getGameMode(), gameInfo.getPlayerType(), gameInfo.getHighestLevel(), gameInfo.getCurrentLevel());
}


