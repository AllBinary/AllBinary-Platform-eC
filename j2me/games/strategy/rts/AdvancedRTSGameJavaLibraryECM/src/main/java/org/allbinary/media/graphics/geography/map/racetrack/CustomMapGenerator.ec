/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
import "CustomMapGeneratorBase"
import "RaceTrackGeographicMap"
import "GeographicMapCellTypeFactory"
import "DropCellPositionHistory"
import "BasicGeographicMapCellPositionFactory"
import "CellPosition"
import "AllBinaryLayer"
import "AdvancedRTSGameLayer"
import "WaypointLayer"

public class CustomMapGenerator : CustomMapGeneratorBase
{
public:
   int * * customMapArray;
   RaceTrackGeographicMap raceTrackGeographicMap;
   GeographicMapCellTypeFactory geographicMapCellTypeFactory;
   DropCellPositionHistory dropCellPositionHistory;

   void jfields_CustomMapGenerator()
   {
    this.dropCellPositionHistory = DropCellPositionHistory_getInstance();
   }
   CustomMapGenerator jinit_CustomMapGenerator_1(RaceTrackGeographicMap raceTrackGeographicMap)
   {
      RaceTrackData jtemp1;
      jinit_CustomMapGeneratorBase_0();
      jfields_CustomMapGenerator();
      {
        int * * mapArray;
        int size2;
        this.raceTrackGeographicMap = raceTrackGeographicMap;
        this.geographicMapCellTypeFactory = this.raceTrackGeographicMap.getGeographicMapCellTypeFactory();
        jtemp1 = raceTrackGeographicMap.getRaceTrackData();
        mapArray = (void *)(jtemp1.getMapArray());
        size2 = JR_len(mapArray[JR_index((void *)(mapArray), 0)]);
        this.customMapArray = ((int * *) JR_newArray2(sizeof(int), 2, JR_len(mapArray), size2));
        if (JR_len(mapArray) != JR_len(this.customMapArray) || JR_len(mapArray[JR_index((void *)(mapArray), 0)]) != JR_len(this.customMapArray[JR_index((void *)(this.customMapArray), 0)])) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Array Incorrect")));
        }
      }
      return this;
   }
   virtual void copyMapIntoCustomMap()
   {
      RaceTrackData jtemp2;
        int * * mapArray;
        int startIndex2;
        jtemp2 = this.raceTrackGeographicMap.getRaceTrackData();
        mapArray = (void *)(jtemp2.getMapArray());
        startIndex2 = JR_len(mapArray[JR_index((void *)(mapArray), 0)]) - 1;
        { int index; for (index = JR_len(mapArray) - 1; index >= 0; index--) {
            { int index2; for (index2 = startIndex2; index2 >= 0; index2--) {
                this.customMapArray[JR_index((void *)(this.customMapArray), index)][index2] = this.getCustomType(index2, index, mapArray[JR_index((void *)(mapArray), index)][index2]);
            } }
        } }
   }
   virtual int getCustomType(int column, int row, int currentType)
   {
        int emptyType;
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
        CellPosition cellPosition;
        emptyType = this.geographicMapCellTypeFactory.getEmptyType();
        geographicMapCellPositionFactory = this.raceTrackGeographicMap.getGeographicMapCellPositionFactory();
        cellPosition = geographicMapCellPositionFactory.getAt(column, row);
        if (this.dropCellPositionHistory.isCellPositionWithDrop(cellPosition)) {
            AllBinaryLayer layer;
            AdvancedRTSGameLayer rtsLayer;
            layer = this.dropCellPositionHistory.getLayerInterface(cellPosition);
            if (layer == (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER)) {
                return emptyType;
            }
            rtsLayer = ((AdvancedRTSGameLayer)(layer));
            if (!(rtsLayer.getType() == WaypointLayer_getStaticType())) {
                return emptyType;
            }
        }
        return currentType;
   }
   virtual int * * getCustomMapArray()
   {
        return this.customMapArray;
   }
};


void CustomMapGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


