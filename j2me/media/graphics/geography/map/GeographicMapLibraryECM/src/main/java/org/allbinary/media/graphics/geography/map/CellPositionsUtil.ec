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
// package org.allbinary.media.graphics.geography.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicGeographicMapCellPositionFactory"
import "GeographicMapCellPosition"
import "BasicArrayList"
import "BasicGeographicMap"
import "BasicArrayListS"
import "AllBinaryTiledLayer"

public class CellPositionsUtil : JObject
{
public:
   BasicArrayList reusableSingleThreadedSurroundingList;
   int * * surroundArray;

   void jfields_CellPositionsUtil()
   {
    this.reusableSingleThreadedSurroundingList = (BasicArrayListS { }).jinit_BasicArrayListS_1(8);
    this.surroundArray = ((int * *) JR_arrayOfRef(8, ((int *) JR_arrayOfInt(sizeof(int), 2, -1, -1)), ((int *) JR_arrayOfInt(sizeof(int), 2, 0, -1)), ((int *) JR_arrayOfInt(sizeof(int), 2, 1, -1)), ((int *) JR_arrayOfInt(sizeof(int), 2, -1, 1)), ((int *) JR_arrayOfInt(sizeof(int), 2, 0, 1)), ((int *) JR_arrayOfInt(sizeof(int), 2, 1, 1)), ((int *) JR_arrayOfInt(sizeof(int), 2, 1, 0)), ((int *) JR_arrayOfInt(sizeof(int), 2, -1, 0))));
   }

   CellPositionsUtil jinit_CellPositionsUtil_0()
   {
      jinit_JObject_0();
      jfields_CellPositionsUtil();
      return this;
   }
   virtual BasicArrayList getAll(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition topRightGeographicMapCellPosition, int columns, int rows, BasicArrayList reusableList)
   {
      AllBinaryTiledLayer jtemp1;
      AllBinaryTiledLayer jtemp2;
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
        int lastColumn;
        int lastRow;
        reusableList.clear();
        geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        lastColumn = topRightGeographicMapCellPosition.getColumn() + columns;
        lastRow = topRightGeographicMapCellPosition.getRow() + rows;
        jtemp1 = geographicMapInterface.getAllBinaryTiledLayer();
        jtemp2 = geographicMapInterface.getAllBinaryTiledLayer();
        if ((columns > 1 && lastColumn > jtemp1.getColumns()) || (rows > 1 && lastRow > jtemp2.getRows())) {
            return reusableList;
        }
        { int rowIndex; for (rowIndex = 0; rowIndex < rows; rowIndex++) {
            { int columnIndex; for (columnIndex = 0; columnIndex < columns; columnIndex++) {
                GeographicMapCellPosition geographicMapCellPosition;
                geographicMapCellPosition = geographicMapCellPositionFactory.getAt(topRightGeographicMapCellPosition.getColumn() + columnIndex, topRightGeographicMapCellPosition.getRow() + rowIndex);
                reusableList.add(geographicMapCellPosition);
            } }
        } }
        return reusableList;
   }
   virtual BasicArrayList getAllSurrounding(BasicGeographicMap geographicMapInterface, BasicArrayList occupyList, BasicArrayList reusableList)
   {
        reusableList.clear();
        { int index; for (index = occupyList.size() - 1; index >= 0; index--) {
            GeographicMapCellPosition layerGeographicMapCellPosition;
            BasicArrayList surroundingGeographicMapCellPositionList;
            layerGeographicMapCellPosition = ((GeographicMapCellPosition)(occupyList.get_(index)));
            surroundingGeographicMapCellPositionList = this.getAllSurroundingAt(geographicMapInterface, layerGeographicMapCellPosition, this.reusableSingleThreadedSurroundingList);
            { int index2; for (index2 = surroundingGeographicMapCellPositionList.size() - 1; index2 >= 0; index2--) {
                GeographicMapCellPosition geographicMapCellPosition;
                geographicMapCellPosition = ((GeographicMapCellPosition)(surroundingGeographicMapCellPositionList.get_(index2)));
                if (!reusableList.contains(geographicMapCellPosition) && !occupyList.contains(geographicMapCellPosition)) {
                    reusableList.add(geographicMapCellPosition);
                }
            } }
        } }
        return reusableList;
   }
   virtual BasicArrayList getAllSurroundingAt(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition layerGeographicMapCellPosition, BasicArrayList reusableSurroundingList)
   {
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
        AllBinaryTiledLayer tiledLayer;
        int row;
        int column;
        reusableSurroundingList.clear();
        geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        row = 0;
        column = 0;
        { int index; for (index = 0; index < 8; index++) {
            column = layerGeographicMapCellPosition.getColumn() + this.surroundArray[JR_index((void *)(this.surroundArray), index)][0];
            row = layerGeographicMapCellPosition.getRow() + this.surroundArray[JR_index((void *)(this.surroundArray), index)][1];
            if (tiledLayer.isOnTileLayer(column, row)) {
                GeographicMapCellPosition geographicMapCellPosition;
                geographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row);
                reusableSurroundingList.add(geographicMapCellPosition);
            }
        } }
        return reusableSurroundingList;
   }
};

CellPositionsUtil CellPositionsUtil_instance;

void CellPositionsUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CellPositionsUtil_instance = (CellPositionsUtil { }).jinit_CellPositionsUtil_0();
}

CellPositionsUtil CellPositionsUtil_getInstance()
{
        return (CellPositionsUtil_jclinit(), CellPositionsUtil_instance);
}


