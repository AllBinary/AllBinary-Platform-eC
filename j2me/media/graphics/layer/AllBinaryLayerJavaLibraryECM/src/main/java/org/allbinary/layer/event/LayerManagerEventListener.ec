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
// package org.allbinary.layer.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LayerManagerEventListenerInterface"
import "AllBinaryEventObject"
import "LayerManagerEvent"

public class LayerManagerEventListener : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "LayerManagerEventListenerInterface") || !strcmp(jname, "EventListenerInterface") || JObject::jimplements(jname);
   }

   LayerManagerEventListener jinit_LayerManagerEventListener_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
   }
   virtual void onCreateLayerManagerEvent(LayerManagerEvent layerManagerEvent)
   {
   }
   virtual void onDeleteLayerManagerEvent(LayerManagerEvent layerManagerEvent)
   {
   }
};


void LayerManagerEventListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


