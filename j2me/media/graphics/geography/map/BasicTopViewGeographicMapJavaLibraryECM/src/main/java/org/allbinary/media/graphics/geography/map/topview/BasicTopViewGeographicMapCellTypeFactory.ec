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
// package org.allbinary.media.graphics.geography.map.topview
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeographicMapCellTypeFactory"
import "BasicTopViewGeographicMapCellType"
import "CommonStrings"
import "BasicTopViewGeographicMapStrings"
import "GeographicMapCellType"
import "RaceTrackGeographicMapCellType"
import "HashtableUtil"
import "BasicArrayList"
import "ABHashtable"
import "StringMaker"

public class BasicTopViewGeographicMapCellTypeFactory : GeographicMapCellTypeFactory
{
public:
   BasicTopViewGeographicMapCellType BLOCK_CELL_TYPE;
   BasicTopViewGeographicMapCellType OFF_MAP_CELL_TYPE;
   BasicTopViewGeographicMapCellType FLOOR_CELL_TYPE;
   BasicTopViewGeographicMapCellType DOOR_CELL_TYPE;
   BasicTopViewGeographicMapCellType STAIRS_UP_CELL_TYPE;
   BasicTopViewGeographicMapCellType STAIRS_DOWN_CELL_TYPE;
   BasicTopViewGeographicMapCellType OTHER_CELL_TYPE;
   int maxTileId;
   BasicTopViewGeographicMapCellTypeFactory jinit_BasicTopViewGeographicMapCellTypeFactory_2(ABHashtable tileTypeToTileIdsMap, int maxTileId)
   {
      CommonStrings jtemp1;
      HashtableUtil jtemp2;
      jinit_GeographicMapCellTypeFactory_0();
      {
        CommonStrings commonStrings;
        BasicTopViewGeographicMapStrings basicTopViewGeographicMapStrings;
        GeographicMapCellTypeFactory geographicMapCellTypeFactory;
        GeographicMapCellType * geographicMapCellTypeArray;
        int type;
        BasicTopViewGeographicMapCellType BLOCK_CELL_TYPE;
        BasicTopViewGeographicMapCellType OFF_MAP_CELL_TYPE;
        BasicTopViewGeographicMapCellType FLOOR_CELL_TYPE;
        BasicTopViewGeographicMapCellType DOOR_CELL_TYPE;
        BasicTopViewGeographicMapCellType STAIRS_UP_CELL_TYPE;
        BasicTopViewGeographicMapCellType STAIRS_DOWN_CELL_TYPE;
        BasicTopViewGeographicMapCellType OTHER_CELL_TYPE;
        JObject * keyArray;
        int size;
        BasicArrayList idsWithTypeList;
        JString key;
        BasicTopViewGeographicMapCellType basicPlatormGeographicMapCellType;
        commonStrings = CommonStrings_getInstance();
        this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        this.maxTileId = maxTileId;
        basicTopViewGeographicMapStrings = BasicTopViewGeographicMapStrings_getInstance();
        geographicMapCellTypeFactory = GeographicMapCellTypeFactory_getInstance();
        geographicMapCellTypeArray = (void *)(geographicMapCellTypeFactory.getGeographicMapCellTypeArray());
        type = 0;
        if (geographicMapCellTypeArray[JR_index((void *)(geographicMapCellTypeArray), type)] == null) {
            jtemp1 = CommonStrings_getInstance();
            (RaceTrackGeographicMapCellType { }).jinit_RaceTrackGeographicMapCellType_4(jtemp1.UNKNOWN, type, 999, 0);
        } else {
        }
        BLOCK_CELL_TYPE = BasicTopViewGeographicMapCellType_createType(basicTopViewGeographicMapStrings.DEFAULT, 1, 1);
        OFF_MAP_CELL_TYPE = BLOCK_CELL_TYPE;
        FLOOR_CELL_TYPE = BLOCK_CELL_TYPE;
        DOOR_CELL_TYPE = BLOCK_CELL_TYPE;
        STAIRS_UP_CELL_TYPE = BLOCK_CELL_TYPE;
        STAIRS_DOWN_CELL_TYPE = BLOCK_CELL_TYPE;
        OTHER_CELL_TYPE = BLOCK_CELL_TYPE;
        jtemp2 = HashtableUtil_getInstance();
        keyArray = (void *)(jtemp2.getKeysAsArray(tileTypeToTileIdsMap));
        size = JR_len(keyArray);
        idsWithTypeList = null;
        key = null;
        basicPlatormGeographicMapCellType = null;
        { int index; for (index = 0; index < size; index++) {
            key = ((JString)(keyArray[JR_index((void *)(keyArray), index)]));
            idsWithTypeList = ((BasicArrayList)(tileTypeToTileIdsMap.get_(key)));
            if (JR_equals(key, basicTopViewGeographicMapStrings.WALL)) {
                basicPlatormGeographicMapCellType = (BasicTopViewGeographicMapCellType { }).jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.WALL, idsWithTypeList, 1000);
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (JR_equals(key, basicTopViewGeographicMapStrings.OFF_MAP)) {
                basicPlatormGeographicMapCellType = (BasicTopViewGeographicMapCellType { }).jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.OFF_MAP, idsWithTypeList, 1001);
                OFF_MAP_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (JR_equals(key, basicTopViewGeographicMapStrings.FLOOR)) {
                basicPlatormGeographicMapCellType = (BasicTopViewGeographicMapCellType { }).jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.FLOOR, idsWithTypeList, 1);
                FLOOR_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (JR_equals(key, basicTopViewGeographicMapStrings.DOOR)) {
                basicPlatormGeographicMapCellType = (BasicTopViewGeographicMapCellType { }).jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.DOOR, idsWithTypeList, 1);
                DOOR_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (JR_equals(key, basicTopViewGeographicMapStrings.STAIRS_UP)) {
                basicPlatormGeographicMapCellType = (BasicTopViewGeographicMapCellType { }).jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.STAIRS_UP, idsWithTypeList, 1);
                STAIRS_UP_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (JR_equals(key, basicTopViewGeographicMapStrings.STAIRS_DOWN)) {
                basicPlatormGeographicMapCellType = (BasicTopViewGeographicMapCellType { }).jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.STAIRS_DOWN, idsWithTypeList, 1);
                STAIRS_DOWN_CELL_TYPE = basicPlatormGeographicMapCellType;
            } else if (JR_equals(key, basicTopViewGeographicMapStrings.OTHER)) {
                basicPlatormGeographicMapCellType = (BasicTopViewGeographicMapCellType { }).jinit_BasicTopViewGeographicMapCellType_3(basicTopViewGeographicMapStrings.OTHER, idsWithTypeList, 1);
                OTHER_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
        } }
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE;
        this.OFF_MAP_CELL_TYPE = OFF_MAP_CELL_TYPE;
        this.FLOOR_CELL_TYPE = FLOOR_CELL_TYPE;
        this.DOOR_CELL_TYPE = DOOR_CELL_TYPE;
        this.STAIRS_UP_CELL_TYPE = STAIRS_UP_CELL_TYPE;
        this.STAIRS_DOWN_CELL_TYPE = STAIRS_DOWN_CELL_TYPE;
        this.OTHER_CELL_TYPE = OTHER_CELL_TYPE;
        type = this.maxTileId - 1;
        if (geographicMapCellTypeArray[JR_index((void *)(geographicMapCellTypeArray), type)] == null) {
            (RaceTrackGeographicMapCellType { }).jinit_RaceTrackGeographicMapCellType_4(commonStrings.START, type, 1, 0);
        } else {
        }
        type = this.maxTileId - 2;
        if (geographicMapCellTypeArray[JR_index((void *)(geographicMapCellTypeArray), type)] == null) {
            (RaceTrackGeographicMapCellType { }).jinit_RaceTrackGeographicMapCellType_4(commonStrings.START, type, 1, 0);
        } else {
        }
      }
      return this;
   }
   virtual int getStartType()
   {
        return this.maxTileId - 1;
   }
   virtual int getEndType()
   {
        return this.maxTileId - 2;
   }
   virtual int getEmptyType()
   {
        return this.FLOOR_CELL_TYPE.getTypes()[0];
   }
   virtual bool isPath(GeographicMapCellType cellType)
   {
        if (this.FLOOR_CELL_TYPE.isType(cellType)) {
            return true;
        }
        return false;
   }
   virtual JString toString()
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
        jtemp17 = (StringMaker { }).jinit_StringMaker_0();
        jtemp16 = jtemp17.append(JR_lit("key: WALL/BLOCK_CELL_TYPE: "));
        jtemp15 = jtemp16.append(this.BLOCK_CELL_TYPE.toString());
        jtemp14 = jtemp15.append(JR_lit("key: FLOOR_CELL_TYPE: "));
        jtemp13 = jtemp14.append(this.FLOOR_CELL_TYPE.toString());
        jtemp12 = jtemp13.append(JR_lit("key: OTHER_CELL_TYPE: "));
        jtemp11 = jtemp12.append(this.OTHER_CELL_TYPE.toString());
        jtemp10 = jtemp11.append(JR_lit("key: OFF_MAP_CELL_TYPE: "));
        jtemp9 = jtemp10.append(this.OFF_MAP_CELL_TYPE.toString());
        jtemp8 = jtemp9.append(JR_lit("key: DOOR_CELL_TYPE: "));
        jtemp7 = jtemp8.append(this.DOOR_CELL_TYPE.toString());
        jtemp6 = jtemp7.append(JR_lit("key: STAIRS_DOWN_CELL_TYPE: "));
        jtemp5 = jtemp6.append(this.STAIRS_DOWN_CELL_TYPE.toString());
        jtemp4 = jtemp5.append(JR_lit("key: STAIRS_UP_CELL_TYPE: "));
        jtemp3 = jtemp4.append(this.STAIRS_UP_CELL_TYPE.toString());
        return jtemp3.toString();
   }
};


void BasicTopViewGeographicMapCellTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


