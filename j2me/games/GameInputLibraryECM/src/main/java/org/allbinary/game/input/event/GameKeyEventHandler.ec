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
// package org.allbinary.game.input.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "PressGameKeyEventHandler"
import "UpGameKeyEventHandler"
import "DownGameKeyEventHandler"
import "EventListenerInterface"

public class GameKeyEventHandler : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   PressGameKeyEventHandler pressGameKeyEventHandler;
   UpGameKeyEventHandler upGameKeyEventHandler;
   DownGameKeyEventHandler downGameKeyEventHandler;

   void jfields_GameKeyEventHandler()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.pressGameKeyEventHandler = PressGameKeyEventHandler_getInstance();
    this.upGameKeyEventHandler = UpGameKeyEventHandler_getInstance();
    this.downGameKeyEventHandler = DownGameKeyEventHandler_getInstance();
   }

   GameKeyEventHandler jinit_GameKeyEventHandler_0()
   {
      jinit_JObject_0();
      jfields_GameKeyEventHandler();
      return this;
   }
   virtual void removeAllListeners()
   {
        this.pressGameKeyEventHandler.removeAllListeners();
        this.upGameKeyEventHandler.removeAllListeners();
        this.downGameKeyEventHandler.removeAllListeners();
   }
   virtual void addListenerForPlayer(JObject eventListenerInterface, int playerInputId)
   {
      UpGameKeyEventHandlerBase jtemp1;
      DownGameKeyEventHandlerBase jtemp2;
        this.logUtil.putF(((JString)((void * (*)(void *))JR_method(eventListenerInterface, "toString"))(eventListenerInterface)), this, this.commonStrings.ADD_LISTENER);
        this.pressGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface);
        jtemp1 = this.upGameKeyEventHandler.getInstanceForPlayer(playerInputId);
        jtemp1.addListenerSingleThreaded(eventListenerInterface);
        jtemp2 = this.downGameKeyEventHandler.getInstanceForPlayer(playerInputId);
        jtemp2.addListenerSingleThreaded(eventListenerInterface);
   }
   virtual void addListener(JObject eventListenerInterface)
   {
        this.logUtil.putF(((JString)((void * (*)(void *))JR_method(eventListenerInterface, "toString"))(eventListenerInterface)), this, this.commonStrings.ADD_LISTENER);
        this.pressGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface);
        this.upGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface);
        this.downGameKeyEventHandler.addListenerSingleThreaded(eventListenerInterface);
   }
   virtual void removeListener(JObject eventListenerInterface)
   {
        this.logUtil.putF(((JString)((void * (*)(void *))JR_method(eventListenerInterface, "toString"))(eventListenerInterface)), this, this.commonStrings.REMOVE_LISTENER);
        this.pressGameKeyEventHandler.removeListenerSingleThreaded(eventListenerInterface);
        this.upGameKeyEventHandler.removeListenerSingleThreaded(eventListenerInterface);
        this.downGameKeyEventHandler.removeListenerSingleThreaded(eventListenerInterface);
   }
};

GameKeyEventHandler GameKeyEventHandler_instance;

void GameKeyEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameKeyEventHandler_instance = (GameKeyEventHandler { }).jinit_GameKeyEventHandler_0();
}

GameKeyEventHandler GameKeyEventHandler_getInstance()
{
        return (GameKeyEventHandler_jclinit(), GameKeyEventHandler_instance);
}


