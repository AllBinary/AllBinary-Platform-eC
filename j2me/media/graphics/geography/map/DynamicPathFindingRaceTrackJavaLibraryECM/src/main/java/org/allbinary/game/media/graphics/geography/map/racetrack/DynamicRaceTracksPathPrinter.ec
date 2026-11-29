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
// package org.allbinary.game.media.graphics.geography.map.racetrack
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RaceTracksPathPrinter"
import "LogUtil"
import "SmallIntegerSingletonFactory"
import "BasicGeographicMap"
import "PathGenerator"
import "RaceTrackRoadsGeographicMapCellHistoryFactory"
import "BasicArrayList"
import "CommonStrings"
import "RaceTrackGeographicMapInterfaceFactoryInterface"
import "PathFindingInfo"

public class DynamicRaceTracksPathPrinter : RaceTracksPathPrinter
{
public:
   LogUtil logUtil;

   void jfields_DynamicRaceTracksPathPrinter()
   {
    this.logUtil = LogUtil_getInstance();
   }

   DynamicRaceTracksPathPrinter jinit_DynamicRaceTracksPathPrinter_0()
   {
      jinit_RaceTracksPathPrinter_0();
      jfields_DynamicRaceTracksPathPrinter();
      return this;
   }
   virtual void printAllPaths(JObject raceTrackGeographicMapInterfaceFactoryInterface, PathFindingInfo pathFindingInfo, int size)
   {
      SmallIntegerSingletonFactory jtemp1;
      PathGenerator jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { int index; for (index = 0; index < size; index++) {
                BasicGeographicMap geographicMapInterface;
                BasicArrayList list;
                jtemp1 = SmallIntegerSingletonFactory_getInstance();
                geographicMapInterface = ((RaceTrackGeographicMap)((void * (*)(void *, void *))JR_method(raceTrackGeographicMapInterfaceFactoryInterface, "getTrackInstance"))(raceTrackGeographicMapInterfaceFactoryInterface, jtemp1.getAt(index)));
                jtemp2 = PathGenerator_getInstance();
                list = jtemp2.createList(geographicMapInterface, RaceTrackRoadsGeographicMapCellHistoryFactory_getInstance(), pathFindingInfo, 10);
                JR_println(JR_ofString(JR_concat(JR_ofString(JR_lit("Track ")), JR_ofInt(index))));
                this.printPaths(list);
            } }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void DynamicRaceTracksPathPrinter_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


