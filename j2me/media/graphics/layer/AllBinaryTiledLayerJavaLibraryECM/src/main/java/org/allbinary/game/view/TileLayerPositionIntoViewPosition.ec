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
import "AllBinaryTiledLayer"

public class TileLayerPositionIntoViewPosition : ViewPosition
{
public:
   Layer tiledLayer;

   void jfields_TileLayerPositionIntoViewPosition()
   {
    this.tiledLayer = NullLayer_getInstance();
   }
   TileLayerPositionIntoViewPosition jinit_TileLayerPositionIntoViewPosition_0()
   {
      {
        jinit_ViewPosition_3(0, 0, 0);
        jfields_TileLayerPositionIntoViewPosition();
      }
      return this;
   }
   virtual int getX()
   {
        return ViewPosition::getX() - this.tiledLayer.getXP();
   }
   virtual int getY()
   {
        return ViewPosition::getY() - this.tiledLayer.getYP();
   }
   virtual int getZ()
   {
        return ViewPosition::getZ() - this.tiledLayer.getZP();
   }
   virtual void setTiledLayer(AllBinaryTiledLayer tiledLayer)
   {
        this.tiledLayer = tiledLayer;
   }
};


void TileLayerPositionIntoViewPosition_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


