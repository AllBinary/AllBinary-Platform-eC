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
// package org.allbinary.game.layer.waypoint.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "WaypointEventHandler"
import "Group"

public class WaypointEventHandlerFactory : JObject
{
public:

   WaypointEventHandlerFactory jinit_WaypointEventHandlerFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

WaypointEventHandler * WaypointEventHandlerFactory_eventHandlerArray;

void WaypointEventHandlerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WaypointEventHandlerFactory_eventHandlerArray = ((WaypointEventHandler *) JR_arrayOfRef(10, (WaypointEventHandler { }).jinit_WaypointEventHandler_0(), (WaypointEventHandler { }).jinit_WaypointEventHandler_0(), (WaypointEventHandler { }).jinit_WaypointEventHandler_0(), (WaypointEventHandler { }).jinit_WaypointEventHandler_0(), (WaypointEventHandler { }).jinit_WaypointEventHandler_0(), (WaypointEventHandler { }).jinit_WaypointEventHandler_0(), (WaypointEventHandler { }).jinit_WaypointEventHandler_0(), (WaypointEventHandler { }).jinit_WaypointEventHandler_0(), (WaypointEventHandler { }).jinit_WaypointEventHandler_0(), (WaypointEventHandler { }).jinit_WaypointEventHandler_0()));
}

WaypointEventHandler WaypointEventHandlerFactory_getInstance1(Group groupInterface)
{
        int groupId;
        groupId = ((int) groupInterface.getGroupId());
        return (WaypointEventHandlerFactory_jclinit(), WaypointEventHandlerFactory_eventHandlerArray)[groupId];
}

void WaypointEventHandlerFactory_removeAll()
{
      WaypointEventHandler jtemp1;
        { int index; for (index = JR_len((WaypointEventHandlerFactory_jclinit(), WaypointEventHandlerFactory_eventHandlerArray)) - 1; index >= 0; index--) {
            jtemp1 = (WaypointEventHandlerFactory_jclinit(), WaypointEventHandlerFactory_eventHandlerArray)[index];
            jtemp1.removeAllListeners();
        } }
}


