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
// package org.allbinary.game.view
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "AllBinaryTiledLayer"
import "AllBinaryGameCanvas"
import "TileLayerPositionIntoViewPosition"

public class TileLayerPositionIntoViewPositionUtil : JObject
{
public:

   TileLayerPositionIntoViewPositionUtil jinit_TileLayerPositionIntoViewPositionUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void TileLayerPositionIntoViewPositionUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void TileLayerPositionIntoViewPositionUtil_init(AllBinaryGameCanvas gameCanvasInterface, TileLayerPositionIntoViewPosition viewPosition)
{
        JObject geographicMapCompositeInterface;
        BasicGeographicMap geographicMapInterface;
        AllBinaryTiledLayer tiledLayer;
        geographicMapCompositeInterface = ((JObject)(gameCanvasInterface.getLayerManager()));
        geographicMapInterface = ((BasicGeographicMap *)((void * (*)(void *))JR_method(geographicMapCompositeInterface, "getGeographicMapInterface"))(geographicMapCompositeInterface))[0];
        tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        viewPosition.setTiledLayer(tiledLayer);
}


