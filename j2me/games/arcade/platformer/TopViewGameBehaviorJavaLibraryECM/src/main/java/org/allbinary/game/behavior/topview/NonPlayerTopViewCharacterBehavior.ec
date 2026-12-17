/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TopViewCharacterBehavior"
import "MultiGeographicMapBehavior"
import "BasicTerrainInfo"
import "AngleFactory"
import "SimpleGeographicMapCellPositionFactory"
import "GeographicMapCellPosition"
import "BasicGeographicMapCellPositionFactory"
import "DirectionFactory"
import "TerrainEventCircularStaticPool"
import "TerrainEvent"
import "TerrainEventHandler"
import "AllBinaryLayer"
import "Direction"
import "BasicGeographicMap"
import "GeographicMapCellType"

public class NonPlayerTopViewCharacterBehavior : TopViewCharacterBehavior
{
public:
   MultiGeographicMapBehavior geographicMapBehavior;
   BasicTerrainInfo CLIFF;

   void jfields_NonPlayerTopViewCharacterBehavior()
   {
      AngleFactory jtemp1;
    this.geographicMapBehavior = (MultiGeographicMapBehavior { }).jinit_MultiGeographicMapBehavior_0();
    jtemp1 = AngleFactory_getInstance();
    this.CLIFF = (BasicTerrainInfo { }).jinit_BasicTerrainInfo_1(jtemp1.DOWN);
   }

   NonPlayerTopViewCharacterBehavior jinit_NonPlayerTopViewCharacterBehavior_0()
   {
      jinit_TopViewCharacterBehavior_0();
      jfields_NonPlayerTopViewCharacterBehavior();
      return this;
   }
   virtual void terrainEvent_7(AllBinaryLayer layer, Direction direction, int x, int y, BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition)
   {
      AllBinaryTiledLayer jtemp2;
      BasicGeographicMap jtemp3;
      BasicGeographicMap jtemp4;
      DirectionFactory jtemp5;
      DirectionFactory jtemp6;
      TerrainEventCircularStaticPool jtemp7;
      TerrainEventHandler jtemp8;
        int maxColumns;
        jtemp3 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
        jtemp2 = jtemp3.getAllBinaryTiledLayer();
        maxColumns = jtemp2.getColumns();
        if (geographicMapCellPosition.getColumn() > 0 && geographicMapCellPosition.getColumn() < maxColumns) {
            GeographicMapCellPosition nextTerrainGeographicMapCellPosition;
            BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
            bool hasSolidBlock;
            nextTerrainGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
            jtemp4 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
            geographicMapCellPositionFactory = jtemp4.getGeographicMapCellPositionFactory();
            jtemp5 = DirectionFactory_getInstance();
            if (direction == jtemp5.LEFT) {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(geographicMapCellPosition.getColumn() - 1, geographicMapCellPosition.getRow());
            } else if (direction == jtemp6.RIGHT) {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(geographicMapCellPosition.getColumn() + 1, geographicMapCellPosition.getRow());
            }
            this.geographicMapBehavior.getCellTypeAt((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), nextTerrainGeographicMapCellPosition);
            hasSolidBlock = this.hasSolidBlock((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray));
            if (!hasSolidBlock) {
                TerrainEvent terrainEvent;
                jtemp7 = TerrainEventCircularStaticPool_getInstance();
                terrainEvent = jtemp7.getNext(this.CLIFF);
                jtemp8 = TerrainEventHandler_getInstance1(layer);
                jtemp8.fireEvent(terrainEvent);
            }
        }
   }
   virtual void terrainMove(AllBinaryLayer layer, BasicGeographicMap * geographicMapInterfaceArray, int x, int y)
   {
        layer.moveDXY(x, y);
   }
};


void NonPlayerTopViewCharacterBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


