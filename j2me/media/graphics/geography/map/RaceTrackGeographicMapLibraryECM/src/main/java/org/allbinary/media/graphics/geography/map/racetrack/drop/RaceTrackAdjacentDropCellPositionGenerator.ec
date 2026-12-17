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
import "RaceTrackDropCellPositionGenerator"
import "DropCellPositionGeneratorInterface"
import "LayerCoveringCellPositionsUtil"
import "GroupCommonFactory"
import "GeographicMapCellPosition"
import "SimpleGeographicMapCellPositionFactory"
import "BasicGeographicMapCellPositionFactory"
import "BaseRaceTrackGeographicMap"
import "RaceTrackGeographicMapCellTypeFactory"
import "RaceTrackGeographicMapCellType"
import "StdUtil"
import "ABHashtable"
import "AllBinaryGameLayerManager"
import "BasicGeographicMap"
import "GeographicMapDirectionUtil"
import "DropCellPositionHistory"
import "Direction"
import "BasicGroupFactory"
import "DirectionFactory"
import "GPoint"
import "RaceTrackAdjacentDropLayerFactory"
import "AllBinaryLayer"
import "BasicArrayListD"
import "BasicArrayList"
import "GeographicMapCellType"
import "AllBinaryLayerManager"

public class RaceTrackAdjacentDropCellPositionGenerator : RaceTrackDropCellPositionGenerator
{
public:
   LayerCoveringCellPositionsUtil layerCoveringCellPositionsUtil;
   GroupCommonFactory groupCommonFactory;
   GeographicMapCellPosition * surroundingCellPositions;
   ABHashtable hashtable;
   GeographicMapDirectionUtil geographicMapDirectionUtil;

