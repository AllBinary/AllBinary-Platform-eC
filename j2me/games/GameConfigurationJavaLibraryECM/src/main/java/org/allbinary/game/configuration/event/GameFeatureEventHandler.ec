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
import "GameFeatureListenerInterface"
import "GameFeatureEvent"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class GameFeatureEventHandler : BasicEventHandler
{
public:
   GameFeatureEventHandler jinit_GameFeatureEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject gameFeatureListenerInterface;
        gameFeatureListenerInterface = (((JObject)(eventListenerInterface)));
        ((void (*)(void *, void *))JR_method(gameFeatureListenerInterface, "onGameFeatureChange"))(gameFeatureListenerInterface, ((GameFeatureEvent)(eventObject)));
   }
};

GameFeatureEventHandler GameFeatureEventHandler_gameKeyEventHandler;

void GameFeatureEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameFeatureEventHandler_gameKeyEventHandler = (GameFeatureEventHandler { }).jinit_GameFeatureEventHandler_0();
}

GameFeatureEventHandler GameFeatureEventHandler_getInstance()
{
        return (GameFeatureEventHandler_jclinit(), GameFeatureEventHandler_gameKeyEventHandler);
}


