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
import "TopViewGameLayerBehavior"
import "SimpleGeographicMapCellPositionFactory"
import "GeographicMapCellPosition"
import "BasicGeographicMap"
import "GeographicMapCellType"
import "VelocityProperties"
import "AllBinaryLayer"
import "BasicArrayList"
import "BasicTopViewGeographicMapCellTypeFactory"

public class GeographicMapTopViewLayerBehavior : TopViewGameLayerBehavior
{
public:
   GeographicMapTopViewLayerBehavior jinit_GeographicMapTopViewLayerBehavior_1(int maxGravityActionIndex)
   {
      {
        jinit_TopViewGameLayerBehavior_1(maxGravityActionIndex);
      }
      return this;
   }
   virtual GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
   {
        return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
   }
   virtual GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMap(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer)
   {
        return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
   }
   virtual GeographicMapCellPosition getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, BasicArrayList geographicMapCellPositionList, VelocityProperties velocityProperties, AllBinaryLayer layer)
   {
        return (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
   }
   virtual void gravity_4(VelocityProperties velocityProperties, BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition)
   {
   }
   virtual void left(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer)
   {
   }
   virtual bool move(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
   {
        return false;
   }
   virtual void moveAndLand(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
   {
   }
   virtual void right(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer)
   {
   }
   virtual bool hasSolidBlock(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray)
   {
      BasicGeographicMap jtemp1;
        int size;
        BasicTopViewGeographicMapCellTypeFactory basicTopViewGeographicMapCellTypeFactory;
        size = JR_len(geographicMapInterfaceArray);
        basicTopViewGeographicMapCellTypeFactory = null;
        { int index; for (index = 0; index < size; index++) {
            jtemp1 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), index)];
            basicTopViewGeographicMapCellTypeFactory = ((BasicTopViewGeographicMapCellTypeFactory)(jtemp1.getGeographicMapCellTypeFactory()));
            if (basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType(geographicMapCellTypeArray[JR_index((void *)(geographicMapCellTypeArray), index)])) {
                return true;
            }
        } }
        return false;
   }
   virtual bool isOffMap(BasicGeographicMap * geographicMapInterfaceArray, GeographicMapCellType * geographicMapCellTypeArray)
   {
      BasicGeographicMap jtemp2;
        int size;
        BasicTopViewGeographicMapCellTypeFactory basicTopViewGeographicMapCellTypeFactory;
        size = JR_len(geographicMapInterfaceArray);
        basicTopViewGeographicMapCellTypeFactory = null;
        { int index; for (index = 0; index < size; index++) {
            jtemp2 = geographicMapInterfaceArray[JR_index((void *)(geographicMapInterfaceArray), index)];
            basicTopViewGeographicMapCellTypeFactory = ((BasicTopViewGeographicMapCellTypeFactory)(jtemp2.getGeographicMapCellTypeFactory()));
            if (basicTopViewGeographicMapCellTypeFactory.OFF_MAP_CELL_TYPE.isType(geographicMapCellTypeArray[JR_index((void *)(geographicMapCellTypeArray), index)])) {
                return true;
            }
        } }
        return false;
   }
};


void GeographicMapTopViewLayerBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


