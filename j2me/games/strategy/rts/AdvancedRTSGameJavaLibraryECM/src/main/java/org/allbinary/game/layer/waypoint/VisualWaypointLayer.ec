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
// package org.allbinary.game.layer.waypoint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "WaypointLayer"
import "RemoteInfo"
import "PathFindingLayerInterface"
import "Group"
import "AnimationInterfaceFactoryInterface"
import "ProceduralAnimationInterfaceFactoryInterface"
import "Rectangle"
import "WaypointInfoHudPaintableSingleton"
import "WaypointInfoHudPaintable"
import "SelectionHudPaintable"

public class VisualWaypointLayer : WaypointLayer
{
public:
   VisualWaypointLayer jinit_VisualWaypointLayer_10(RemoteInfo remoteInfo, JObject parentLayer, Group * groupInterface, JString rootName, JString name, JObject animationInterfaceFactoryInterface, JObject proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int x, int y)
   {
      {
        jinit_WaypointLayer_10(remoteInfo, parentLayer, (void *)(groupInterface), rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y);
      }
      return this;
   }
   virtual SelectionHudPaintable createHudPaintable()
   {
        WaypointInfoHudPaintable rtsLayerHudPaintable;
        rtsLayerHudPaintable = WaypointInfoHudPaintableSingleton_getInstance();
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        rtsLayerHudPaintable.setRtsLayer(this);
        return rtsLayerHudPaintable;
   }
   virtual SelectionHudPaintable getHudPaintable()
   {
        WaypointInfoHudPaintable rtsLayerHudPaintable;
        rtsLayerHudPaintable = WaypointInfoHudPaintableSingleton_getInstance();
        return rtsLayerHudPaintable;
   }
};


void VisualWaypointLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


