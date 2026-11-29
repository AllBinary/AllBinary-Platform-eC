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
// package org.allbinary.media.graphics.geography.map.racetrack.threed
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryTiledLayer"
import "RaceTrackInfo"
import "RaceTrackData"

public class AllBinaryThreedTiledLayerFactory : JObject
{
public:

   AllBinaryThreedTiledLayerFactory jinit_AllBinaryThreedTiledLayerFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual AllBinaryTiledLayer getInstance2(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData)
   {
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Threed")));
   }
};

AllBinaryThreedTiledLayerFactory AllBinaryThreedTiledLayerFactory_instance;

void AllBinaryThreedTiledLayerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AllBinaryThreedTiledLayerFactory_instance = (AllBinaryThreedTiledLayerFactory { }).jinit_AllBinaryThreedTiledLayerFactory_0();
}

AllBinaryThreedTiledLayerFactory AllBinaryThreedTiledLayerFactory_getInstance()
{
        return (AllBinaryThreedTiledLayerFactory_jclinit(), AllBinaryThreedTiledLayerFactory_instance);
}


