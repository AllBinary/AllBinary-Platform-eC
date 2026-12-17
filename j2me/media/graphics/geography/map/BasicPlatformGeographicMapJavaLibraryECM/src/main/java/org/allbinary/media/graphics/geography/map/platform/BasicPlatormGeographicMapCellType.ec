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
// package org.allbinary.media.graphics.geography.map.platform
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListS"
import "BasicArrayList"
import "SmallIntegerSingletonFactory"
import "GeographicMapCellType"

public class BasicPlatormGeographicMapCellType : JObject
{
public:
   int * types;
   BasicPlatormGeographicMapCellType jinit_BasicPlatormGeographicMapCellType_1(BasicArrayList types)
   {
      jinit_JObject_0();
      {
        int size;
        int * typeArray;
        Integer typeAsInteger;
        int type;
        size = types.size();
        typeArray = ((int *) JR_newArray(sizeof(int), size));
        typeAsInteger = null;
        type = 0;
        { int index; for (index = 0; index < size; index++) {
            typeAsInteger = (((Integer)(types.get_(index))));
            type = typeAsInteger.intValue();
            (GeographicMapCellType { }).jinit_GeographicMapCellType_2(type, 0);
            typeArray[JR_index((void *)(typeArray), index)] = type;
        } }
        this.types = typeArray;
      }
      return this;
   }
   virtual bool isType(GeographicMapCellType type)
   {
        return this.hasType(type.getType());
   }
   virtual bool hasType(int type)
   {
        int size;
        size = JR_len(this.types);
        { int index; for (index = 0; index < size; index++) {
            if (this.types[JR_index((void *)(this.types), index)] == type) {
                return true;
            }
        } }
        return false;
   }
};


void BasicPlatormGeographicMapCellType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

BasicPlatormGeographicMapCellType BasicPlatormGeographicMapCellType_createType(int type)
{
      SmallIntegerSingletonFactory jtemp1;
        BasicArrayList types;
        BasicPlatormGeographicMapCellType basicPlatormGeographicMapCellType;
        types = (BasicArrayListS { }).jinit_BasicArrayListS_1(1);
        jtemp1 = SmallIntegerSingletonFactory_getInstance();
        types.add(jtemp1.getAt(type));
        basicPlatormGeographicMapCellType = (BasicPlatormGeographicMapCellType { }).jinit_BasicPlatormGeographicMapCellType_1(types);
        return basicPlatormGeographicMapCellType;
}


