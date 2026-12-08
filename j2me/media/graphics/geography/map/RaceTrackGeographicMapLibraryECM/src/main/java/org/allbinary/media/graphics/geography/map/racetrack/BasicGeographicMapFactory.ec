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
import "BasicGeographicMap"
import "SmallIntegerSingletonFactory"
import "BasicColorFactory"
import "GeographicMapCellPositionBaseFactory"
import "RaceTrackInfo"
import "RaceTrackData"
import "AllBinaryTiledLayerFactoryInterface"
import "GeographicMapCellPositionFactoryInterface"
import "GeographicMapCellTypeFactory"

public class BasicGeographicMapFactory : JObject
{
public:

   BasicGeographicMapFactory jinit_BasicGeographicMapFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual BasicGeographicMap getInstance5(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData, JObject tiledLayerFactoryInterface, JObject geographicMapCellPositionFactoryInterface, GeographicMapCellTypeFactory geographicMapCellTypeFactory)
   {
      SmallIntegerSingletonFactory jtemp1;
      Integer jtemp2;
      BasicColorFactory jtemp3;
      BasicColorFactory jtemp4;
        jtemp2 = raceTrackInfo.getId();
        jtemp1 = SmallIntegerSingletonFactory_getInstance();
        jtemp3 = BasicColorFactory_getInstance();
        jtemp4 = BasicColorFactory_getInstance();
        return (BasicGeographicMap { }).jinit_BasicGeographicMap_9(jtemp1.getAt(jtemp2.intValue() + 100 + 1), raceTrackInfo.getName(), (void *)(raceTrackData.getCellTypeIdToGeographicMapCellTypeArray()), ((AllBinaryTiledLayer)((void * (*)(void *, void *))JR_method(tiledLayerFactoryInterface, "getMiniInstance"))(tiledLayerFactoryInterface, raceTrackData)), jtemp3.CLEAR_COLOR, jtemp4.CLEAR_COLOR, geographicMapCellPositionFactoryInterface, (GeographicMapCellPositionBaseFactory { }).jinit_GeographicMapCellPositionBaseFactory_0(), geographicMapCellTypeFactory);
   }
};


void BasicGeographicMapFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


