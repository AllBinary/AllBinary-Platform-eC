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
import "GameType"
import "StringUtil"

public class GameTypeFactory : JObject
{
public:
   GameType * NULL_GAME_TYPE_ARRAY;
   GameType NONE;
   GameType SINGLE_PLAYER;
   GameType MULTI_PLAYER;
   GameType BOT;

   void jfields_GameTypeFactory()
   {
      StringUtil jtemp1;
    this.NULL_GAME_TYPE_ARRAY = ((GameType *) JR_newArray(sizeof(GameType), 0));
    jtemp1 = StringUtil_getInstance();
    this.NONE = (GameType { }).jinit_GameType_1(jtemp1.NULL_STRING);
    this.SINGLE_PLAYER = (GameType { }).jinit_GameType_1(JR_lit("Single Player"));
    this.MULTI_PLAYER = (GameType { }).jinit_GameType_1(JR_lit("Multi Player"));
    this.BOT = (GameType { }).jinit_GameType_1(JR_lit("Artificial Player"));
   }

   GameTypeFactory jinit_GameTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_GameTypeFactory();
      return this;
   }
};

GameTypeFactory GameTypeFactory_instance;

void GameTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameTypeFactory_instance = (GameTypeFactory { }).jinit_GameTypeFactory_0();
}

GameTypeFactory GameTypeFactory_getInstance()
{
        return (GameTypeFactory_jclinit(), GameTypeFactory_instance);
}


