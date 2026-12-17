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
import "MyRandomFactory"
import "AllBinaryTiledLayer"
import "AllBinaryGameLayerManager"
import "BasicGeographicMap"
import "GeographicMapCellPosition"
import "GPoint"
import "DropLayerFactory"
import "PickedUpLayerInterfaceFactoryInterface"
import "PickupLayerCircularStaticPool"
import "RaceTrackPickupLayer"
import "AllBinaryLayerManager"

public class RaceTrackRandomDropCellPositionGenerator : RaceTrackDropCellPositionGenerator
{
public:
   MyRandomFactory myRandomFactory;
   int cellsPerRowOrColumn;
   int totalCells;
   int * rowArray;
   int * columnArray;
   int cellWidth;
   int cellHeight;

   void jfields_RaceTrackRandomDropCellPositionGenerator()
   {
    this.myRandomFactory = MyRandomFactory_getInstance();
    this.cellsPerRowOrColumn = 3;
    this.totalCells = this.cellsPerRowOrColumn * this.cellsPerRowOrColumn;
    this.rowArray = ((int *) JR_arrayOfInt(sizeof(int), 9, 0, 1, 2, 0, 1, 2, 0, 1, 2));
    this.columnArray = ((int *) JR_arrayOfInt(sizeof(int), 9, 0, 0, 0, 1, 1, 1, 2, 2, 2));
   }
   RaceTrackRandomDropCellPositionGenerator jinit_RaceTrackRandomDropCellPositionGenerator_0()
   {
      jinit_RaceTrackDropCellPositionGenerator_0();
      jfields_RaceTrackRandomDropCellPositionGenerator();
      {
      }
      return this;
   }
   virtual void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
   {
        AllBinaryTiledLayer tiledLayer;
        RaceTrackDropCellPositionGenerator::update(allBinaryGameLayerManager, geographicMapInterface);
        tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.cellWidth = tiledLayer.getCellWidth() / this.cellsPerRowOrColumn;
        this.cellHeight = tiledLayer.getCellHeight() / this.cellsPerRowOrColumn;
   }
   virtual void drop(AllBinaryLayerManager allBinaryLayerManager, int index)
   {
      DropLayerFactory jtemp1;
      PickupLayerCircularStaticPool jtemp2;
        GeographicMapCellPosition geographicMapCellPosition;
        GPoint point;
        int randomCell;
        int row;
        int column;
        int x;
        int y;
        JObject pickedUpLayerInterfaceFactory;
        AllBinaryTiledLayer tiledLayer;
        RaceTrackPickupLayer pickupLayer;
        geographicMapCellPosition = ((GeographicMapCellPosition)(this.list.get_(index)));
        point = geographicMapCellPosition.getPoint();
        randomCell = this.myRandomFactory.getAbsoluteNextInt(this.totalCells);
        row = this.rowArray[JR_index((void *)(this.rowArray), randomCell)];
        column = this.columnArray[JR_index((void *)(this.columnArray), randomCell)];
        x = point.getX() + (row * this.cellWidth);
        y = point.getY() + (column * this.cellHeight);
        jtemp1 = DropLayerFactory_getInstance();
        pickedUpLayerInterfaceFactory = jtemp1.getRandomInstance();
        tiledLayer = ((AllBinaryTiledLayer)((void * (*)(void *))JR_method(this.raceTrackGeographicMap, "getAllBinaryTiledLayer"))(this.raceTrackGeographicMap));
        jtemp2 = PickupLayerCircularStaticPool_getInstance();
        pickupLayer = ((RaceTrackPickupLayer)(jtemp2.getInstanceXYZ(pickedUpLayerInterfaceFactory, x, y, tiledLayer.getZP() + 3)));
        pickupLayer.setTiledLayer(tiledLayer);
        allBinaryLayerManager.append(pickupLayer);
   }
};

RaceTrackRandomDropCellPositionGenerator RaceTrackRandomDropCellPositionGenerator_SINGLETON;

void RaceTrackRandomDropCellPositionGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RaceTrackRandomDropCellPositionGenerator_SINGLETON = (RaceTrackRandomDropCellPositionGenerator { }).jinit_RaceTrackRandomDropCellPositionGenerator_0();
}

RaceTrackRandomDropCellPositionGenerator RaceTrackRandomDropCellPositionGenerator_getInstance()
{
        return (RaceTrackRandomDropCellPositionGenerator_jclinit(), RaceTrackRandomDropCellPositionGenerator_SINGLETON);
}


