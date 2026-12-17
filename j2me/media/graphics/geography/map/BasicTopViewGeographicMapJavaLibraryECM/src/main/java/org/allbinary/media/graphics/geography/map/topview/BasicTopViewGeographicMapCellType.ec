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
// package org.allbinary.media.graphics.geography.map.topview
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BasicArrayListS"
import "BasicArrayList"
import "GeographicMapCellTypeFactory"
import "RaceTrackGeographicMapCellType"
import "GeographicMapCellType"
import "StringMaker"
import "CommonSeps"

public class BasicTopViewGeographicMapCellType : JObject
{
public:
   LogUtil logUtil;
   JString name;
   int cost;
   int * types;

   void jfields_BasicTopViewGeographicMapCellType()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BasicTopViewGeographicMapCellType jinit_BasicTopViewGeographicMapCellType_3(JString name, BasicArrayList types, int cost)
   {
      GeographicMapCellTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_BasicTopViewGeographicMapCellType();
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
            jtemp1 = GeographicMapCellTypeFactory_getInstance();
            if (jtemp1.getGeographicMapCellTypeArray()[type] == null) {
                (RaceTrackGeographicMapCellType { }).jinit_RaceTrackGeographicMapCellType_4(name, type, cost, 0);
            } else {
            }
            typeArray[JR_index((void *)(typeArray), index)] = type;
        } }
        this.name = name;
        this.cost = cost;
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
   virtual int * getTypes()
   {
        return this.types;
   }
   virtual JString toString()
   {
      StringMaker jtemp2;
      CommonSeps jtemp3;
        StringMaker stringMaker;
        int size;
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        size = JR_len(this.types);
        { int index; for (index = 0; index < size; index++) {
            jtemp3 = CommonSeps_getInstance();
            jtemp2 = stringMaker.appendint(this.types[JR_index((void *)(this.types), index)]);
            jtemp2.append(jtemp3.COMMA);
        } }
        return stringMaker.toString();
   }
};


void BasicTopViewGeographicMapCellType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

BasicTopViewGeographicMapCellType BasicTopViewGeographicMapCellType_createType(JString name, int type, int cost)
{
        BasicArrayList types;
        types = (BasicArrayListS { }).jinit_BasicArrayListS_1(1);
        types.add(Integer_valueOf(type));
        return (BasicTopViewGeographicMapCellType { }).jinit_BasicTopViewGeographicMapCellType_3(name, types, cost);
}


