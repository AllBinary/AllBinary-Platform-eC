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
import "SimpleGeographicMap"
import "GeographicMapInterface"
import "MathUtil"
import "BasicGeographicMapCellPositionFactory"
import "GeographicMapCellPositionFactoryInterface"
import "GeographicMapCellTypeFactory"
import "AllBinaryTiledLayer"
import "BasicColor"
import "GeographicMapCellPositionBaseFactory"
import "GeographicMapCellPosition"
import "SimpleGeographicMapCellPositionFactory"
import "BasicArrayList"
import "Layer"
import "GeographicMapCellType"

public class BasicGeographicMap : SimpleGeographicMap
{
public:
   MathUtil mathUtil;
   BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
   JObject geographicMapCellPositionFactoryInterface;
   GeographicMapCellTypeFactory geographicMapCellTypeFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GeographicMapInterface") || SimpleGeographicMap::jimplements(jname);
   }

   void jfields_BasicGeographicMap()
   {
    this.mathUtil = MathUtil_getInstance();
   }
   BasicGeographicMap jinit_BasicGeographicMap_9(Integer id, JString name, int * cellTypeIdToGeographicMapCellType, AllBinaryTiledLayer tiledLayer, BasicColor foregroundBasicColor, BasicColor backgroundBasicColor, JObject geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory geographicMapCellTypeFactory)
   {
      {
        jinit_SimpleGeographicMap_6(id, name, (void *)(cellTypeIdToGeographicMapCellType), tiledLayer, foregroundBasicColor, backgroundBasicColor);
        jfields_BasicGeographicMap();
        this.geographicMapCellPositionFactoryInterface = geographicMapCellPositionFactoryInterface;
        this.geographicMapCellPositionFactory = geographicMapCellPositionBaseFactory.getInstance1(this);
        this.geographicMapCellTypeFactory = geographicMapCellTypeFactory;
      }
      return this;
   }
   virtual GeographicMapCellPosition getCellPosition(int direction, GeographicMapCellPosition oldGeographicMapCellPosition)
   {
        switch (direction) {
            case 0: {
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() - 1, oldGeographicMapCellPosition.getRow());
            }
            case 1: {
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() + 1, oldGeographicMapCellPosition.getRow());
            }
            case 2: {
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() - 1);
            }
            case 3: {
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() + 1);
            }
            default: {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Only Four Directions")));
            }
        }
   }
   virtual GeographicMapCellPosition getCellPositionNoThrow(int direction, GeographicMapCellPosition oldGeographicMapCellPosition)
   {
      AllBinaryTiledLayer jtemp1;
      AllBinaryTiledLayer jtemp2;
        switch (direction) {
            case 0: {
                if (oldGeographicMapCellPosition.getColumn() - 1 >= 0) {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() - 1, oldGeographicMapCellPosition.getRow());
                } else {
                    return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
                }
            }
            case 1: {
                jtemp1 = this.getAllBinaryTiledLayer();
                if (oldGeographicMapCellPosition.getColumn() + 1 < jtemp1.getColumns()) {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() + 1, oldGeographicMapCellPosition.getRow());
                } else {
                    return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
                }
            }
            case 2: {
                if (oldGeographicMapCellPosition.getRow() - 1 >= 0) {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() - 1);
                } else {
                    return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
                }
            }
            case 3: {
                jtemp2 = this.getAllBinaryTiledLayer();
                if (oldGeographicMapCellPosition.getRow() + 1 < jtemp2.getRows()) {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() + 1);
                } else {
                    return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
                }
            }
            default: {
                return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
            }
        }
   }
   virtual bool isOfFourDirections(GeographicMapCellPosition oldGeographicMapCellPosition, GeographicMapCellPosition newGeographicMapCellPosition)
   {
        { int index; for (index = 0; index < 4; index++) {
            if (newGeographicMapCellPosition == this.getCellPositionNoThrow(index, oldGeographicMapCellPosition)) {
                return true;
            }
        } }
        return false;
   }
   virtual GeographicMapCellPosition getCellPositionAtXY(int x, int y)
   {
        AllBinaryTiledLayer allBinaryTiledLayer;
        int i_column;
        int i_row;
        allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        i_column = this.mathUtil.abs(x / allBinaryTiledLayer.getCellHeight());
        i_row = this.mathUtil.abs(y / allBinaryTiledLayer.getCellWidth());
        return this.geographicMapCellPositionFactory.getAt(i_column, i_row);
   }
   virtual GeographicMapCellPosition getCellPositionAtXYNoThrow(int x, int y)
   {
        AllBinaryTiledLayer allBinaryTiledLayer;
        int i_column;
        int i_row;
        allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        i_column = this.mathUtil.abs(x / allBinaryTiledLayer.getCellHeight());
        i_row = this.mathUtil.abs(y / allBinaryTiledLayer.getCellWidth());
        if (allBinaryTiledLayer.getColumns() > i_column && allBinaryTiledLayer.getRows() > i_row) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                { GeographicMapCellPosition jreturnValue = this.geographicMapCellPositionFactory.getAt(i_column, i_row); JR_pop(&jtry1); return jreturnValue; }
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
        } else {
            return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        }
   }
   virtual bool isOnMap(GeographicMapCellPosition geographicMapCellPosition)
   {
        AllBinaryTiledLayer allBinaryTiledLayer;
        int i_column;
        int i_row;
        allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        i_column = geographicMapCellPosition.getColumn();
        i_row = geographicMapCellPosition.getRow();
        if (allBinaryTiledLayer.getColumns() > i_column && allBinaryTiledLayer.getRows() > i_row) {
            return true;
        } else {
            return false;
        }
   }
   virtual BasicArrayList getCellPositionAtNoThrow(int x, int y, int x2, int y2, BasicArrayList geographicMapCellPositionList)
   {
        AllBinaryTiledLayer allBinaryTiledLayer;
        int i_columnMin;
        int i_rowMin;
        int i_columnMax;
        int i_rowMax;
        geographicMapCellPositionList.clear();
        allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        i_columnMin = this.mathUtil.abs(x / allBinaryTiledLayer.getCellHeight());
        i_rowMin = this.mathUtil.abs(y / allBinaryTiledLayer.getCellWidth());
        i_columnMax = this.mathUtil.abs(x2 / allBinaryTiledLayer.getCellHeight()) + 1;
        i_rowMax = this.mathUtil.abs(y2 / allBinaryTiledLayer.getCellWidth()) + 1;
        { int columnIndex; for (columnIndex = i_columnMin; columnIndex < i_columnMax; columnIndex++) {
            { int rowIndex; for (rowIndex = i_rowMin; rowIndex < i_rowMax; rowIndex++) {
                if (allBinaryTiledLayer.getColumns() > columnIndex && allBinaryTiledLayer.getRows() > rowIndex) {
                    geographicMapCellPositionList.add(this.geographicMapCellPositionFactory.getAt(columnIndex, rowIndex));
                }
            } }
        } }
        return geographicMapCellPositionList;
   }
   virtual bool getCellPositionsAt(Layer layer, GeographicMapCellPosition * * currentCellPositionArray, GeographicMapCellPosition * * cellPositionArray)
   {
        bool hasChanged;
        int size;
        int size2;
        int xPortion;
        int yPortion;
        hasChanged = false;
        size = JR_len(cellPositionArray);
        size2 = JR_len(cellPositionArray[JR_index((void *)(cellPositionArray), 0)]);
        xPortion = layer.getXP() / (size - 1);
        yPortion = layer.getYP() / (size - 1);
        { int index; for (index = 0; index < size; index++) {
            { int index2; for (index2 = 0; index2 < size2; index2++) {
                int x;
                int y;
                x = xPortion * index;
                y = yPortion * index;
                cellPositionArray[JR_index((void *)(cellPositionArray), index)][index2] = this.getCellPositionAtXY(x, y);
                if (currentCellPositionArray[JR_index((void *)(currentCellPositionArray), index)][index2] != cellPositionArray[JR_index((void *)(cellPositionArray), index)][index2]) {
                    hasChanged = 1;
                }
            } }
        } }
        return hasChanged;
   }
   virtual GeographicMapCellType getCellTypeAtXY(int x, int y)
   {
        GeographicMapCellPosition cellPosition;
        cellPosition = this.getCellPositionAtXY(x, y);
        return this.getCellTypeAt(cellPosition);
   }
   virtual BasicGeographicMapCellPositionFactory getGeographicMapCellPositionFactory()
   {
        return this.geographicMapCellPositionFactory;
   }
   virtual JObject getGeographicMapCellPositionFactoryInterface()
   {
        return this.geographicMapCellPositionFactoryInterface;
   }
   virtual GeographicMapCellTypeFactory getGeographicMapCellTypeFactory()
   {
        return this.geographicMapCellTypeFactory;
   }
   virtual Integer getId()
   {
        return SimpleGeographicMap::getId();
   }
   virtual JString getName()
   {
        return SimpleGeographicMap::getName();
   }
   virtual void reset()
   {
        SimpleGeographicMap::reset();
   }
   virtual AllBinaryTiledLayer getAllBinaryTiledLayer()
   {
        return SimpleGeographicMap::getAllBinaryTiledLayer();
   }
   virtual int getCellTypeFromMapCellTypeInt(int cellTypeId)
   {
        return SimpleGeographicMap::getCellTypeFromMapCellTypeInt(cellTypeId);
   }
   virtual GeographicMapCellType getCellTypeAt(GeographicMapCellPosition cellPosition)
   {
        return SimpleGeographicMap::getCellTypeAt(cellPosition);
   }
   virtual BasicColor getForegroundBasicColor()
   {
        return SimpleGeographicMap::getForegroundBasicColor();
   }
   virtual BasicColor getBackgroundBasicColor()
   {
        return SimpleGeographicMap::getBackgroundBasicColor();
   }
};

BasicGeographicMap * BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;

void BasicGeographicMap_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = ((BasicGeographicMap *) JR_newArray(sizeof(BasicGeographicMap), 0));
}


