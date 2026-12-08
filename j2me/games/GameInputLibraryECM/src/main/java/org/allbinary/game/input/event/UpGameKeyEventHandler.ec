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
import "UpGameKeyEventHandlerBase"
import "LocalPlayerInputIdFactory"
import "EventListenerInterface"

public class UpGameKeyEventHandler : UpGameKeyEventHandlerBase
{
public:
   LocalPlayerInputIdFactory playerInputIdFactory;

   void jfields_UpGameKeyEventHandler()
   {
    this.playerInputIdFactory = LocalPlayerInputIdFactory_getInstance();
   }
   virtual UpGameKeyEventHandlerBase getInstanceForDevice(int deviceId)
   {
        int playerInputId;
        playerInputId = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return (UpGameKeyEventHandler_jclinit(), UpGameKeyEventHandler_instanceArray)[playerInputId];
   }
   virtual UpGameKeyEventHandlerBase getInstanceForPlayer(int playerInputId)
   {
        return (UpGameKeyEventHandler_jclinit(), UpGameKeyEventHandler_instanceArray)[playerInputId];
   }
   UpGameKeyEventHandler jinit_UpGameKeyEventHandler_0()
   {
      jinit_UpGameKeyEventHandlerBase_0();
      jfields_UpGameKeyEventHandler();
      {
      }
      return this;
   }
   virtual void removeAllListeners()
   {
      UpGameKeyEventHandlerBase jtemp1;
        UpGameKeyEventHandlerBase::removeAllListeners();
        { int index; for (index = JR_len((UpGameKeyEventHandler_jclinit(), UpGameKeyEventHandler_instanceArray)) - 1; index >= 0; index--) {
            jtemp1 = (UpGameKeyEventHandler_jclinit(), UpGameKeyEventHandler_instanceArray)[index];
            jtemp1.removeAllListeners();
        } }
   }
   virtual void removeListenerSingleThreaded(JObject eventListenerInterface)
   {
      UpGameKeyEventHandlerBase jtemp2;
        UpGameKeyEventHandlerBase::removeListenerSingleThreaded(eventListenerInterface);
        { int index; for (index = JR_len((UpGameKeyEventHandler_jclinit(), UpGameKeyEventHandler_instanceArray)) - 1; index >= 0; index--) {
            jtemp2 = (UpGameKeyEventHandler_jclinit(), UpGameKeyEventHandler_instanceArray)[index];
            jtemp2.removeListenerSingleThreaded(eventListenerInterface);
        } }
   }
   virtual void removeListener(JObject eventListenerInterface)
   {
      UpGameKeyEventHandlerBase jtemp3;
        UpGameKeyEventHandlerBase::removeListener(eventListenerInterface);
        { int index; for (index = JR_len((UpGameKeyEventHandler_jclinit(), UpGameKeyEventHandler_instanceArray)) - 1; index >= 0; index--) {
            jtemp3 = (UpGameKeyEventHandler_jclinit(), UpGameKeyEventHandler_instanceArray)[index];
            jtemp3.removeListener(eventListenerInterface);
        } }
   }
};

UpGameKeyEventHandler UpGameKeyEventHandler_instance;
UpGameKeyEventHandlerBase * UpGameKeyEventHandler_instanceArray;

void UpGameKeyEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UpGameKeyEventHandler_instance = (UpGameKeyEventHandler { }).jinit_UpGameKeyEventHandler_0();
   
   UpGameKeyEventHandler_instanceArray = ((UpGameKeyEventHandlerBase *) JR_arrayOfRef(6, (UpGameKeyEventHandlerBase { }).jinit_UpGameKeyEventHandlerBase_0(), (UpGameKeyEventHandlerBase { }).jinit_UpGameKeyEventHandlerBase_0(), (UpGameKeyEventHandlerBase { }).jinit_UpGameKeyEventHandlerBase_0(), (UpGameKeyEventHandlerBase { }).jinit_UpGameKeyEventHandlerBase_0(), (UpGameKeyEventHandlerBase { }).jinit_UpGameKeyEventHandlerBase_0(), (UpGameKeyEventHandlerBase { }).jinit_UpGameKeyEventHandlerBase_0()));
}

UpGameKeyEventHandler UpGameKeyEventHandler_getInstance()
{
        return (UpGameKeyEventHandler_jclinit(), UpGameKeyEventHandler_instance);
}


