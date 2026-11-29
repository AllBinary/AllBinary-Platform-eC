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
// package org.allbinary.game.input.mapping
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "GameKey"

public class GameInputMapping : JObject
{
public:
   JString name;
   GameKey gameKey;

   void jfields_GameInputMapping()
   {
      StringUtil jtemp1;
    jtemp1 = StringUtil_getInstance();
    this.name = jtemp1.EMPTY_STRING;
    this.gameKey = (GameKey_jclinit(), GameKey_NULL_GAME_KEY);
   }
   GameInputMapping jinit_GameInputMapping_2(JString name, GameKey gameKey)
   {
      jinit_JObject_0();
      jfields_GameInputMapping();
      {
        this.setName(name);
        this.setGameKey(gameKey);
      }
      return this;
   }
   void setGameKey(GameKey gameKey)
   {
        this.gameKey = gameKey;
   }
   virtual GameKey getGameKey()
   {
        return this.gameKey;
   }
   void setName(JString name)
   {
        this.name = name;
   }
   virtual JString getName()
   {
        return this.name;
   }
};


void GameInputMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


