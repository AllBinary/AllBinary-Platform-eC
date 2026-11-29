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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryTiledLayer"

public class TiledLayerUtil : JObject
{
public:

   TiledLayerUtil jinit_TiledLayerUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual int keepOnBorderdMapX(AllBinaryTiledLayer terrainTiledLayer, int x, int width, int mapBorderBufferWidth)
   {
        int newX;
        int maxRight;
        newX = x;
        maxRight = terrainTiledLayer.getWidth() - width - mapBorderBufferWidth;
        if (x + width > maxRight) {
            newX = maxRight;
        }
        if (x < mapBorderBufferWidth) {
            newX = mapBorderBufferWidth;
        }
        return newX;
   }
   virtual int keepOnBorderdMapY(AllBinaryTiledLayer terrainTiledLayer, int y, int height, int mapBorderBufferHeight)
   {
        int newY;
        int maxBottom;
        newY = y;
        maxBottom = terrainTiledLayer.getHeight() - height - mapBorderBufferHeight;
        if (y + height > maxBottom) {
            newY = maxBottom;
        }
        if (y < mapBorderBufferHeight) {
            newY = mapBorderBufferHeight;
        }
        return newY;
   }
   virtual int keepOnMapX(AllBinaryTiledLayer terrainTiledLayer, int x, int width)
   {
        int newX;
        int maxRight;
        newX = x;
        maxRight = terrainTiledLayer.getWidth() - width;
        if (x >= maxRight) {
            newX = maxRight;
        }
        if (x < 0) {
            newX = 0;
        }
        return newX;
   }
   virtual int keepOnMapY(AllBinaryTiledLayer terrainTiledLayer, int y, int height)
   {
        int newY;
        int maxBottom;
        newY = y;
        maxBottom = terrainTiledLayer.getHeight() - height;
        if (y >= maxBottom) {
            newY = maxBottom;
        }
        if (y < 0) {
            newY = 0;
        }
        return newY;
   }
};

TiledLayerUtil TiledLayerUtil_instance;

void TiledLayerUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TiledLayerUtil_instance = (TiledLayerUtil { }).jinit_TiledLayerUtil_0();
}

TiledLayerUtil TiledLayerUtil_getInstance()
{
        return (TiledLayerUtil_jclinit(), TiledLayerUtil_instance);
}


