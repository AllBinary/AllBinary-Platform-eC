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
import "UpKeyEventHandlerBase"
import "LocalPlayerInputIdFactory"
import "EventListenerInterface"

public class UpKeyEventHandler : UpKeyEventHandlerBase
{
public:
   LocalPlayerInputIdFactory playerInputIdFactory;

   void jfields_UpKeyEventHandler()
   {
    this.playerInputIdFactory = LocalPlayerInputIdFactory_getInstance();
   }
   virtual UpKeyEventHandlerBase getInstanceForDevice(int deviceId)
   {
        int playerInputId;
        playerInputId = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return (UpKeyEventHandler_jclinit(), UpKeyEventHandler_instanceArray)[playerInputId];
   }
   virtual UpKeyEventHandlerBase getInstanceForPlayer(int playerInputId)
   {
        return (UpKeyEventHandler_jclinit(), UpKeyEventHandler_instanceArray)[playerInputId];
   }
   UpKeyEventHandler jinit_UpKeyEventHandler_0()
   {
      jinit_UpKeyEventHandlerBase_0();
      jfields_UpKeyEventHandler();
      {
      }
      return this;
   }
   virtual void removeAllListeners()
   {
      UpKeyEventHandlerBase jtemp1;
        UpKeyEventHandlerBase::removeAllListeners();
        { int index; for (index = JR_len((UpKeyEventHandler_jclinit(), UpKeyEventHandler_instanceArray)) - 1; index >= 0; index--) {
            jtemp1 = (UpKeyEventHandler_jclinit(), UpKeyEventHandler_instanceArray)[index];
            jtemp1.removeAllListeners();
        } }
   }
   virtual void removeListenerSingleThreaded(JObject eventListenerInterface)
   {
      UpKeyEventHandlerBase jtemp2;
        UpKeyEventHandlerBase::removeListenerSingleThreaded(eventListenerInterface);
        { int index; for (index = JR_len((UpKeyEventHandler_jclinit(), UpKeyEventHandler_instanceArray)) - 1; index >= 0; index--) {
            jtemp2 = (UpKeyEventHandler_jclinit(), UpKeyEventHandler_instanceArray)[index];
            jtemp2.removeListenerSingleThreaded(eventListenerInterface);
        } }
   }
   virtual void removeListener(JObject eventListenerInterface)
   {
      UpKeyEventHandlerBase jtemp3;
        UpKeyEventHandlerBase::removeListener(eventListenerInterface);
        { int index; for (index = JR_len((UpKeyEventHandler_jclinit(), UpKeyEventHandler_instanceArray)) - 1; index >= 0; index--) {
            jtemp3 = (UpKeyEventHandler_jclinit(), UpKeyEventHandler_instanceArray)[index];
            jtemp3.removeListener(eventListenerInterface);
        } }
   }
};

UpKeyEventHandler UpKeyEventHandler_instance;
UpKeyEventHandlerBase * UpKeyEventHandler_instanceArray;

void UpKeyEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UpKeyEventHandler_instance = (UpKeyEventHandler { }).jinit_UpKeyEventHandler_0();
   
   UpKeyEventHandler_instanceArray = ((UpKeyEventHandlerBase *) JR_arrayOfRef(6, (UpKeyEventHandlerBase { }).jinit_UpKeyEventHandlerBase_0(), (UpKeyEventHandlerBase { }).jinit_UpKeyEventHandlerBase_0(), (UpKeyEventHandlerBase { }).jinit_UpKeyEventHandlerBase_0(), (UpKeyEventHandlerBase { }).jinit_UpKeyEventHandlerBase_0(), (UpKeyEventHandlerBase { }).jinit_UpKeyEventHandlerBase_0(), (UpKeyEventHandlerBase { }).jinit_UpKeyEventHandlerBase_0()));
}

UpKeyEventHandler UpKeyEventHandler_getInstance()
{
        return (UpKeyEventHandler_jclinit(), UpKeyEventHandler_instance);
}


