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
// package org.allbinary.media.graphics.geography.map.racetrack.drop
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseDropCellPositionGenerator"
import "BasicArrayListD"
import "BasicArrayList"
import "TimeDelayHelper"
import "NullRaceTrackGeographicMap"
import "RaceTrackGeographicMapInterface"
import "GeographicMapCellTypeFactory"
import "RaceTrackGeographicMapCellType"
import "RaceTrackGeographicMapCellTypeFactory"
import "GeographicMapCellPosition"
import "BaseRaceTrackGeographicMap"
import "RaceTrackRoadsGeographicMapCellHistoryFactory"
import "GeographicMapCellHistory"
import "AllBinaryGameLayerManager"
import "BasicGeographicMap"
import "BasicArrayListUtil"
import "GameTickTimeDelayHelperFactory"
import "AllBinaryLayerManager"
import "CommonStrings"

public class RaceTrackDropCellPositionGenerator : BaseDropCellPositionGenerator
{
public:
   BasicArrayList list;
   TimeDelayHelper timeDelayHelper;
   int STRAIGHTAWAY;
   JObject raceTrackGeographicMap;
   GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
   BasicArrayListUtil basicArrayListUtil;

   void jfields_RaceTrackDropCellPositionGenerator()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.STRAIGHTAWAY = 4;
    this.raceTrackGeographicMap = (NullRaceTrackGeographicMap_jclinit(), NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAP);
    this.raceTrackGeographicMapCellTypeFactory = GeographicMapCellTypeFactory_getInstance();
    this.basicArrayListUtil = BasicArrayListUtil_getInstance();
   }
   RaceTrackDropCellPositionGenerator jinit_RaceTrackDropCellPositionGenerator_0()
   {
      jinit_BaseDropCellPositionGenerator_0();
      jfields_RaceTrackDropCellPositionGenerator();
      {
        this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(10000);
      }
      return this;
   }
   void init()
   {
        this.list.clear();
   }
   virtual bool isDropAllowedAt(GeographicMapCellPosition geographicMapCellPosition)
   {
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType;
        RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
        raceTrackGeographicMapCellType = ((RaceTrackGeographicMapCellType)(((GeographicMapCellType)((void * (*)(void *, void *))JR_method(this.raceTrackGeographicMap, "getCellTypeAt"))(this.raceTrackGeographicMap, geographicMapCellPosition))));
        raceTrackGeographicMapCellTypeFactory = ((RaceTrackGeographicMapCellTypeFactory)(this.raceTrackGeographicMapCellTypeFactory));
        if (raceTrackGeographicMapCellType == raceTrackGeographicMapCellTypeFactory.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE || raceTrackGeographicMapCellType == raceTrackGeographicMapCellTypeFactory.VERTICAL_STRAIGHT_ROAD_CELL_TYPE) {
            return true;
        }
        return false;
   }
   virtual void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
   {
        BaseRaceTrackGeographicMap baseRaceTrackGeographicMap;
        GeographicMapCellHistory roadGeographicMapCellHistory;
        BasicArrayList trackedList;
        GeographicMapCellPosition geographicMapCellPosition;
        int lastIndex;
        int total;
        int ahead;
        int size;
        this.init();
        baseRaceTrackGeographicMap = ((BaseRaceTrackGeographicMap)(geographicMapInterface));
        this.raceTrackGeographicMap = baseRaceTrackGeographicMap;
        this.raceTrackGeographicMapCellTypeFactory = ((RaceTrackGeographicMapCellTypeFactory)(baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory()));
        roadGeographicMapCellHistory = RaceTrackRoadsGeographicMapCellHistoryFactory_getInstance();
        trackedList = roadGeographicMapCellHistory.getTracked();
        geographicMapCellPosition = null;
        lastIndex = trackedList.size() - 1;
        total = 0;
        ahead = 0;
        { int index; for (index = lastIndex; index > 0; index--) {
            geographicMapCellPosition = ((GeographicMapCellPosition)(trackedList.get_(index)));
            total = 0;
            ahead = index;
            while (this.isDropAllowedAt(((GeographicMapCellPosition)(trackedList.get_(ahead))))) {
                total++;
                if (total > this.STRAIGHTAWAY) {
                    this.list.add(geographicMapCellPosition);
                    break;
                }
                ahead++;
                if (ahead > lastIndex) {
                    break;
                }
            }
        } }
        size = this.list.size();
        { int index; for (index = size - 1; index >= 0; index--) {
            this.drop(allBinaryGameLayerManager, index);
        } }
   }
   virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
   {
      GameTickTimeDelayHelper jtemp1;
        jtemp1 = GameTickTimeDelayHelperFactory_getInstance();
        if (this.timeDelayHelper.isTime(jtemp1.startTime)) {
            int index;
            index = this.basicArrayListUtil.getRandomIndex(this.list);
            this.drop(allBinaryLayerManager, index);
        }
   }
   virtual void drop(AllBinaryLayerManager allBinaryLayerManager, int index)
   {
      CommonStrings jtemp2;
        jtemp2 = CommonStrings_getInstance();
        JR_throw((Exception { }).jinit_Exception_1(jtemp2.NOT_IMPLEMENTED));
   }
};


void RaceTrackDropCellPositionGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