   void jfields_RaceTrackAdjacentDropCellPositionGenerator()
   {
      StdUtil jtemp2;
    this.layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil_getInstance();
    this.groupCommonFactory = GroupCommonFactory_getInstance();
    this.surroundingCellPositions = ((GeographicMapCellPosition *) JR_newArray(sizeof(GeographicMapCellPosition), 4));
    jtemp2 = StdUtil_getInstance();
    this.hashtable = jtemp2.createHashtable();
    this.geographicMapDirectionUtil = GeographicMapDirectionUtil_getInstance();
   }
   RaceTrackAdjacentDropCellPositionGenerator jinit_RaceTrackAdjacentDropCellPositionGenerator_0()
   {
      jinit_RaceTrackDropCellPositionGenerator_0();
      jfields_RaceTrackAdjacentDropCellPositionGenerator();
      {
      }
      return this;
   }
   GeographicMapCellPosition getFirstNonRoadAdjacentCellPosition(int column, int row)
   {
        GeographicMapCellPosition nonRoadGeographicMapCellPosition;
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
        BaseRaceTrackGeographicMap baseRaceTrackGeographicMap;
        RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
        GeographicMapCellPosition geographicMapCellPosition;
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType;
        nonRoadGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        geographicMapCellPositionFactory = ((BasicGeographicMapCellPositionFactory)((void * (*)(void *))JR_method(this.raceTrackGeographicMap, "getGeographicMapCellPositionFactory"))(this.raceTrackGeographicMap));
        this.surroundingCellPositions[JR_index((void *)(this.surroundingCellPositions), 0)] = geographicMapCellPositionFactory.getAt(column, row - 1);
        this.surroundingCellPositions[JR_index((void *)(this.surroundingCellPositions), 1)] = geographicMapCellPositionFactory.getAt(column, row + 1);
        this.surroundingCellPositions[JR_index((void *)(this.surroundingCellPositions), 2)] = geographicMapCellPositionFactory.getAt(column - 1, row);
        this.surroundingCellPositions[JR_index((void *)(this.surroundingCellPositions), 3)] = geographicMapCellPositionFactory.getAt(column + 1, row);
        baseRaceTrackGeographicMap = ((BaseRaceTrackGeographicMap)(this.raceTrackGeographicMap));
        raceTrackGeographicMapCellTypeFactory = ((RaceTrackGeographicMapCellTypeFactory)(baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory()));
        geographicMapCellPosition = null;
        raceTrackGeographicMapCellType = null;
        
        { int index; for (index = JR_len(this.surroundingCellPositions); --index >= 0; ) {
            geographicMapCellPosition = this.surroundingCellPositions[JR_index((void *)(this.surroundingCellPositions), index)];
            raceTrackGeographicMapCellType = ((RaceTrackGeographicMapCellType)(((GeographicMapCellType)((void * (*)(void *, void *))JR_method(this.raceTrackGeographicMap, "getCellTypeAt"))(this.raceTrackGeographicMap, geographicMapCellPosition))));
            if (!raceTrackGeographicMapCellTypeFactory.isPath(raceTrackGeographicMapCellType)) {
                nonRoadGeographicMapCellPosition = geographicMapCellPosition;
                break;
            }
        } }
        return nonRoadGeographicMapCellPosition;
   }
   virtual void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
   {
        this.hashtable.put((AllBinaryGameLayerManager_jclinit(), AllBinaryGameLayerManager_ID), allBinaryGameLayerManager);
        RaceTrackDropCellPositionGenerator::update(allBinaryGameLayerManager, geographicMapInterface);
   }
   virtual void drop(AllBinaryLayerManager allBinaryLayerManager, int index)
   {
      BasicGroupFactory jtemp3;
      DirectionFactory jtemp4;
      JObject jtemp5;
      RaceTrackAdjacentDropLayerFactory jtemp6;
        GeographicMapCellPosition geographicMapCellPosition;
        GeographicMapCellPosition randomGeographicMapCellPosition;
        DropCellPositionHistory dropCellPositionHistory;
        geographicMapCellPosition = ((GeographicMapCellPosition)(this.list.get_(index)));
        randomGeographicMapCellPosition = this.getFirstNonRoadAdjacentCellPosition(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow());
        if (randomGeographicMapCellPosition == null) {
            return;
        }
        dropCellPositionHistory = DropCellPositionHistory_getInstance();
        if (!dropCellPositionHistory.isCellPositionWithDrop(geographicMapCellPosition)) {
            Direction direction;
            JObject objectCanBeNull;
            GPoint point;
            int x;
            int y;
            int z;
            AllBinaryLayer layerInterface;
            BaseRaceTrackGeographicMap baseRaceTrackGeographicMap;
            BasicArrayList list;
            GeographicMapCellType geographicMapCellType;
            direction = this.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition(randomGeographicMapCellPosition, geographicMapCellPosition);
            objectCanBeNull = this.hashtable.get_(this.groupCommonFactory.ID);
            if (objectCanBeNull != null) {
            } else {
                jtemp3 = BasicGroupFactory_getInstance();
                this.hashtable.put(this.groupCommonFactory.ID, (void *)(jtemp3.NONE_ARRAY));
            }
            jtemp4 = DirectionFactory_getInstance();
            this.hashtable.put(jtemp4.NAME, direction);
            point = randomGeographicMapCellPosition.getPoint();
            x = point.getX();
            y = point.getY();
            z = point.getZ();
            jtemp6 = RaceTrackAdjacentDropLayerFactory_getInstance();
            jtemp5 = jtemp6.getRandomInstance();
            layerInterface = ((AllBinaryLayer)((void * (*)(void *, void *, int, int, int))JR_method(jtemp5, "getNextInstance"))(jtemp5, this.hashtable, x, y, z));
            baseRaceTrackGeographicMap = ((BaseRaceTrackGeographicMap)(this.raceTrackGeographicMap));
            list = this.layerCoveringCellPositionsUtil.getAll(baseRaceTrackGeographicMap, randomGeographicMapCellPosition, layerInterface, (BasicArrayListD { }).jinit_BasicArrayListD_0());
            if (dropCellPositionHistory.anyCellPositionWithDrop(list)) {
                return;
            }
            geographicMapCellType = null;
            
            { int index2; for (index2 = list.size(); --index2 >= 0; ) {
                geographicMapCellType = ((GeographicMapCellType)((void * (*)(void *, void *))JR_method(this.raceTrackGeographicMap, "getCellTypeAt"))(this.raceTrackGeographicMap, ((GeographicMapCellPosition)(list.get_(index2)))));
                if (this.raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)) {
                    return;
                }
            } }
            dropCellPositionHistory.addAll(list, layerInterface);
            allBinaryLayerManager.append(layerInterface);
        }
   }
};

RaceTrackAdjacentDropCellPositionGenerator RaceTrackAdjacentDropCellPositionGenerator_SINGLETON;

void RaceTrackAdjacentDropCellPositionGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RaceTrackAdjacentDropCellPositionGenerator_SINGLETON = (RaceTrackAdjacentDropCellPositionGenerator { }).jinit_RaceTrackAdjacentDropCellPositionGenerator_0();
}

JObject RaceTrackAdjacentDropCellPositionGenerator_getInstance()
{
        return (RaceTrackAdjacentDropCellPositionGenerator_jclinit(), RaceTrackAdjacentDropCellPositionGenerator_SINGLETON);
}


