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
   virtual void terrainEvent(AllBinaryLayer layer, Direction direction, int x, int y, BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition)
   {
      AllBinaryTiledLayer jtemp2;
      DirectionFactory jtemp3;
      DirectionFactory jtemp4;
      TerrainEventCircularStaticPool jtemp5;
      TerrainEventHandler jtemp6;
        int maxColumns;
        jtemp2 = geographicMapInterfaceArray[0].getAllBinaryTiledLayer();
        maxColumns = jtemp2.getColumns();
        if (geographicMapCellPosition.getColumn() > 0 && geographicMapCellPosition.getColumn() < maxColumns) {
            GeographicMapCellPosition nextTerrainGeographicMapCellPosition;
            BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
            bool hasSolidBlock;
            nextTerrainGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
            geographicMapCellPositionFactory = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory();
            jtemp3 = DirectionFactory_getInstance();
            if (direction == jtemp3.LEFT) {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(geographicMapCellPosition.getColumn() - 1, geographicMapCellPosition.getRow());
            } else if (direction == jtemp4.RIGHT) {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(geographicMapCellPosition.getColumn() + 1, geographicMapCellPosition.getRow());
            }
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, nextTerrainGeographicMapCellPosition);
            hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                TerrainEvent terrainEvent;
                jtemp5 = TerrainEventCircularStaticPool_getInstance();
                terrainEvent = jtemp5.getNext(this.CLIFF);
                jtemp6 = TerrainEventHandler_getInstance1(layer);
                jtemp6.fireEvent(terrainEvent);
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


