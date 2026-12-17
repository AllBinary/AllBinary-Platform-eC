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

public class GeographicMapTopViewGameLayerBehavior2 : GeographicMapTopViewLayerBehavior
{
public:
   GravityUtil gravityUtil;
   MultiGeographicMapBehavior geographicMapBehavior;
   bool autoStepBlocks;
   int offsetY;
   GeographicMapCellPosition previousGeographicMapCellPosition;

   void jfields_GeographicMapTopViewGameLayerBehavior2()
   {
    this.gravityUtil = GravityUtil_getInstance();
    this.geographicMapBehavior = (MultiGeographicMapBehavior { }).jinit_MultiGeographicMapBehavior_0();
    this.previousGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
   }
   GeographicMapTopViewGameLayerBehavior2 jinit_GeographicMapTopViewGameLayerBehavior2_3(int maxGravityActionIndex, bool autoStepBlocks, int offsetY)
   {
      {
        jinit_GeographicMapTopViewLayerBehavior_1(maxGravityActionIndex);
        jfields_GeographicMapTopViewGameLayerBehavior2();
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
   GeographicMapCellPosition getPositionTopLeft(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y)
   {
      BasicGeographicMap jtemp1;
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP() + -x;
        yCellPosition = layer.getYP() + -y;
        jtemp1 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
        return jtemp1.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   GeographicMapCellPosition getPositionTopRight(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y)
   {
      BasicGeographicMap jtemp2;
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP() + -x + layer.getWidth();
        yCellPosition = layer.getYP() + -y;
        jtemp2 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
        return jtemp2.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   GeographicMapCellPosition getPositionBottomLeft(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y)
   {
      BasicGeographicMap jtemp3;
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP() + -x;
        yCellPosition = layer.getYP() + -y + layer.getHeight();
        jtemp3 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
        return jtemp3.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   GeographicMapCellPosition getPositionBottomRight(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y)
   {
      BasicGeographicMap jtemp4;
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP() + -x + layer.getWidth();
        yCellPosition = layer.getYP() + -y + layer.getHeight();
        jtemp4 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
        return jtemp4.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   GeographicMapCellPosition getLeftPosition(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer)
   {
      BasicGeographicMap jtemp5;
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP();
        yCellPosition = layer.getYP() + layer.getHeight();
        jtemp5 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
        return jtemp5.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   GeographicMapCellPosition getRightPosition(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer)
   {
      BasicGeographicMap jtemp6;
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP() + layer.getWidth();
        yCellPosition = layer.getYP() + layer.getHeight();
        jtemp6 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
        return jtemp6.getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   virtual GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
   {
        GeographicMapCellPosition geographicMapCellPosition;
        GeographicMapCellPosition topLeftGeographicMapCellPosition;
        GeographicMapCellPosition topRightGeographicMapCellPosition;
        GeographicMapCellPosition bottomLeftGeographicMapCellPosition;
        GeographicMapCellPosition bottomRightGeographicMapCellPosition;
        geographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        topLeftGeographicMapCellPosition = this.getPositionTopLeft((void *)(geographicMapInterfaceArray), layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), topLeftGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        }
        topRightGeographicMapCellPosition = this.getPositionTopRight((void *)(geographicMapInterfaceArray), layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), topRightGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        }
        bottomLeftGeographicMapCellPosition = this.getPositionBottomLeft((void *)(geographicMapInterfaceArray), layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), bottomLeftGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        }
        bottomRightGeographicMapCellPosition = this.getPositionBottomRight((void *)(geographicMapInterfaceArray), layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), bottomRightGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
        } else {
        }
        return geographicMapCellPosition;
   }
   virtual GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMap(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer)
   {
      BasicGeographicMap jtemp7;
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition;
            AllBinaryTiledLayer tiledLayer;
            possibleStepGeographicMapCellPosition = geographicMapCellPosition;
            jtemp7 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
            tiledLayer = jtemp7.getAllBinaryTiledLayer();
            if (possibleStepGeographicMapCellPosition.getColumn() > 0 && possibleStepGeographicMapCellPosition.getRow() > 0 && possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() && possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) {
                bool hasSolidBlock;
                bool hasOffMap;
                this.geographicMapBehavior.getCellTypeAt((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), possibleStepGeographicMapCellPosition);
                hasSolidBlock = this.hasSolidBlock((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray));
                hasOffMap = this.isOffMap((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray));
                if (hasSolidBlock || hasOffMap) {
                    this.previousGeographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
                    return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
                } else {
                    this.previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition;
                    return possibleStepGeographicMapCellPosition;
                }
            }
        } else {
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
      BasicGeographicMapCellPositionFactory jtemp8;
      BasicGeographicMap jtemp9;
      BasicDecimal jtemp10;
        GeographicMapCellPosition geographicMapCellPosition;
        geographicMapCellPosition = this.getLeftPosition((void *)(geographicMapInterfaceArray), layer);
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition;
            bool hasSolidBlock;
            jtemp9 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
            jtemp8 = jtemp9.getGeographicMapCellPositionFactory();
            possibleStepGeographicMapCellPosition = jtemp8.getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), possibleStepGeographicMapCellPosition);
            hasSolidBlock = this.hasSolidBlock((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray));
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    JObject topViewCharacterInterface;
                    topViewCharacterInterface = (((JObject)(layer)));
                    ((void (*)(void *))JR_method(topViewCharacterInterface, "leftp"))(topViewCharacterInterface);
                } else {
                    jtemp10 = velocityProperties.getVelocityXBasicDecimalP();
                    jtemp10.setint(0);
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
      BasicGeographicMapCellPositionFactory jtemp11;
      BasicGeographicMap jtemp12;
      BasicDecimal jtemp13;
        GeographicMapCellPosition geographicMapCellPosition;
        geographicMapCellPosition = this.getRightPosition((void *)(geographicMapInterfaceArray), layer);
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition;
            bool hasSolidBlock;
            jtemp12 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), 0)];
            jtemp11 = jtemp12.getGeographicMapCellPositionFactory();
            possibleStepGeographicMapCellPosition = jtemp11.getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray), possibleStepGeographicMapCellPosition);
            hasSolidBlock = this.hasSolidBlock((void *)(geographicMapInterfaceArray), (void *)(geographicMapCellTypeArray));
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    JObject topViewCharacterInterface;
                    topViewCharacterInterface = (((JObject)(layer)));
                    ((void (*)(void *))JR_method(topViewCharacterInterface, "rightp"))(topViewCharacterInterface);
                } else {
                    jtemp13 = velocityProperties.getVelocityXBasicDecimalP();
                    jtemp13.setint(0);
                }
            } else {
                JObject topViewCharacterInterface;
                topViewCharacterInterface = (((JObject)(layer)));
                ((void (*)(void *))JR_method(topViewCharacterInterface, "rightp"))(topViewCharacterInterface);
            }
        }
   }
};


void GeographicMapTopViewGameLayerBehavior2_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


