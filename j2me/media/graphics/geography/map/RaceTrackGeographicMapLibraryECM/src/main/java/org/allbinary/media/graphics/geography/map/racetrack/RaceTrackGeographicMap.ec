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
import "BaseRaceTrackGeographicMap"
import "CustomMapGeneratorBase"
import "BasicGeographicMapFactory"
import "RaceTrackInfo"
import "RaceTrackData"
import "AllBinaryTiledLayerFactoryInterface"
import "GeographicMapCellPositionFactoryInterface"
import "GeographicMapCellPositionBaseFactory"
import "GeographicMapCellTypeFactory"
import "CustomMapGeneratorBaseFactory"
import "StringMaker"
import "GeographicMapCellPosition"

public class RaceTrackGeographicMap : BaseRaceTrackGeographicMap
{
public:
   CustomMapGeneratorBase customMapGenerator;
   RaceTrackGeographicMap jinit_RaceTrackGeographicMap_7(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData, JObject tiledLayerFactoryInterface, JObject geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory geographicMapCellTypeFactory, CustomMapGeneratorBaseFactory customMapGeneratorBaseFactory)
   {
      BasicGeographicMapFactory jtemp1;
      {
        jtemp1 = (BasicGeographicMapFactory { }).jinit_BasicGeographicMapFactory_0();
        jinit_BaseRaceTrackGeographicMap_7(raceTrackInfo, raceTrackData, ((AllBinaryTiledLayer)((void * (*)(void *, void *, void *))JR_method(tiledLayerFactoryInterface, "getInstance2"))(tiledLayerFactoryInterface, raceTrackInfo, raceTrackData)), jtemp1.getInstance5(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory);
        this.customMapGenerator = customMapGeneratorBaseFactory.create(this);
      }
      return this;
   }
   virtual CustomMapGeneratorBase getCustomMapGenerator()
   {
        return this.customMapGenerator;
   }
   virtual bool isValid(GeographicMapCellPosition geographicMapCellPosition)
   {
        int * * customMapArray;
        customMapArray = (void *)(this.customMapGenerator.getCustomMapArray());
        if (geographicMapCellPosition.getColumn() >= JR_len(customMapArray[JR_index((void *)(customMapArray), 0)])) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Column: "));
            stringBuffer.appendint(geographicMapCellPosition.getColumn());
            stringBuffer.append(JR_lit(" not in: "));
            stringBuffer.appendint(JR_len(customMapArray[JR_index((void *)(customMapArray), 0)]));
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
            if (geographicMapCellPosition.getColumn() == JR_len(customMapArray[JR_index((void *)(customMapArray), 0)])) {
                return true;
            } else {
                return false;
            }
        } else if (geographicMapCellPosition.getRow() > JR_len(customMapArray)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Row: "));
            stringBuffer.appendint(geographicMapCellPosition.getRow());
            stringBuffer.append(JR_lit(" not in: "));
            stringBuffer.appendint(JR_len(customMapArray));
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
            if (geographicMapCellPosition.getRow() == JR_len(customMapArray)) {
                return true;
            } else {
                return false;
            }
        }
        return true;
   }
};


void RaceTrackGeographicMap_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


