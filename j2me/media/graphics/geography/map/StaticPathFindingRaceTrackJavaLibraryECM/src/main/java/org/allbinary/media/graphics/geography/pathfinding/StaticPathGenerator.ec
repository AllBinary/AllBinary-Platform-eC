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
// package org.allbinary.media.graphics.geography.pathfinding
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PathGeneratorInterface"
import "LogUtil"
import "BasicArrayListUtil"
import "PreLogUtil"
import "CommonStrings"
import "BasicArrayListD"
import "BasicArrayList"
import "CellPosition"
import "GeographicMapCellPosition"
import "BasicGeographicMapCellPositionFactory"
import "PathCacheFactory"
import "SmallIntegerSingletonFactory"
import "PathData"
import "StringMaker"
import "StringUtil"
import "BasicGeographicMap"
import "GeographicMapCellHistory"
import "PathFindingInfo"

public class StaticPathGenerator : JObject
{
public:
   LogUtil logUtil;
   BasicArrayListUtil basicArrayListUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PathGeneratorInterface") || JObject::jimplements(jname);
   }

   void jfields_StaticPathGenerator()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicArrayListUtil = BasicArrayListUtil_getInstance();
   }
   StaticPathGenerator jinit_StaticPathGenerator_0()
   {
      CommonStrings jtemp1;
      jinit_JObject_0();
      jfields_StaticPathGenerator();
      {
        jtemp1 = CommonStrings_getInstance();
        PreLogUtil_put(JR_lit("Using Static Path Finding"), this, jtemp1.CONSTRUCTOR);
      }
      return this;
   }
   virtual void init(JObject geographicMapInterface, int totalPaths)
   {
   }
   BasicArrayList getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory, BasicArrayList pathList)
   {
        BasicArrayList list;
        int size;
        CellPosition basicGeographicMapCellPosition;
        GeographicMapCellPosition geographicMapCellPosition;
        list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = pathList.size();
        basicGeographicMapCellPosition = null;
        geographicMapCellPosition = null;
        { int index; for (index = 0; index < size; index++) {
            basicGeographicMapCellPosition = ((CellPosition)(pathList.get_(index)));
            geographicMapCellPosition = geographicMapCellPositionFactory.getAt(basicGeographicMapCellPosition.getColumn(), basicGeographicMapCellPosition.getRow());
            list.add(geographicMapCellPosition);
        } }
        return list;
   }
   virtual BasicArrayList createList(BasicGeographicMap geographicMapInterface, GeographicMapCellHistory geographicMapCellHistory, PathFindingInfo pathFindingInfo, int totalPaths)
   {
      AllBinaryTiledLayer jtemp2;
      PathData jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringUtil jtemp7;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            PathCacheFactory pathCacheFactory;
            Integer mapIdInteger;
            BasicArrayList list;
            pathCacheFactory = PathCacheFactory_getInstance();
            jtemp2 = geographicMapInterface.getAllBinaryTiledLayer();
            mapIdInteger = jtemp2.getDataId();
            list = pathCacheFactory.getOrCreate(mapIdInteger);
            if (list == this.basicArrayListUtil.getImmutableInstance()) {
                SmallIntegerSingletonFactory smallIntegerSingletonFactory;
                BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
                int id;
                BasicArrayList basicList;
                int size;
                BasicArrayList pathList;
                list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
                smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
                geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
                jtemp3 = PathData_getInstance();
                id = jtemp3.OFFSET + mapIdInteger.intValue();
                basicList = pathCacheFactory.getOrCreate(smallIntegerSingletonFactory.getAt(id));
                size = basicList.size();
                pathList = null;
                { int index; for (index = 0; index < size; index++) {
                    pathList = this.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(geographicMapCellPositionFactory, ((BasicArrayList)(basicList.get_(index))));
                    list.add(pathList);
                } }
                pathCacheFactory.add(mapIdInteger, list);
                pathCacheFactory.remove(smallIntegerSingletonFactory.getAt(id));
            }
            jtemp7 = StringUtil_getInstance();
            jtemp6 = (StringMaker { }).jinit_StringMaker_0();
            jtemp5 = jtemp6.append(JR_lit("Using Cached Path(s): "));
            jtemp4 = jtemp5.append(jtemp7.toString1(list));
            this.logUtil.putF(jtemp4.toString(), this, commonStrings.GET_INSTANCE);
            { BasicArrayList jreturnValue = list; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            return (BasicArrayListD { }).jinit_BasicArrayListD_0();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void StaticPathGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


