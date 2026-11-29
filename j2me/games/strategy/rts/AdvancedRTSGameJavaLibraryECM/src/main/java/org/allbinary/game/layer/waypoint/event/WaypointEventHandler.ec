/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "WaypointEventListenerInterface"
import "RTSLayerEvent"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class WaypointEventHandler : BasicEventHandler
{
public:
   WaypointEventHandler jinit_WaypointEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject waypointEventListenerInterface;
        waypointEventListenerInterface = (((JObject)(eventListenerInterface)));
        ((void (*)(void *, void *))JR_method(waypointEventListenerInterface, "onWaypointEvent"))(waypointEventListenerInterface, ((RTSLayerEvent)(eventObject)));
   }
};


void WaypointEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


