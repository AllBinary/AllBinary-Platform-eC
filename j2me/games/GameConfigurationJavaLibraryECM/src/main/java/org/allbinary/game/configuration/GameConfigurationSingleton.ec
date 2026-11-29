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
// package org.allbinary.game.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayList"
import "ABHashtable"
import "BasicArrayListD"
import "StdUtil"
import "GameConfiguration"

public class GameConfigurationSingleton : JObject
{
public:
   BasicArrayList list;
   ABHashtable hashtable;
   GameConfigurationSingleton jinit_GameConfigurationSingleton_0()
   {
      StdUtil jtemp1;
      jinit_JObject_0();
      {
        this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp1 = StdUtil_getInstance();
        this.hashtable = jtemp1.createHashtable();
      }
      return this;
   }
   virtual GameConfiguration getInstanceByName(JString name)
   {
        return ((GameConfiguration)(this.hashtable.get_(name)));
   }
   virtual BasicArrayList getOptionsBasicArrayList()
   {
        return this.list;
   }
   virtual void add(GameConfiguration gameConfiguration)
   {
        this.list.add(gameConfiguration);
   }
   virtual ABHashtable getHashtable()
   {
        return this.hashtable;
   }
};

GameConfigurationSingleton GameConfigurationSingleton_SINGLETON;

void GameConfigurationSingleton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameConfigurationSingleton_SINGLETON = (GameConfigurationSingleton { }).jinit_GameConfigurationSingleton_0();
}

GameConfigurationSingleton GameConfigurationSingleton_getInstance()
{
        return (GameConfigurationSingleton_jclinit(), GameConfigurationSingleton_SINGLETON);
}


