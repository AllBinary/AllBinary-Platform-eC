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
// package org.allbinary.game.layer.geographic.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeographicMapCellPosition"
import "SimpleGeographicMapCellPositionFactory"
import "BasicArrayList"
import "BasicGeographicMap"
import "AllBinaryLayer"

public class LayerPartialCellPositionsUtil : JObject
{
public:

   LayerPartialCellPositionsUtil jinit_LayerPartialCellPositionsUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual BasicArrayList getAll(BasicGeographicMap geographicMapInterface, AllBinaryLayer layerInterface, BasicArrayList reusableList)
   {
        GeographicMapCellPosition topLeftGeographicMapCellPosition;
        GeographicMapCellPosition topRightGeographicMapCellPosition;
        GeographicMapCellPosition bottomLeftGeographicMapCellPosition;
        GeographicMapCellPosition bottomRightGeographicMapCellPosition;
        reusableList.clear();
        topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP(), layerInterface.getYP());
        topRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + layerInterface.getWidth(), layerInterface.getYP());
        bottomLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP(), layerInterface.getYP() + layerInterface.getHeight());
        bottomRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + layerInterface.getWidth(), layerInterface.getYP() + layerInterface.getHeight());
        if (topLeftGeographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            reusableList.add(topLeftGeographicMapCellPosition);
        }
        if (topRightGeographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION) && topLeftGeographicMapCellPosition != topRightGeographicMapCellPosition) {
            reusableList.add(topRightGeographicMapCellPosition);
        }
        if (bottomLeftGeographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION) && !reusableList.contains(bottomLeftGeographicMapCellPosition)) {
            reusableList.add(bottomLeftGeographicMapCellPosition);
        }
        if (bottomRightGeographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION) && !reusableList.contains(bottomRightGeographicMapCellPosition)) {
            reusableList.add(bottomRightGeographicMapCellPosition);
        }
        return reusableList;
   }
   virtual BasicArrayList getAllDXY(BasicGeographicMap geographicMapInterface, AllBinaryLayer layerInterface, int dx, int dy, BasicArrayList reusableList)
   {
        GeographicMapCellPosition topLeftGeographicMapCellPosition;
        GeographicMapCellPosition topRightGeographicMapCellPosition;
        GeographicMapCellPosition bottomLeftGeographicMapCellPosition;
        GeographicMapCellPosition bottomRightGeographicMapCellPosition;
        reusableList.clear();
        topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + dx, layerInterface.getYP() + dy);
        topRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + layerInterface.getWidth() + dx, layerInterface.getYP() + dy);
        bottomLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + dx, layerInterface.getYP() + layerInterface.getHeight() + dy);
        bottomRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + layerInterface.getWidth() + dx, layerInterface.getYP() + layerInterface.getHeight() + dy);
        if (topLeftGeographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            reusableList.add(topLeftGeographicMapCellPosition);
        }
        if (topRightGeographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION) && topLeftGeographicMapCellPosition != topRightGeographicMapCellPosition) {
            reusableList.add(topRightGeographicMapCellPosition);
        }
        if (bottomLeftGeographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION) && !reusableList.contains(bottomLeftGeographicMapCellPosition)) {
            reusableList.add(bottomLeftGeographicMapCellPosition);
        }
        if (bottomRightGeographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION) && !reusableList.contains(bottomRightGeographicMapCellPosition)) {
            reusableList.add(bottomRightGeographicMapCellPosition);
        }
        return reusableList;
   }
};

LayerPartialCellPositionsUtil LayerPartialCellPositionsUtil_instance;

void LayerPartialCellPositionsUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LayerPartialCellPositionsUtil_instance = (LayerPartialCellPositionsUtil { }).jinit_LayerPartialCellPositionsUtil_0();
}

LayerPartialCellPositionsUtil LayerPartialCellPositionsUtil_getInstance()
{
        return (LayerPartialCellPositionsUtil_jclinit(), LayerPartialCellPositionsUtil_instance);
}


