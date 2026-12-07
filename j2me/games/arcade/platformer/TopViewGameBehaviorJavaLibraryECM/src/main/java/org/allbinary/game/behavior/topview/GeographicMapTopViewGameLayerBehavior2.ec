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
   virtual void gravity(VelocityProperties velocityProperties, BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition)
   {
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            bool hasSolidBlock;
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition);
            hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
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
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP() + -x;
        yCellPosition = layer.getYP() + -y;
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   GeographicMapCellPosition getPositionTopRight(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y)
   {
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP() + -x + layer.getWidth();
        yCellPosition = layer.getYP() + -y;
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   GeographicMapCellPosition getPositionBottomLeft(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y)
   {
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP() + -x;
        yCellPosition = layer.getYP() + -y + layer.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   GeographicMapCellPosition getPositionBottomRight(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer, int x, int y)
   {
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP() + -x + layer.getWidth();
        yCellPosition = layer.getYP() + -y + layer.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   GeographicMapCellPosition getLeftPosition(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer)
   {
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP();
        yCellPosition = layer.getYP() + layer.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   GeographicMapCellPosition getRightPosition(BasicGeographicMap * geographicMapInterfaceArray, AllBinaryLayer layer)
   {
        int xCellPosition;
        int yCellPosition;
        xCellPosition = layer.getXP() + layer.getWidth();
        yCellPosition = layer.getYP() + layer.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
   }
   virtual GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
   {
        GeographicMapCellPosition geographicMapCellPosition;
        GeographicMapCellPosition topLeftGeographicMapCellPosition;
        GeographicMapCellPosition topRightGeographicMapCellPosition;
        GeographicMapCellPosition bottomLeftGeographicMapCellPosition;
        GeographicMapCellPosition bottomRightGeographicMapCellPosition;
        geographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        topLeftGeographicMapCellPosition = this.getPositionTopLeft(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topLeftGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        }
        topRightGeographicMapCellPosition = this.getPositionTopRight(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topRightGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        }
        bottomLeftGeographicMapCellPosition = this.getPositionBottomLeft(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomLeftGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        }
        bottomRightGeographicMapCellPosition = this.getPositionBottomRight(geographicMapInterfaceArray, layer, x, y);
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomRightGeographicMapCellPosition, velocityProperties, layer);
        if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
        } else {
        }
        return geographicMapCellPosition;
   }
   virtual GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMap(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer)
   {
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition;
            AllBinaryTiledLayer tiledLayer;
            possibleStepGeographicMapCellPosition = geographicMapCellPosition;
            tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer();
            if (possibleStepGeographicMapCellPosition.getColumn() > 0 && possibleStepGeographicMapCellPosition.getRow() > 0 && possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() && possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) {
                bool hasSolidBlock;
                bool hasOffMap;
                this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
                hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
                hasOffMap = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray);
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
            ((void (*)(void *, void *, void *, int, int))JR_method(topViewCharacterInterface, "terrainMove"))(topViewCharacterInterface, geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
   }
   virtual bool move(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
   {
        GeographicMapCellPosition geographicMapCellPosition;
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if (geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return false;
        } else {
            return true;
        }
   }
   virtual void left(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer)
   {
      BasicGeographicMapCellPositionFactory jtemp1;
      BasicDecimal jtemp2;
        GeographicMapCellPosition geographicMapCellPosition;
        geographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition;
            bool hasSolidBlock;
            jtemp1 = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory();
            possibleStepGeographicMapCellPosition = jtemp1.getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    JObject topViewCharacterInterface;
                    topViewCharacterInterface = (((JObject)(layer)));
                    ((void (*)(void *))JR_method(topViewCharacterInterface, "leftp"))(topViewCharacterInterface);
                } else {
                    jtemp2 = velocityProperties.getVelocityXBasicDecimalP();
                    jtemp2.setint(0);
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
      BasicGeographicMapCellPositionFactory jtemp3;
      BasicDecimal jtemp4;
        GeographicMapCellPosition geographicMapCellPosition;
        geographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition != (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition;
            bool hasSolidBlock;
            jtemp3 = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory();
            possibleStepGeographicMapCellPosition = jtemp3.getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    JObject topViewCharacterInterface;
                    topViewCharacterInterface = (((JObject)(layer)));
                    ((void (*)(void *))JR_method(topViewCharacterInterface, "rightp"))(topViewCharacterInterface);
                } else {
                    jtemp4 = velocityProperties.getVelocityXBasicDecimalP();
                    jtemp4.setint(0);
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


