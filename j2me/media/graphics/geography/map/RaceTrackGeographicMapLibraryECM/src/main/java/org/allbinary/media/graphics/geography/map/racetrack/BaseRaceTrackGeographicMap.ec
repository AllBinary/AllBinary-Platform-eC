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
import "RaceTrackGeographicMapInterface"
import "LogUtil"
import "RaceTrackInfo"
import "RaceTrackData"
import "AllBinaryTiledLayer"
import "StringMaker"
import "CommonStrings"
import "GeographicMapCellPositionFactoryInterface"
import "GeographicMapCellPositionBaseFactory"
import "GeographicMapCellTypeFactory"
import "GeographicMapCellType"
import "GeographicMapCellPosition"
import "BasicColor"

public class BaseRaceTrackGeographicMap : BasicGeographicMap
{
public:
   LogUtil logUtil;
   RaceTrackInfo raceTrackInfo;
   RaceTrackData raceTrackData;
   BasicGeographicMap miniGeographicMap;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "RaceTrackGeographicMapInterface") || !strcmp(jname, "GeographicMapInterface") || BasicGeographicMap::jimplements(jname);
   }

   void jfields_BaseRaceTrackGeographicMap()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BaseRaceTrackGeographicMap jinit_BaseRaceTrackGeographicMap_7(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData, AllBinaryTiledLayer tiledLayer, BasicGeographicMap miniGeographicMap, JObject geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory geographicMapCellTypeFactory)
   {
      BasicGeographicMapCellPositionFactory jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      BasicGeographicMapCellPositionFactory jtemp7;
      BasicGeographicMapCellPositionFactory jtemp8;
      {
        AllBinaryTiledLayer miniTiledLayer;
        jinit_BasicGeographicMap_9(raceTrackInfo.getId(), raceTrackInfo.getName(), (void *)(raceTrackData.getCellTypeIdToGeographicMapCellTypeArray()), tiledLayer, raceTrackInfo.getForegroundBasicColor(), raceTrackInfo.getBackgroundBasicColor(), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory);
        jfields_BaseRaceTrackGeographicMap();
        this.raceTrackInfo = raceTrackInfo;
        this.raceTrackData = raceTrackData;
        this.miniGeographicMap = miniGeographicMap;
        miniTiledLayer = this.miniGeographicMap.getAllBinaryTiledLayer();
        jtemp1 = this.getGeographicMapCellPositionFactory();
        if (miniTiledLayer.getColumns() != jtemp1.getColumns()) {
            JString error;
            CommonStrings commonStrings;
            jtemp6 = (StringMaker { }).jinit_StringMaker_0();
            jtemp5 = jtemp6.append(JR_lit("RaceTrackMap has incorrect Mini Map columns: "));
            jtemp7 = this.getGeographicMapCellPositionFactory();
            jtemp4 = jtemp5.appendint(miniTiledLayer.getColumns());
            jtemp3 = jtemp4.append(JR_lit(" != "));
            jtemp2 = jtemp3.appendint(jtemp7.getColumns());
            error = jtemp2.toString();
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            JR_throw((Exception { }).jinit_Exception_1(error));
        }
        jtemp8 = this.getGeographicMapCellPositionFactory();
        if (miniTiledLayer.getRows() != jtemp8.getRows()) {
            JString error;
            CommonStrings commonStrings;
            error = JR_lit("RaceTrackMap has incorrect Mini Map rows");
            commonStrings = CommonStrings_getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            JR_throw((Exception { }).jinit_Exception_1(error));
        }
      }
      return this;
   }
   virtual RaceTrackInfo getRaceTrackInfo()
   {
        return this.raceTrackInfo;
   }
   virtual void setRaceTrackInfo(RaceTrackInfo aRaceTrackInfo)
   {
        this.raceTrackInfo = aRaceTrackInfo;
   }
   virtual void setMiniBasicGeographicMap(BasicGeographicMap miniBasicGeographicMap)
   {
        this.miniGeographicMap = miniBasicGeographicMap;
   }
   virtual BasicGeographicMap getMiniBasicGeographicMap()
   {
        return this.miniGeographicMap;
   }
   virtual RaceTrackData getRaceTrackData()
   {
        return this.raceTrackData;
   }
   virtual void setRaceTrackData(RaceTrackData raceTrackData)
   {
        this.raceTrackData = raceTrackData;
   }
   virtual Integer getId()
   {
        return BasicGeographicMap::getId();
   }
   virtual JString getName()
   {
        return BasicGeographicMap::getName();
   }
   virtual void reset()
   {
        BasicGeographicMap::reset();
   }
   virtual AllBinaryTiledLayer getAllBinaryTiledLayer()
   {
        return BasicGeographicMap::getAllBinaryTiledLayer();
   }
   virtual int getCellTypeFromMapCellTypeInt(int cellTypeId)
   {
        return BasicGeographicMap::getCellTypeFromMapCellTypeInt(cellTypeId);
   }
   virtual GeographicMapCellType getCellTypeAt(GeographicMapCellPosition cellPosition)
   {
        return BasicGeographicMap::getCellTypeAt(cellPosition);
   }
   virtual BasicColor getForegroundBasicColor()
   {
        return BasicGeographicMap::getForegroundBasicColor();
   }
   virtual BasicColor getBackgroundBasicColor()
   {
        return BasicGeographicMap::getBackgroundBasicColor();
   }
};


void BaseRaceTrackGeographicMap_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


