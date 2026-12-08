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
import "DownGameKeyEventHandlerBase"
import "LocalPlayerInputIdFactory"
import "EventListenerInterface"

public class DownGameKeyEventHandler : DownGameKeyEventHandlerBase
{
public:
   LocalPlayerInputIdFactory playerInputIdFactory;

   void jfields_DownGameKeyEventHandler()
   {
    this.playerInputIdFactory = LocalPlayerInputIdFactory_getInstance();
   }
   virtual DownGameKeyEventHandlerBase getInstanceForDevice(int deviceId)
   {
        int playerInputId;
        playerInputId = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return (DownGameKeyEventHandler_jclinit(), DownGameKeyEventHandler_instanceArray)[playerInputId];
   }
   virtual DownGameKeyEventHandlerBase getInstanceForPlayer(int playerInputId)
   {
        return (DownGameKeyEventHandler_jclinit(), DownGameKeyEventHandler_instanceArray)[playerInputId];
   }
   DownGameKeyEventHandler jinit_DownGameKeyEventHandler_0()
   {
      jinit_DownGameKeyEventHandlerBase_0();
      jfields_DownGameKeyEventHandler();
      {
      }
      return this;
   }
   virtual void removeAllListeners()
   {
      DownGameKeyEventHandlerBase jtemp1;
        DownGameKeyEventHandlerBase::removeAllListeners();
        { int index; for (index = JR_len((DownGameKeyEventHandler_jclinit(), DownGameKeyEventHandler_instanceArray)) - 1; index >= 0; index--) {
            jtemp1 = (DownGameKeyEventHandler_jclinit(), DownGameKeyEventHandler_instanceArray)[index];
            jtemp1.removeAllListeners();
        } }
   }
   virtual void removeListenerSingleThreaded(JObject eventListenerInterface)
   {
      DownGameKeyEventHandlerBase jtemp2;
        DownGameKeyEventHandlerBase::removeListenerSingleThreaded(eventListenerInterface);
        { int index; for (index = JR_len((DownGameKeyEventHandler_jclinit(), DownGameKeyEventHandler_instanceArray)) - 1; index >= 0; index--) {
            jtemp2 = (DownGameKeyEventHandler_jclinit(), DownGameKeyEventHandler_instanceArray)[index];
            jtemp2.removeListenerSingleThreaded(eventListenerInterface);
        } }
   }
   virtual void removeListener(JObject eventListenerInterface)
   {
      DownGameKeyEventHandlerBase jtemp3;
        DownGameKeyEventHandlerBase::removeListener(eventListenerInterface);
        { int index; for (index = JR_len((DownGameKeyEventHandler_jclinit(), DownGameKeyEventHandler_instanceArray)) - 1; index >= 0; index--) {
            jtemp3 = (DownGameKeyEventHandler_jclinit(), DownGameKeyEventHandler_instanceArray)[index];
            jtemp3.removeListener(eventListenerInterface);
        } }
   }
};

DownGameKeyEventHandler DownGameKeyEventHandler_instance;
DownGameKeyEventHandlerBase * DownGameKeyEventHandler_instanceArray;

void DownGameKeyEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DownGameKeyEventHandler_instance = (DownGameKeyEventHandler { }).jinit_DownGameKeyEventHandler_0();
   
   DownGameKeyEventHandler_instanceArray = ((DownGameKeyEventHandlerBase *) JR_arrayOfRef(6, (DownGameKeyEventHandlerBase { }).jinit_DownGameKeyEventHandlerBase_0(), (DownGameKeyEventHandlerBase { }).jinit_DownGameKeyEventHandlerBase_0(), (DownGameKeyEventHandlerBase { }).jinit_DownGameKeyEventHandlerBase_0(), (DownGameKeyEventHandlerBase { }).jinit_DownGameKeyEventHandlerBase_0(), (DownGameKeyEventHandlerBase { }).jinit_DownGameKeyEventHandlerBase_0(), (DownGameKeyEventHandlerBase { }).jinit_DownGameKeyEventHandlerBase_0()));
}

DownGameKeyEventHandler DownGameKeyEventHandler_getInstance()
{
        return (DownGameKeyEventHandler_jclinit(), DownGameKeyEventHandler_instance);
}


