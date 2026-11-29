/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryGameLayerManager"
import "GeographicMapCompositeInterface"
import "BasicGeographicMap"
import "GeographicMapCellType"
import "BasicColorFactory"
import "GameInfo"

public class FakeLayerManager : AllBinaryGameLayerManager
{
public:
   BasicGeographicMap * geographicMapInterfaceArray;
   GeographicMapCellType * cachedGeographicMapCellTypes;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GeographicMapCompositeInterface") || AllBinaryGameLayerManager::jimplements(jname);
   }

   void jfields_FakeLayerManager()
   {
    this.geographicMapInterfaceArray = (BasicGeographicMap_jclinit(), BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY);
    this.cachedGeographicMapCellTypes = (GeographicMapCellType_jclinit(), GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY);
   }
   FakeLayerManager jinit_FakeLayerManager_1(GameInfo gameInfo)
   {
      BasicColorFactory jtemp1;
      BasicColorFactory jtemp2;
      {
        jtemp1 = BasicColorFactory_getInstance();
        jtemp2 = BasicColorFactory_getInstance();
        jinit_AllBinaryGameLayerManager_3(jtemp1.BLACK, jtemp2.WHITE, gameInfo);
        jfields_FakeLayerManager();
      }
      return this;
   }
   virtual BasicGeographicMap * getGeographicMapInterface()
   {
        return this.geographicMapInterfaceArray;
   }
   virtual void setGeographicMapInterface(BasicGeographicMap * geographicMapInterfaceArray)
   {
        this.geographicMapInterfaceArray = geographicMapInterfaceArray;
        this.cachedGeographicMapCellTypes = ((GeographicMapCellType *) JR_newArray(sizeof(GeographicMapCellType), JR_len(this.geographicMapInterfaceArray)));
   }
   virtual GeographicMapCellType * geographicMapCellTypeArray()
   {
        return this.cachedGeographicMapCellTypes;
   }
};


void FakeLayerManager_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


