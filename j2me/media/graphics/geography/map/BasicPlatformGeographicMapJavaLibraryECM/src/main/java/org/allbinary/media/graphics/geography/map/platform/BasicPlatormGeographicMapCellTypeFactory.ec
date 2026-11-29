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
// package org.allbinary.media.graphics.geography.map.platform
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeographicMapCellTypeFactory"
import "EnumerationUtil"
import "BasicPlatormGeographicMapCellType"
import "CommonStrings"
import "GeographicMapCellType"
import "Enumeration"
import "BasicArrayList"
import "ABHashtable"

public class BasicPlatormGeographicMapCellTypeFactory : GeographicMapCellTypeFactory
{
public:
   EnumerationUtil enumerationUtil;
   BasicPlatormGeographicMapCellType BLOCK_CELL_TYPE;
   BasicPlatormGeographicMapCellType JUMP_THRU_CELL_TYPE;
   BasicPlatormGeographicMapCellType LADDER_CELL_TYPE;
   int maxTileId;

   void jfields_BasicPlatormGeographicMapCellTypeFactory()
   {
    this.enumerationUtil = EnumerationUtil_getInstance();
   }
   BasicPlatormGeographicMapCellTypeFactory jinit_BasicPlatormGeographicMapCellTypeFactory_2(ABHashtable tileTypeToTileIdsMap, int maxTileId)
   {
      jinit_GeographicMapCellTypeFactory_0();
      jfields_BasicPlatormGeographicMapCellTypeFactory();
      {
        CommonStrings commonStrings;
        BasicPlatormGeographicMapCellType BLOCK_CELL_TYPE;
        BasicPlatormGeographicMapCellType JUMP_THRU_CELL_TYPE;
        BasicPlatormGeographicMapCellType LADDER_CELL_TYPE;
        JString PLATFORM;
        JString JUMP_TRHU;
        JString LADDER;
        JObject enumeration;
        BasicArrayList idsWithTypeList;
        JString key;
        BasicPlatormGeographicMapCellType basicPlatormGeographicMapCellType;
        commonStrings = CommonStrings_getInstance();
        this.logUtil.putF(commonStrings.START, this, commonStrings.INIT);
        this.maxTileId = maxTileId;
        (GeographicMapCellType { }).jinit_GeographicMapCellType_2(0, 0);
        BLOCK_CELL_TYPE = BasicPlatormGeographicMapCellType_createType(1);
        JUMP_THRU_CELL_TYPE = BLOCK_CELL_TYPE;
        LADDER_CELL_TYPE = BLOCK_CELL_TYPE;
        PLATFORM = JR_lit("Platform");
        JUMP_TRHU = JR_lit("JumpThru");
        LADDER = JR_lit("Ladder");
        enumeration = tileTypeToTileIdsMap.keys();
        idsWithTypeList = null;
        key = null;
        basicPlatormGeographicMapCellType = null;
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            key = ((JString)(this.enumerationUtil.nextElement(enumeration)));
            this.logUtil.putF(key, this, commonStrings.INIT);
            idsWithTypeList = ((BasicArrayList)(tileTypeToTileIdsMap.get_(key)));
            basicPlatormGeographicMapCellType = (BasicPlatormGeographicMapCellType { }).jinit_BasicPlatormGeographicMapCellType_1(idsWithTypeList);
            if (JR_equals(key, PLATFORM)) {
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            if (JR_equals(key, JUMP_TRHU)) {
                JUMP_THRU_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
            if (JR_equals(key, LADDER)) {
                LADDER_CELL_TYPE = basicPlatormGeographicMapCellType;
            }
        }
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE;
        this.JUMP_THRU_CELL_TYPE = JUMP_THRU_CELL_TYPE;
        this.LADDER_CELL_TYPE = LADDER_CELL_TYPE;
        (GeographicMapCellType { }).jinit_GeographicMapCellType_2(this.maxTileId - 1, 0);
        (GeographicMapCellType { }).jinit_GeographicMapCellType_2(this.maxTileId - 2, 0);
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
        return 0;
   }
   virtual bool isPath(GeographicMapCellType cellType)
   {
        if (cellType.getType() == 0) {
            return true;
        }
        return false;
   }
};


void BasicPlatormGeographicMapCellTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


