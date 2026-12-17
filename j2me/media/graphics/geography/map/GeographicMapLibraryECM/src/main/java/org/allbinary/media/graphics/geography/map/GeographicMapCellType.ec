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
// package org.allbinary.media.graphics.geography.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "GeographicMapCellTypeFactory"
import "SmallIntegerSingletonFactory"

public class GeographicMapCellType : JObject
{
public:
   LogUtil logUtil;
   int type;

   void jfields_GeographicMapCellType()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GeographicMapCellType jinit_GeographicMapCellType_2(int type, int reset)
   {
      jinit_JObject_0();
      jfields_GeographicMapCellType();
      {
        this.type = type;
        if (type != Integer_MIN_VALUE) {
            GeographicMapCellTypeFactory geographicMapCellTypeFactory;
            GeographicMapCellType * geographicMapCellTypeArray;
            geographicMapCellTypeFactory = GeographicMapCellTypeFactory_getInstance();
            geographicMapCellTypeArray = (void *)(geographicMapCellTypeFactory.getGeographicMapCellTypeArray());
            if (geographicMapCellTypeArray[JR_index((void *)(geographicMapCellTypeArray), type)] == null || reset == 1) {
                geographicMapCellTypeArray[JR_index((void *)(geographicMapCellTypeArray), type)] = this;
            } else {
                if (reset != -1) {
                    JR_throw((RuntimeException { }).jinit_RuntimeException_0());
                }
            }
        }
      }
      return this;
   }
   virtual int getType()
   {
        return this.type;
   }
   virtual JString toString()
   {
      Integer jtemp1;
      SmallIntegerSingletonFactory jtemp2;
        jtemp2 = SmallIntegerSingletonFactory_getInstance();
        jtemp1 = jtemp2.getAt(this.type);
        return jtemp1.toString();
   }
};

GeographicMapCellType * GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
GeographicMapCellType GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE;

void GeographicMapCellType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = ((GeographicMapCellType *) JR_newArray(sizeof(GeographicMapCellType), 0));
   
   GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE = (GeographicMapCellType { }).jinit_GeographicMapCellType_2(Integer_MIN_VALUE, 0);
}


