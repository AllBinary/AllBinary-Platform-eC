/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer.waypoint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PathFindingLayerInterface"

public class WaypointRunnableLogHelper : JObject
{
public:

   WaypointRunnableLogHelper jinit_WaypointRunnableLogHelper_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void start(JObject pathFindingLayerInterface)
   {
   }
   virtual void end(JObject pathFindingLayerInterface)
   {
   }
};

WaypointRunnableLogHelper WaypointRunnableLogHelper_instance;

void WaypointRunnableLogHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WaypointRunnableLogHelper_instance = (WaypointRunnableLogHelper { }).jinit_WaypointRunnableLogHelper_0();
}

WaypointRunnableLogHelper WaypointRunnableLogHelper_getInstance()
{
        return (WaypointRunnableLogHelper_jclinit(), WaypointRunnableLogHelper_instance);
}


