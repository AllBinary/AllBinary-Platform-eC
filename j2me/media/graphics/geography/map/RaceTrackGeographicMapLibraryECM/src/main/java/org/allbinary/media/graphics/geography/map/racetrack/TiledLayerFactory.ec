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
// package org.allbinary.media.graphics.geography.map.racetrack
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TiledLayer"
import "RaceTrackData"

public class TiledLayerFactory : JObject
{
public:

   TiledLayerFactory jinit_TiledLayerFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual TiledLayer getInstance1(RaceTrackData raceTrackData)
   {
        int * * mapArray;
        mapArray = (void *)(raceTrackData.getMapArray());
        return (TiledLayer { }).jinit_TiledLayer_5(JR_len(mapArray[JR_index((void *)(mapArray), 0)]), JR_len(mapArray), raceTrackData.getTileSetImage(), raceTrackData.getCellWidth(), raceTrackData.getCellHeight());
   }
   virtual TiledLayer getMiniInstance(RaceTrackData raceTrackData)
   {
        int * * mapArray;
        mapArray = (void *)(raceTrackData.getMapArray());
        return (TiledLayer { }).jinit_TiledLayer_5(JR_len(mapArray[JR_index((void *)(mapArray), 0)]), JR_len(mapArray), raceTrackData.getMiniTileSetImage(), raceTrackData.getMiniCellWidth(), raceTrackData.getMiniCellHeight());
   }
};


void TiledLayerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


