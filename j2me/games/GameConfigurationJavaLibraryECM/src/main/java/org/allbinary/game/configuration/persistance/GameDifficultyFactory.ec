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

public class GameDifficultyFactory : JObject
{
public:
   int level;

   void jfields_GameDifficultyFactory()
   {
    this.level = 0;
   }

   GameDifficultyFactory jinit_GameDifficultyFactory_0()
   {
      jinit_JObject_0();
      jfields_GameDifficultyFactory();
      return this;
   }
   virtual void setLevel(int level)
   {
        this.level = level;
   }
   virtual int getLevel()
   {
        return this.level;
   }
};

GameDifficultyFactory GameDifficultyFactory_instance;

void GameDifficultyFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameDifficultyFactory_instance = (GameDifficultyFactory { }).jinit_GameDifficultyFactory_0();
}

GameDifficultyFactory GameDifficultyFactory_getInstance()
{
        return (GameDifficultyFactory_jclinit(), GameDifficultyFactory_instance);
}


