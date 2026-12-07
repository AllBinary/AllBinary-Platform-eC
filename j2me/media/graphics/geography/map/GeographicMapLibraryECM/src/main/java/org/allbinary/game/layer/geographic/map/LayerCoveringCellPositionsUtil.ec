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
import "CellPositionsUtil"
import "GeographicMapCellPosition"
import "BasicArrayList"
import "BasicGeographicMap"
import "AllBinaryLayer"

public class LayerCoveringCellPositionsUtil : JObject
{
public:
   CellPositionsUtil cellPositionsUtil;

   void jfields_LayerCoveringCellPositionsUtil()
   {
    this.cellPositionsUtil = CellPositionsUtil_getInstance();
   }

   LayerCoveringCellPositionsUtil jinit_LayerCoveringCellPositionsUtil_0()
   {
      jinit_JObject_0();
      jfields_LayerCoveringCellPositionsUtil();
      return this;
   }
   virtual BasicArrayList getAllXY(BasicGeographicMap geographicMapInterface, AllBinaryLayer layerInterface, int x, int y, BasicArrayList reusableList)
   {
        GeographicMapCellPosition topLeftGeographicMapCellPosition;
        topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y);
        return this.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList);
   }
   virtual BasicArrayList getAll(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition topLeftGeographicMapCellPosition, AllBinaryLayer layerInterface, BasicArrayList reusableList)
   {
      AllBinaryTiledLayer jtemp1;
      AllBinaryTiledLayer jtemp2;
        int columns;
        int rows;
        reusableList.clear();
        jtemp1 = geographicMapInterface.getAllBinaryTiledLayer();
        columns = layerInterface.getWidth() / jtemp1.getCellWidth();
        jtemp2 = geographicMapInterface.getAllBinaryTiledLayer();
        rows = layerInterface.getHeight() / jtemp2.getCellHeight();
        if (columns == 0) {
            columns = 1;
        }
        if (rows == 0) {
            rows = 1;
        }
        return this.cellPositionsUtil.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList);
   }
};

LayerCoveringCellPositionsUtil LayerCoveringCellPositionsUtil_instance;

void LayerCoveringCellPositionsUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LayerCoveringCellPositionsUtil_instance = (LayerCoveringCellPositionsUtil { }).jinit_LayerCoveringCellPositionsUtil_0();
}

LayerCoveringCellPositionsUtil LayerCoveringCellPositionsUtil_getInstance()
{
        return (LayerCoveringCellPositionsUtil_jclinit(), LayerCoveringCellPositionsUtil_instance);
}


