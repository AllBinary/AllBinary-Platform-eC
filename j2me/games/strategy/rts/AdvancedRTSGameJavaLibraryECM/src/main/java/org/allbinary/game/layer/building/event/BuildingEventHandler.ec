/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.building.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "BuildingEventListenerInterface"
import "RTSLayerEvent"
import "AllBinaryEventObject"
import "EventListenerInterface"

public class BuildingEventHandler : BasicEventHandler
{
public:
   BuildingEventHandler jinit_BuildingEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      {
      }
      return this;
   }
   virtual void process(AllBinaryEventObject eventObject, JObject eventListenerInterface)
   {
        JObject buildingEventListenerInterface;
        buildingEventListenerInterface = (((JObject)(eventListenerInterface)));
        ((void (*)(void *, void *))JR_method(buildingEventListenerInterface, "onBuildingEvent"))(buildingEventListenerInterface, ((RTSLayerEvent)(eventObject)));
   }
};

BuildingEventHandler BuildingEventHandler_eventHandler;

void BuildingEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BuildingEventHandler_eventHandler = (BuildingEventHandler { }).jinit_BuildingEventHandler_0();
}

BuildingEventHandler BuildingEventHandler_getInstance()
{
        return (BuildingEventHandler_jclinit(), BuildingEventHandler_eventHandler);
}


