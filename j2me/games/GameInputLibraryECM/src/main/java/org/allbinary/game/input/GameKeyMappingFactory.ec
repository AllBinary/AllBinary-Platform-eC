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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "GameKey"
import "InputFactory"
import "GameKeyFactory"

public class GameKeyMappingFactory : JObject
{
public:
   GameKey * intKeyToGameKey;

   void jfields_GameKeyMappingFactory()
   {
      InputFactory jtemp3;
    jtemp3 = InputFactory_getInstance();
    this.intKeyToGameKey = ((GameKey *) JR_newArray(sizeof(GameKey), jtemp3.MAX));
   }
   GameKeyMappingFactory jinit_GameKeyMappingFactory_0()
   {
      jinit_JObject_0();
      jfields_GameKeyMappingFactory();
      {
        GameKeyFactory gameKeyFactory;
        gameKeyFactory = GameKeyFactory_getInstance();
        this.setGameKey(gameKeyFactory.NONE);
        this.setGameKey(gameKeyFactory.UP);
        this.setGameKey(gameKeyFactory.DOWN);
        this.setGameKey(gameKeyFactory.LEFT);
        this.setGameKey(gameKeyFactory.RIGHT);
        this.setGameKey(gameKeyFactory.KEY_POUND);
        this.setGameKey(gameKeyFactory.KEY_STAR);
        this.setGameKey(gameKeyFactory.KEY_NUM0);
        this.setGameKey(gameKeyFactory.KEY_NUM1);
        this.setGameKey(gameKeyFactory.KEY_NUM2);
        this.setGameKey(gameKeyFactory.KEY_NUM3);
        this.setGameKey(gameKeyFactory.KEY_NUM4);
        this.setGameKey(gameKeyFactory.KEY_NUM5);
        this.setGameKey(gameKeyFactory.KEY_NUM6);
        this.setGameKey(gameKeyFactory.KEY_NUM7);
        this.setGameKey(gameKeyFactory.KEY_NUM8);
        this.setGameKey(gameKeyFactory.KEY_NUM9);
        this.setGameKey(gameKeyFactory.GAME_A);
        this.setGameKey(gameKeyFactory.GAME_B);
        this.setGameKey(gameKeyFactory.GAME_C);
        this.setGameKey(gameKeyFactory.GAME_D);
        this.setGameKey(gameKeyFactory.FIRE);
        this.setGameKey(gameKeyFactory.LEVEL_DOWN);
        this.setGameKey(gameKeyFactory.LEVEL_UP);
      }
      return this;
   }
   virtual GameKey getGameKey(int key)
   {
        return this.intKeyToGameKey[JR_index((void *)(this.intKeyToGameKey), key)];
   }
   void setGameKey(GameKey gameKey)
   {
        this.intKeyToGameKey[JR_index((void *)(this.intKeyToGameKey), gameKey.getId())] = gameKey;
   }
};

JObject GameKeyMappingFactory_instance;

void GameKeyMappingFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   GameKeyMappingFactory_instance = jtemp1.NULL_OBJECT;
}

GameKeyMappingFactory GameKeyMappingFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((GameKeyMappingFactory_jclinit(), GameKeyMappingFactory_instance) == jtemp2.NULL_OBJECT) {
            GameKeyMappingFactory_instance = (GameKeyMappingFactory { }).jinit_GameKeyMappingFactory_0();
        }
        return ((GameKeyMappingFactory)((GameKeyMappingFactory_jclinit(), GameKeyMappingFactory_instance)));
}


