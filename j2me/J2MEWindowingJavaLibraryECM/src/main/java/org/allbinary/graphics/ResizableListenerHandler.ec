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
import "ResizableListenerInterface"

public class ResizableListenerHandler : JObject
{
public:

   ResizableListenerHandler jinit_ResizableListenerHandler_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void setListener(JObject resizableListenerInterface)
   {
   }
   virtual void fire(bool isFullScreen)
   {
   }
   virtual void fireEvent(bool value)
   {
   }
};

ResizableListenerHandler ResizableListenerHandler_instance;

void ResizableListenerHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ResizableListenerHandler_instance = (ResizableListenerHandler { }).jinit_ResizableListenerHandler_0();
}

ResizableListenerHandler ResizableListenerHandler_getInstance()
{
        return (ResizableListenerHandler_jclinit(), ResizableListenerHandler_instance);
}


