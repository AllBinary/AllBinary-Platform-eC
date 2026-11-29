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
// package org.allbinary.media.graphics.geography.map.drop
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
import "NullUtil"
import "BasicGeographicMapCellPositionFactory"
import "MyRandomFactory"
import "AllBinaryTiledLayer"
import "GeographicMapCellPosition"
import "AllBinaryGameLayerManager"
import "BasicGeographicMap"
import "AllBinaryLayerManager"

public class AnyRandomDropCellPositionGenerator : BaseDropCellPositionGenerator
{
public:
   BasicArrayList list;
   JObject geographicMapInterface;

   void jfields_AnyRandomDropCellPositionGenerator()
   {
      NullUtil jtemp1;
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    jtemp1 = NullUtil_getInstance();
    this.geographicMapInterface = jtemp1.NULL_OBJECT;
   }

   AnyRandomDropCellPositionGenerator jinit_AnyRandomDropCellPositionGenerator_0()
   {
      jinit_BaseDropCellPositionGenerator_0();
      jfields_AnyRandomDropCellPositionGenerator();
      return this;
   }
   virtual void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
   {
      int jtemp2;
        BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory;
        MyRandomFactory randomFactory;
        AllBinaryTiledLayer tiledLayer;
        int total;
        int randomColumn;
        int randomRow;
        GeographicMapCellPosition geographicMapCellPosition;
        this.geographicMapInterface = geographicMapInterface;
        basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        randomFactory = MyRandomFactory_getInstance();
        tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        total = tiledLayer.getColumns() * tiledLayer.getRows();
        randomColumn = 0;
        randomRow = 0;
        geographicMapCellPosition = null;
        index--; jtemp2 = index;
        { int index; for (index = total; jtemp2 >= 0; ) {
            randomColumn = randomFactory.getAbsoluteNextInt(tiledLayer.getColumns());
            randomRow = randomFactory.getAbsoluteNextInt(tiledLayer.getRows());
            geographicMapCellPosition = basicGeographicMapCellPositionFactory.getAt(randomColumn, randomRow);
            if (this.isDropAllowedAt(geographicMapCellPosition)) {
                this.list.add(geographicMapCellPosition);
            }
        } }
   }
   virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
   {
   }
};


void AnyRandomDropCellPositionGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


