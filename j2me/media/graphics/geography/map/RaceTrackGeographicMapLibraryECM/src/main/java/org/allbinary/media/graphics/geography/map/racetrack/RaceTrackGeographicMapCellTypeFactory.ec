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
import "GeographicMapCellTypeFactory"
import "GeographicMapCellType"
import "RaceTrackGeographicMapCellType"
import "RaceTrackGeographicMapCellTypes"

public class RaceTrackGeographicMapCellTypeFactory : GeographicMapCellTypeFactory
{
public:
   GeographicMapCellType EMPTY_CELL_TYPE;
   GeographicMapCellType EASY_CELL_TYPE;
   RaceTrackGeographicMapCellType BOTTOM_LEFT_TURN_ROAD_CELL_TYPE;
   RaceTrackGeographicMapCellType BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE;
   RaceTrackGeographicMapCellType TOP_LEFT_TURN_ROAD_CELL_TYPE;
   RaceTrackGeographicMapCellType TOP_RIGHT_TURN_ROAD_CELL_TYPE;
   RaceTrackGeographicMapCellType HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE;
   RaceTrackGeographicMapCellType VERTICAL_STRAIGHT_ROAD_CELL_TYPE;
   RaceTrackGeographicMapCellType START_LINE_ROAD_CELL_TYPE;
   RaceTrackGeographicMapCellType DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
   GeographicMapCellType FINISH_LINE_ROAD_CELL_TYPE;

   void jfields_RaceTrackGeographicMapCellTypeFactory()
   {
    this.EMPTY_CELL_TYPE = (GeographicMapCellType { }).jinit_GeographicMapCellType_2(0, -1);
    this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE;
    this.FINISH_LINE_ROAD_CELL_TYPE = (GeographicMapCellType_jclinit(), GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE);
   }
   RaceTrackGeographicMapCellTypeFactory jinit_RaceTrackGeographicMapCellTypeFactory_0()
   {
      jinit_GeographicMapCellTypeFactory_0();
      jfields_RaceTrackGeographicMapCellTypeFactory();
      {
        RaceTrackGeographicMapCellTypes raceTrackGeographicMapCellTypes;
        raceTrackGeographicMapCellTypes = RaceTrackGeographicMapCellTypes_getInstance();
        this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE;
        this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE;
        this.TOP_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_LEFT_TURN_ROAD_CELL_TYPE;
        this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_RIGHT_TURN_ROAD_CELL_TYPE;
        this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE;
        this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.VERTICAL_STRAIGHT_ROAD_CELL_TYPE;
        this.START_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.START_LINE_ROAD_CELL_TYPE;
        this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE;
      }
      return this;
   }
   virtual int getStartType()
   {
        return this.START_LINE_ROAD_CELL_TYPE.getType();
   }
   virtual int getEndType()
   {
        return this.FINISH_LINE_ROAD_CELL_TYPE.getType();
   }
   virtual int getEmptyType()
   {
        return this.EMPTY_CELL_TYPE.getType();
   }
   virtual bool isPath(GeographicMapCellType cellType)
   {
        if (cellType != this.EMPTY_CELL_TYPE && cellType != this.EASY_CELL_TYPE) {
            return true;
        }
        return false;
   }
};

RaceTrackGeographicMapCellTypeFactory RaceTrackGeographicMapCellTypeFactory_instanceC;

void RaceTrackGeographicMapCellTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RaceTrackGeographicMapCellTypeFactory_instanceC = (RaceTrackGeographicMapCellTypeFactory { }).jinit_RaceTrackGeographicMapCellTypeFactory_0();
}

RaceTrackGeographicMapCellTypeFactory RaceTrackGeographicMapCellTypeFactory_getInstance()
{
        return (RaceTrackGeographicMapCellTypeFactory_jclinit(), RaceTrackGeographicMapCellTypeFactory_instanceC);
}


