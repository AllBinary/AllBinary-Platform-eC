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
import "GeographicMapTopViewLayerBehavior"
import "LogUtil"
import "GravityUtil"
import "MultiGeographicMapBehavior"
import "SimpleGeographicMapCellPositionFactory"
import "GeographicMapCellPosition"
import "VelocityProperties"
import "BasicGeographicMap"
import "GeographicMapCellType"
import "AllBinaryLayer"
import "AllBinaryTiledLayer"
import "TopViewCharacterInterface"

public class GeographicMapTopViewGameLayerBehavior1 : GeographicMapTopViewLayerBehavior
{
public:
   LogUtil logUtil;
   GravityUtil gravityUtil;
   MultiGeographicMapBehavior geographicMapBehavior;
   bool autoStepBlocks;
   int offsetY;
   GeographicMapCellPosition previousGeographicMapCellPosition;

   void jfields_GeographicMapTopViewGameLayerBehavior1()
   {
    this.logUtil = LogUtil_getInstance();
    this.gravityUtil = GravityUtil_getInstance();
    this.geographicMapBehavior = (MultiGeographicMapBehavior { }).jinit_MultiGeographicMapBehavior_0();
    this.previousGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
   }
   GeographicMapTopViewGameLayerBehavior1 jinit_GeographicMapTopViewGameLayerBehavior1_3(int maxGravityActionIndex, bool autoStepBlocks, int offsetY)
   {
      {
        jinit_GeographicMapTopViewLayerBehavior_1(maxGravityActionIndex);
        jfields_GeographicMapTopViewGameLayerBehavior1();
        this.autoStepBlocks = autoStepBlocks;
        this.offsetY = offsetY;
      }
      return this;
   }
   virtual void gravity_4(VelocityProperties velocityProperties, BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition)
   {
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            bool hasSolidBlock;
            this.geographicMapBehavior.getCellTypeAt((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), geographicMapCellPosition);
            hasSolidBlock = this.hasSolidBlock((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray));
            if (!hasSolidBlock) {
                this.gravityUtil.process(velocityProperties, this.gravityUtil.GAME_GRAVITY_VELOCITY);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravity();
            } else {
            }
        }
   }
   virtual GeographicMapCellPosition getPosition(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y)
   {
      BasicGeographicMap jtemp1;
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP() + -x + layer.getWidth();
        yCellPosition = layer.getYP() + -y + layer.getHeight();
        jtemp1 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
        return jtemp1.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   GeographicMapCellPosition getLeftPosition(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer)
   {
      BasicGeographicMap jtemp2;
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP();
        yCellPosition = layer.getYP() + layer.getHeight();
        jtemp2 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
        return jtemp2.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   GeographicMapCellPosition getRightPosition(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer)
   {
      BasicGeographicMap jtemp3;
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP() + layer.getWidth();
        yCellPosition = layer.getYP() + layer.getHeight();
        jtemp3 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
        return jtemp3.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   virtual GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
   {
      BasicGeographicMap jtemp4;
      BasicDecimal jtemp5;
        GeographicMapCellPosition geographicMapCellPosition;
        geographicMapCellPosition = this.getPosition((void *)(geographicMapInterfaceArray), layer, x, y);
        if (this.previousGeographicMapCellPosition != geographicMapCellPosition && geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition;
            AllBinaryTiledLayer tiledLayer;
            possibleStepGeographicMapCellPosition = geographicMapCellPosition;
            jtemp4 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
            tiledLayer = jtemp4.getAllBinaryTiledLayer();
            if (possibleStepGeographicMapCellPosition.getColumn() > 0 && possibleStepGeographicMapCellPosition.getRow() > 0 && possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() && possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) {
                bool hasSolidBlock;
                this.geographicMapBehavior.getCellTypeAt((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), possibleStepGeographicMapCellPosition);
                hasSolidBlock = this.hasSolidBlock((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray));
                if (hasSolidBlock) {
                    jtemp5 = velocityProperties.getVelocityXBasicDecimalP();
                    jtemp5.setint(0);
                    this.previousGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
                    return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
                } else {
                    this.previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition;
                    return possibleStepGeographicMapCellPosition;
                }
            }
        }
        this.previousGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
   }
   virtual void moveAndLand(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
   {
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            JObject topViewCharacterInterface;
            topViewCharacterInterface = (((JObject)(layer)));
            ((void (*)(void *, void *, void *, int, int))JR_method(topViewCharacterInterface, "terrainMove"))(topViewCharacterInterface, (void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), x, y);
        } else {
        }
   }
   virtual bool move(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
   {
        GeographicMapCellPosition geographicMapCellPosition;
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), velocityProperties, layer, x, y);
        this.moveAndLand((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), geographicMapCellPosition, velocityProperties, layer, x, y);
        if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return false;
        } else {
            return true;
        }
   }
   virtual void left(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer)
   {
      BasicGeographicMapCellPositionFactory jtemp6;
      BasicGeographicMap jtemp7;
      BasicDecimal jtemp8;
        GeographicMapCellPosition geographicMapCellPosition;
        geographicMapCellPosition = this.getLeftPosition((void *)(geographicMapInterfaceArray), layer);
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition;
            bool hasSolidBlock;
            jtemp7 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
            jtemp6 = jtemp7.getGeographicMapCellPositionFactory();
            possibleStepGeographicMapCellPosition = jtemp6.getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), possibleStepGeographicMapCellPosition);
            hasSolidBlock = this.hasSolidBlock((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray));
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    JObject topViewCharacterInterface;
                    topViewCharacterInterface = (((JObject)(layer)));
                    ((void (*)(void *))JR_method(topViewCharacterInterface, "leftp"))(topViewCharacterInterface);
                } else {
                    jtemp8 = velocityProperties.getVelocityXBasicDecimalP();
                    jtemp8.setint(0);
                }
            } else {
                JObject topViewCharacterInterface;
                topViewCharacterInterface = (((JObject)(layer)));
                ((void (*)(void *))JR_method(topViewCharacterInterface, "leftp"))(topViewCharacterInterface);
            }
        }
   }
   virtual void right(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer)
   {
      BasicGeographicMapCellPositionFactory jtemp9;
      BasicGeographicMap jtemp10;
      BasicDecimal jtemp11;
        GeographicMapCellPosition geographicMapCellPosition;
        geographicMapCellPosition = this.getRightPosition((void *)(geographicMapInterfaceArray), layer);
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition;
            bool hasSolidBlock;
            jtemp10 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
            jtemp9 = jtemp10.getGeographicMapCellPositionFactory();
            possibleStepGeographicMapCellPosition = jtemp9.getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), possibleStepGeographicMapCellPosition);
            hasSolidBlock = this.hasSolidBlock((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray));
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    JObject topViewCharacterInterface;
                    topViewCharacterInterface = (((JObject)(layer)));
                    ((void (*)(void *))JR_method(topViewCharacterInterface, "rightp"))(topViewCharacterInterface);
                } else {
                    jtemp11 = velocityProperties.getVelocityXBasicDecimalP();
                    jtemp11.setint(0);
                }
            } else {
                JObject topViewCharacterInterface;
                topViewCharacterInterface = (((JObject)(layer)));
                ((void (*)(void *))JR_method(topViewCharacterInterface, "rightp"))(topViewCharacterInterface);
            }
        }
   }
};


void GeographicMapTopViewGameLayerBehavior1_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


