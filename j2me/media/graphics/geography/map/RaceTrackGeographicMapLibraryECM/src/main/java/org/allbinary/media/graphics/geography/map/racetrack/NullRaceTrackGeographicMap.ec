/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "RaceTrackGeographicMapInterface"
import "AllBinaryTiledLayer"
import "Layer"
import "GeographicMapCellPosition"
import "GeographicMapCellType"
import "BasicGeographicMapCellPositionFactory"
import "GeographicMapCellPositionFactoryInterface"
import "BasicColor"
import "RaceTrackInfo"
import "RaceTrackData"

public class NullRaceTrackGeographicMap : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RaceTrackGeographicMapInterface") || !strcmp(jname, "GeographicMapInterface") || JObject::jimplements(jname);
   }

   NullRaceTrackGeographicMap jinit_NullRaceTrackGeographicMap_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual Integer getId()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString getName()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void reset()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual AllBinaryTiledLayer getAllBinaryTiledLayer()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual bool getCellPositionsAt(Layer layer, GeographicMapCellPosition * * currentCellPositionArray, GeographicMapCellPosition * * cellPositionArray)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual GeographicMapCellPosition getCellPositionAtXY(int x, int y)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual GeographicMapCellPosition getCellPositionAtXYNoThrow(int x, int y)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int getCellTypeFromMapCellTypeInt(int cellTypeId)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual GeographicMapCellType getCellTypeAtXY(int x, int y)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual GeographicMapCellType getCellTypeAt(GeographicMapCellPosition geographicMapCellPosition)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicGeographicMapCellPositionFactory getGeographicMapCellPositionFactory()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JObject getGeographicMapCellPositionFactoryInterface()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicColor getForegroundBasicColor()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual BasicColor getBackgroundBasicColor()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual RaceTrackInfo getRaceTrackInfo()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setRaceTrackInfo(RaceTrackInfo aRaceTrackInfo)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual RaceTrackData getRaceTrackData()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setRaceTrackData(RaceTrackData raceTrackData)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

NullRaceTrackGeographicMap NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAP;

void NullRaceTrackGeographicMap_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAP = (NullRaceTrackGeographicMap { }).jinit_NullRaceTrackGeographicMap_0();
}


