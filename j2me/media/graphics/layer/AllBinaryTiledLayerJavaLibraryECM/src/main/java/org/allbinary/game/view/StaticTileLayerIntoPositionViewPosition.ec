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
// package org.allbinary.game.view
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ViewPosition"
import "NullLayer"
import "Layer"
import "AllBinaryLayer"
import "AllBinaryTiledLayer"

public class StaticTileLayerIntoPositionViewPosition : ViewPosition
{
public:
   StaticTileLayerIntoPositionViewPosition jinit_StaticTileLayerIntoPositionViewPosition_0()
   {
      {
        jinit_ViewPosition_3(0, 0, 0);
      }
      return this;
   }
   virtual int getX()
   {
        return ViewPosition::getX() - (StaticTileLayerIntoPositionViewPosition_jclinit(), StaticTileLayerIntoPositionViewPosition_tiledLayer).getXP();
   }
   virtual int getY()
   {
        return ViewPosition::getY() - (StaticTileLayerIntoPositionViewPosition_jclinit(), StaticTileLayerIntoPositionViewPosition_tiledLayer).getYP();
   }
   virtual int getZ()
   {
        return ViewPosition::getZ() - (StaticTileLayerIntoPositionViewPosition_jclinit(), StaticTileLayerIntoPositionViewPosition_tiledLayer).getZP();
   }
};

Layer StaticTileLayerIntoPositionViewPosition_tiledLayer;
AllBinaryLayer StaticTileLayerIntoPositionViewPosition_layer;

void StaticTileLayerIntoPositionViewPosition_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StaticTileLayerIntoPositionViewPosition_tiledLayer = NullLayer_getInstance();
   
   StaticTileLayerIntoPositionViewPosition_layer = (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER);
}

void StaticTileLayerIntoPositionViewPosition_setTiledLayer(AllBinaryTiledLayer tiledLayer)
{
        StaticTileLayerIntoPositionViewPosition_tiledLayer = tiledLayer;
}


