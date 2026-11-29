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
// package org.allbinary.game.configuration.persistance
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "KeyValuePersistance"
import "GamePersistanceStrings"

public class GamePersistanceSingleton : KeyValuePersistance
{
public:
   GamePersistanceSingleton jinit_GamePersistanceSingleton_0()
   {
      GamePersistanceStrings jtemp1;
      {
        jtemp1 = GamePersistanceStrings_getInstance();
        jinit_KeyValuePersistance_1(jtemp1.SAVED_GAME_RECORD_ID);
      }
      return this;
   }
};

GamePersistanceSingleton GamePersistanceSingleton_GAME_PERSISTANCE;

void GamePersistanceSingleton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GamePersistanceSingleton_GAME_PERSISTANCE = (GamePersistanceSingleton { }).jinit_GamePersistanceSingleton_0();
}

GamePersistanceSingleton GamePersistanceSingleton_getInstance()
{
        return (GamePersistanceSingleton_jclinit(), GamePersistanceSingleton_GAME_PERSISTANCE);
}


