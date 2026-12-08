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
import "DownKeyEventHandlerBase"
import "LocalPlayerInputIdFactory"
import "EventListenerInterface"

public class DownKeyEventHandler : DownKeyEventHandlerBase
{
public:
   LocalPlayerInputIdFactory playerInputIdFactory;

   void jfields_DownKeyEventHandler()
   {
    this.playerInputIdFactory = LocalPlayerInputIdFactory_getInstance();
   }
   virtual DownKeyEventHandlerBase getInstanceForDevice(int deviceId)
   {
        int playerInputId;
        playerInputId = this.playerInputIdFactory.getPlayerForDevice(deviceId);
        return (DownKeyEventHandler_jclinit(), DownKeyEventHandler_instanceArray)[playerInputId];
   }
   virtual DownKeyEventHandlerBase getInstanceForPlayer(int playerInputId)
   {
        return (DownKeyEventHandler_jclinit(), DownKeyEventHandler_instanceArray)[playerInputId];
   }
   DownKeyEventHandler jinit_DownKeyEventHandler_0()
   {
      jinit_DownKeyEventHandlerBase_0();
      jfields_DownKeyEventHandler();
      {
      }
      return this;
   }
   virtual void removeAllListeners()
   {
      DownKeyEventHandlerBase jtemp1;
        DownKeyEventHandlerBase::removeAllListeners();
        { int index; for (index = JR_len((DownKeyEventHandler_jclinit(), DownKeyEventHandler_instanceArray)) - 1; index >= 0; index--) {
            jtemp1 = (DownKeyEventHandler_jclinit(), DownKeyEventHandler_instanceArray)[index];
            jtemp1.removeAllListeners();
        } }
   }
   virtual void removeListenerSingleThreaded(JObject eventListenerInterface)
   {
      DownKeyEventHandlerBase jtemp2;
        DownKeyEventHandlerBase::removeListenerSingleThreaded(eventListenerInterface);
        { int index; for (index = JR_len((DownKeyEventHandler_jclinit(), DownKeyEventHandler_instanceArray)) - 1; index >= 0; index--) {
            jtemp2 = (DownKeyEventHandler_jclinit(), DownKeyEventHandler_instanceArray)[index];
            jtemp2.removeListenerSingleThreaded(eventListenerInterface);
        } }
   }
   virtual void removeListener(JObject eventListenerInterface)
   {
      DownKeyEventHandlerBase jtemp3;
        DownKeyEventHandlerBase::removeListener(eventListenerInterface);
        { int index; for (index = JR_len((DownKeyEventHandler_jclinit(), DownKeyEventHandler_instanceArray)) - 1; index >= 0; index--) {
            jtemp3 = (DownKeyEventHandler_jclinit(), DownKeyEventHandler_instanceArray)[index];
            jtemp3.removeListener(eventListenerInterface);
        } }
   }
};

DownKeyEventHandler DownKeyEventHandler_instance;
DownKeyEventHandlerBase * DownKeyEventHandler_instanceArray;

void DownKeyEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DownKeyEventHandler_instance = (DownKeyEventHandler { }).jinit_DownKeyEventHandler_0();
   
   DownKeyEventHandler_instanceArray = ((DownKeyEventHandlerBase *) JR_arrayOfRef(6, (DownKeyEventHandlerBase { }).jinit_DownKeyEventHandlerBase_0(), (DownKeyEventHandlerBase { }).jinit_DownKeyEventHandlerBase_0(), (DownKeyEventHandlerBase { }).jinit_DownKeyEventHandlerBase_0(), (DownKeyEventHandlerBase { }).jinit_DownKeyEventHandlerBase_0(), (DownKeyEventHandlerBase { }).jinit_DownKeyEventHandlerBase_0(), (DownKeyEventHandlerBase { }).jinit_DownKeyEventHandlerBase_0()));
}

DownKeyEventHandler DownKeyEventHandler_getInstance()
{
        return (DownKeyEventHandler_jclinit(), DownKeyEventHandler_instance);
}


