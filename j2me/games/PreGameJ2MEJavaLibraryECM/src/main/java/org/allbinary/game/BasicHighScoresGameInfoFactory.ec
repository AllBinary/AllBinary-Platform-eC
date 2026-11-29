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
import "GameTypeFactory"
import "GameMode"
import "PlayerTypesFactory"

public class BasicHighScoresGameInfoFactory : JObject
{
public:
   GameInfo MULTI_PLAYER_SERVER;
   GameInfo SINGLE_PLAYER_SERVER;

   void jfields_BasicHighScoresGameInfoFactory()
   {
      GameTypeFactory jtemp1;
      PlayerTypesFactory jtemp2;
      GameTypeFactory jtemp3;
      PlayerTypesFactory jtemp4;
    jtemp1 = GameTypeFactory_getInstance();
    jtemp2 = PlayerTypesFactory_getInstance();
    this.MULTI_PLAYER_SERVER = (GameInfo { }).jinit_GameInfo_5(jtemp1.MULTI_PLAYER, (GameMode_jclinit(), GameMode_SERVER), jtemp2.PLAYER_TYPE_ONE, 0, 0);
    jtemp3 = GameTypeFactory_getInstance();
    jtemp4 = PlayerTypesFactory_getInstance();
    this.SINGLE_PLAYER_SERVER = (GameInfo { }).jinit_GameInfo_5(jtemp3.SINGLE_PLAYER, (GameMode_jclinit(), GameMode_SERVER), jtemp4.PLAYER_TYPE_ONE, 0, 0);
   }

   BasicHighScoresGameInfoFactory jinit_BasicHighScoresGameInfoFactory_0()
   {
      jinit_JObject_0();
      jfields_BasicHighScoresGameInfoFactory();
      return this;
   }
};

BasicHighScoresGameInfoFactory BasicHighScoresGameInfoFactory_SINGLETON;

void BasicHighScoresGameInfoFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicHighScoresGameInfoFactory_SINGLETON = (BasicHighScoresGameInfoFactory { }).jinit_BasicHighScoresGameInfoFactory_0();
}

BasicHighScoresGameInfoFactory BasicHighScoresGameInfoFactory_getInstance()
{
        return (BasicHighScoresGameInfoFactory_jclinit(), BasicHighScoresGameInfoFactory_SINGLETON);
}


