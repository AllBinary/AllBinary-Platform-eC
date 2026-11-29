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
// package org.allbinary.game.configuration.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "GameInitializedListenerInterface"
import "GameInitializedEvent"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class GameInitializedEventHandler : BasicEventHandler
{
public:
   GameInitializedEventHandler jinit_GameInitializedEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject gameInitializedListenerInterface;
        gameInitializedListenerInterface = (((JObject)(eventListenerInterface)));
        ((void (*)(void *, void *))JR_method(gameInitializedListenerInterface, "onGameInitialized"))(gameInitializedListenerInterface, ((GameInitializedEvent)(eventObject)));
   }
};

GameInitializedEventHandler GameInitializedEventHandler_gameKeyEventHandler;

void GameInitializedEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameInitializedEventHandler_gameKeyEventHandler = (GameInitializedEventHandler { }).jinit_GameInitializedEventHandler_0();
}

GameInitializedEventHandler GameInitializedEventHandler_getInstance()
{
        return (GameInitializedEventHandler_jclinit(), GameInitializedEventHandler_gameKeyEventHandler);
}


