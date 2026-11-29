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
import "AllBinaryLayerManager"
import "GameKeyEvent"

public class GameInputProcessor : JObject
{
public:
   GameInputProcessor jinit_GameInputProcessor_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void processReleasedEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void processAnalog(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent, int analogValue)
   {
   }
   virtual void process(AllBinaryLayerManager allbinaryLayerManager, Integer keyAsInteger)
   {
   }
   virtual void processReleased(AllBinaryLayerManager allbinaryLayerManager, Integer keyAsInteger)
   {
   }
};

GameInputProcessor GameInputProcessor_instance;

void GameInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameInputProcessor_instance = (GameInputProcessor { }).jinit_GameInputProcessor_0();
}

GameInputProcessor GameInputProcessor_getInstance()
{
        return (GameInputProcessor_jclinit(), GameInputProcessor_instance);
}


