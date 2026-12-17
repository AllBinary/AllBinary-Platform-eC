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
// package org.allbinary.game.layer.hud.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "NullEventListener"
import "EventListenerInterface"
import "BasicArrayList"
import "GameNotificationListenerInterface"
import "GameNotificationEvent"
import "AllBinaryEventObject"

public class GameNotificationEventHandler : BasicEventHandler
{
public:
   bool enabled;

   void jfields_GameNotificationEventHandler()
   {
    this.enabled = true;
   }
   GameNotificationEventHandler jinit_GameNotificationEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      jfields_GameNotificationEventHandler();
      {
      }
      return this;
   }
   virtual void removeAllListeners()
   {
        JObject eventListenerInterface;
        BasicArrayList list;
        eventListenerInterface = (NullEventListener_jclinit(), NullEventListener_NULL_EVENT_LISTENER);
        list = this.eventListenerInterfaceList;
        if (list.size() > 0) {
            eventListenerInterface = ((JObject)(list.objectArray[JR_index((void *)(list.objectArray), 0)]));
        }
        BasicEventHandler::removeAllListeners();
        if (eventListenerInterface != (NullEventListener_jclinit(), NullEventListener_NULL_EVENT_LISTENER)) {
            this.addListenerInterface(eventListenerInterface);
        }
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject gameNotificationListenerInterface;
        if (!this.enabled) {
            return;
        }
        gameNotificationListenerInterface = ((JObject)(eventListenerInterface));
        ((void (*)(void *, void *))JR_method(gameNotificationListenerInterface, "onGameNotificationEvent"))(gameNotificationListenerInterface, ((GameNotificationEvent)(eventObject)));
   }
};

GameNotificationEventHandler GameNotificationEventHandler_instance;

void GameNotificationEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameNotificationEventHandler_instance = (GameNotificationEventHandler { }).jinit_GameNotificationEventHandler_0();
}

GameNotificationEventHandler GameNotificationEventHandler_getInstance()
{
        return (GameNotificationEventHandler_jclinit(), GameNotificationEventHandler_instance);
}


