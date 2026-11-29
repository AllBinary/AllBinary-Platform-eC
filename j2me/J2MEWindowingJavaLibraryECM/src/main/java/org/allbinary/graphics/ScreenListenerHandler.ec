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
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ScreenEmptyListener"
import "ScreenListenerInterface"

public class ScreenListenerHandler : JObject
{
public:
   JObject screenListenerInterface;

   void jfields_ScreenListenerHandler()
   {
    this.screenListenerInterface = (ScreenEmptyListener { }).jinit_ScreenEmptyListener_0();
   }

   ScreenListenerHandler jinit_ScreenListenerHandler_0()
   {
      jinit_JObject_0();
      jfields_ScreenListenerHandler();
      return this;
   }
   virtual void setListener(JObject screenListenerInterface)
   {
        this.screenListenerInterface = screenListenerInterface;
   }
   virtual void fireWithState(bool isFullScreen)
   {
        ((void (*)(void *, bool))JR_method(this.screenListenerInterface, "onFullScreen"))(this.screenListenerInterface, isFullScreen);
   }
   virtual void fire()
   {
        ((void (*)(void *))JR_method(this.screenListenerInterface, "onFullScreenDisplay"))(this.screenListenerInterface);
   }
};

ScreenListenerHandler ScreenListenerHandler_instance;

void ScreenListenerHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ScreenListenerHandler_instance = (ScreenListenerHandler { }).jinit_ScreenListenerHandler_0();
}

ScreenListenerHandler ScreenListenerHandler_getInstance()
{
        return (ScreenListenerHandler_jclinit(), ScreenListenerHandler_instance);
}


