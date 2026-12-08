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
// package org.allbinary.game.behavior.topview
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TopViewCharacterBehavior"
import "LogUtil"
import "TrackingEventHandler"
import "TrackingEventCircularStaticPool"
import "AllBinaryLayer"
import "Direction"
import "BasicGeographicMap"
import "GeographicMapCellPosition"
import "BasicGeographicMapUtil"
import "DisplayInfoSingleton"
import "AllBinaryTiledLayer"

public class PlayerTopViewCharacterBehavior : TopViewCharacterBehavior
{
public:
   LogUtil logUtil;

   void jfields_PlayerTopViewCharacterBehavior()
   {
    this.logUtil = LogUtil_getInstance();
   }

   PlayerTopViewCharacterBehavior jinit_PlayerTopViewCharacterBehavior_0()
   {
      jinit_TopViewCharacterBehavior_0();
      jfields_PlayerTopViewCharacterBehavior();
      return this;
   }
   virtual void terrainEvent(AllBinaryLayer layer, Direction direction, int x, int y, BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellPosition geographicMapCellPosition)
   {
      TrackingEventHandler jtemp1;
      TrackingEventCircularStaticPool jtemp2;
        jtemp2 = TrackingEventCircularStaticPool_getInstance();
        jtemp1 = TrackingEventHandler_getInstance();
        jtemp1.fireEvent(jtemp2.getNextInstance(layer));
   }
   virtual void terrainMove(AllBinaryLayer layer, BasicGeographicMap * geographicMapInterfaceArray, int x, int y)
   {
        BasicGeographicMapUtil basicGeographicMapUtil;
        basicGeographicMapUtil = BasicGeographicMapUtil_getInstance();
        basicGeographicMapUtil.setPosition((void *)(geographicMapInterfaceArray), x, y);
   }
   void moveIfOnScreen(AllBinaryLayer layer, int ax, int ay)
   {
   }
   bool isTiledLayerMoveable(AllBinaryTiledLayer terrainTiledLayer, int x, int y)
   {
      DisplayInfoSingleton jtemp3;
        jtemp3 = DisplayInfoSingleton_getInstance();
        return (terrainTiledLayer.getXP() + jtemp3.getLastWidth() < terrainTiledLayer.getWidth() || x < 0) && (terrainTiledLayer.getXP() > 0 || x > 0);
   }
};


void PlayerTopViewCharacterBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


