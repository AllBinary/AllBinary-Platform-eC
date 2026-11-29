/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

public class GamePersistanceStrings : JObject
{
public:
   JString SAVED_GAME_RECORD_ID;
   JString SAVED_GAME_CONFIGURATION_RECORD_ID;
   JString DEFAULT_INPUT_MAPPING_RECORD_ID;
   JString SAVED_INPUT_CONFIGURATION_RECORD_ID;

   void jfields_GamePersistanceStrings()
   {
    this.SAVED_GAME_RECORD_ID = JR_lit("_SG");
    this.SAVED_GAME_CONFIGURATION_RECORD_ID = JR_lit("_SGC");
    this.DEFAULT_INPUT_MAPPING_RECORD_ID = JR_lit("_DIM");
    this.SAVED_INPUT_CONFIGURATION_RECORD_ID = JR_lit("_SIC");
   }

   GamePersistanceStrings jinit_GamePersistanceStrings_0()
   {
      jinit_JObject_0();
      jfields_GamePersistanceStrings();
      return this;
   }
};

GamePersistanceStrings GamePersistanceStrings_instance;

void GamePersistanceStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GamePersistanceStrings_instance = (GamePersistanceStrings { }).jinit_GamePersistanceStrings_0();
}

GamePersistanceStrings GamePersistanceStrings_getInstance()
{
        return (GamePersistanceStrings_jclinit(), GamePersistanceStrings_instance);
}


