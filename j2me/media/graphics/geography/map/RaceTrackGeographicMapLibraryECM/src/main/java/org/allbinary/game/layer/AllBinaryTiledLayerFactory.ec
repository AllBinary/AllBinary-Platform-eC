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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryTiledLayerFactoryInterface"
import "AllBinaryTiledLayer"
import "TiledLayerFactory"
import "TiledLayer"
import "AllBinaryJ2METiledLayer"
import "BasicColorFactory"
import "RaceTrackInfo"
import "RaceTrackData"
import "SmallIntegerSingletonFactory"

public class AllBinaryTiledLayerFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AllBinaryTiledLayerFactoryInterface") || JObject::jimplements(jname);
   }

   AllBinaryTiledLayerFactory jinit_AllBinaryTiledLayerFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual AllBinaryTiledLayer getInstance2(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData)
   {
      TiledLayerFactory jtemp1;
      BasicColorFactory jtemp2;
        AllBinaryTiledLayer allbinaryTiledLayer;
        TiledLayer tiledLayer;
        allbinaryTiledLayer = null;
        jtemp1 = (TiledLayerFactory { }).jinit_TiledLayerFactory_0();
        tiledLayer = jtemp1.getInstance1(raceTrackData);
        jtemp2 = BasicColorFactory_getInstance();
        allbinaryTiledLayer = (AllBinaryJ2METiledLayer { }).jinit_AllBinaryJ2METiledLayer_4(raceTrackData.getId(), tiledLayer, (void *)(raceTrackData.getMapArray()), jtemp2.RED.intValue());
        allbinaryTiledLayer.setCells((void *)(raceTrackData.getMapArray()));
        return allbinaryTiledLayer;
   }
   virtual AllBinaryTiledLayer getMiniInstance(RaceTrackData raceTrackData)
   {
      TiledLayerFactory jtemp3;
      Integer jtemp4;
      BasicColorFactory jtemp5;
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        TiledLayer tiledLayer;
        AllBinaryTiledLayer allbinaryTiledLayer;
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        jtemp3 = (TiledLayerFactory { }).jinit_TiledLayerFactory_0();
        tiledLayer = jtemp3.getMiniInstance(raceTrackData);
        jtemp4 = raceTrackData.getId();
        jtemp5 = BasicColorFactory_getInstance();
        allbinaryTiledLayer = (AllBinaryJ2METiledLayer { }).jinit_AllBinaryJ2METiledLayer_4(smallIntegerSingletonFactory.getAt(jtemp4.intValue() + 100 + 1), tiledLayer, (void *)(raceTrackData.getMapArray()), jtemp5.RED.intValue());
        allbinaryTiledLayer.setCells((void *)(raceTrackData.getMapArray()));
        return allbinaryTiledLayer;
   }
};


void AllBinaryTiledLayerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


