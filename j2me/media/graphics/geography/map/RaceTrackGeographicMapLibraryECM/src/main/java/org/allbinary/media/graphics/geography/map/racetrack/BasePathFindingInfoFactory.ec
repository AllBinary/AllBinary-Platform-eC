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
// package org.allbinary.media.graphics.geography.map.racetrack
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "GeographicMapCellPositionFactoryInitVisitorInterface"
import "BasicGeographicMap"
import "PathFindingInfo"
import "GeographicMapCellTypeFactory"
import "RaceTrackRoadsGeographicMapCellHistoryFactory"
import "CommonSeps"
import "StringMaker"
import "AllBinaryTiledLayer"
import "GeographicMapCellPosition"
import "PathFindingNode"
import "NullUtil"

public class BasePathFindingInfoFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_BasePathFindingInfoFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }

   BasePathFindingInfoFactory jinit_BasePathFindingInfoFactory_0()
   {
      jinit_JObject_0();
      jfields_BasePathFindingInfoFactory();
      return this;
   }
   virtual void init(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int * * mapArray)
   {
      JObject jtemp1;
      GeographicMapCellHistory jtemp2;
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
      BasicGeographicMapCellPositionFactory jtemp15;
        // local class BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor is at file scope
        jtemp15 = geographicMapInterface.getGeographicMapCellPositionFactory();
        jtemp15.visit((BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor { }).jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4(this, geographicMapInterface, pathFindingInfo, (void *)(mapArray)));
   }
   void addStartPathFindingNode(PathFindingInfo pathFindingInfo, GeographicMapCellPosition startGeographicMapCellPosition)
   {
      NullUtil jtemp16;
        jtemp16 = NullUtil_getInstance();
        pathFindingInfo.addStartPathFindingNode((PathFindingNode { }).jinit_PathFindingNode_2(jtemp16.NULL_OBJECT, startGeographicMapCellPosition));
   }
   void addEndPathFindingNode(PathFindingInfo pathFindingInfo, GeographicMapCellPosition endGeographicMapCellPosition)
   {
      NullUtil jtemp17;
        jtemp17 = NullUtil_getInstance();
        pathFindingInfo.addEndPathFindingNode((PathFindingNode { }).jinit_PathFindingNode_2(jtemp17.NULL_OBJECT, endGeographicMapCellPosition));
   }
   virtual PathFindingInfo getInstancePathFindingInfo(BasicGeographicMap geographicMapInterface, int * * graphArray)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void BasePathFindingInfoFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


public class BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor : JObject
{
public:
   int startLineId;
   int finishLineId;
   BasePathFindingInfoFactory pathFindingInfoFactory;
   BasicGeographicMap geographicMapInterface;
   PathFindingInfo pathFindingInfo;
   int * * mapArray;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GeographicMapCellPositionFactoryInitVisitorInterface") || JObject::jimplements(jname);
   }
   BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4(BasePathFindingInfoFactory pathFindingInfoFactory, BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int * * mapArray)
   {
      jinit_JObject_0();
      {
                GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
                this.pathFindingInfoFactory = pathFindingInfoFactory;
                this.geographicMapInterface = geographicMapInterface;
                this.pathFindingInfo = pathFindingInfo;
                this.mapArray = mapArray;
                raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory();
                this.startLineId = raceTrackGeographicMapCellTypeFactory.getStartType();
                this.finishLineId = raceTrackGeographicMapCellTypeFactory.getEndType();
      }
      return this;
   }
   virtual void visit(AllBinaryTiledLayer tiledLayer, GeographicMapCellPosition cellPosition)
   {
      JObject jtemp1;
      GeographicMapCellHistory jtemp2;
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
                int row;
                int column;
                row = cellPosition.getRow();
                column = cellPosition.getColumn();
                {
                    JR_Frame jtry1;
                    Throwable jrethrow1 = null;
                    JR_push(&jtry1);
                    if (setjmp(jtry1.buf) == 0) {
                    int cellTypeId;
                    int geographicCellType;
                    GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
                    GeographicMapCellTypeFactory geographicMapCellTypeFactory;
                    cellTypeId = this.mapArray[JR_index((void *)(this.mapArray), row)][column];
                    geographicCellType = this.geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId);
                    if (geographicCellType == this.startLineId) {
                        this.pathFindingInfoFactory.addStartPathFindingNode(this.pathFindingInfo, cellPosition);
                    }
                    if (geographicCellType == this.finishLineId) {
                        if (geographicCellType == this.startLineId) {
                            jtemp1 = this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface();
                            this.pathFindingInfoFactory.addEndPathFindingNode(this.pathFindingInfo, ((GeographicMapCellPosition)((void * (*)(void *, void *, int, int, int, int, int, int))JR_method(jtemp1, "getInstance7"))(jtemp1, this.geographicMapInterface, cellPosition.getColumn(), cellPosition.getRow(), tiledLayer.getColumns(), tiledLayer.getRows(), tiledLayer.getCellWidth(), tiledLayer.getCellHeight())));
                        } else {
                            this.pathFindingInfoFactory.addEndPathFindingNode(this.pathFindingInfo, cellPosition);
                        }
                    }
                    raceTrackGeographicMapCellTypeFactory = this.geographicMapInterface.getGeographicMapCellTypeFactory();
                    geographicMapCellTypeFactory = GeographicMapCellTypeFactory_getInstance();
                    if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellTypeFactory.get_(geographicCellType))) {
                        jtemp2 = RaceTrackRoadsGeographicMapCellHistoryFactory_getInstance();
                        jtemp2.track(cellPosition);
                    } else {
                    }
                    JR_pop(&jtry1);
                    } else {
                    Throwable jcaught1 = jtry1.exception;
                    if (JR_isA(jcaught1, class(Exception))) {
                    Exception e = (Exception)jcaught1;
                    CommonSeps commonSeps;
                    commonSeps = CommonSeps_getInstance();
                    jtemp14 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp13 = jtemp14.append(commonSeps.BRACKET_OPEN);
                    jtemp12 = jtemp13.appendint(row);
                    jtemp11 = jtemp12.append(commonSeps.BRACKET_CLOSE);
                    jtemp10 = jtemp11.append(commonSeps.BRACKET_OPEN);
                    jtemp9 = jtemp10.appendint(column);
                    jtemp8 = jtemp9.append(JR_lit("] in ["));
                    jtemp7 = jtemp8.appendint(JR_len(this.mapArray));
                    jtemp6 = jtemp7.append(commonSeps.BRACKET_CLOSE);
                    jtemp5 = jtemp6.append(commonSeps.BRACKET_OPEN);
                    jtemp4 = jtemp5.appendint(JR_len(this.mapArray[JR_index((void *)(this.mapArray), 0)]));
                    jtemp3 = jtemp4.append(commonSeps.BRACKET_CLOSE);
                    this.pathFindingInfoFactory.logUtil.put(jtemp3.toString(), this, JR_lit("visit"), e);
                    JR_throw(e);
                    }
                    else jrethrow1 = jcaught1;
                    }
                    if (jrethrow1 != null) JR_throw(jrethrow1);
                }
   }
};


void BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


