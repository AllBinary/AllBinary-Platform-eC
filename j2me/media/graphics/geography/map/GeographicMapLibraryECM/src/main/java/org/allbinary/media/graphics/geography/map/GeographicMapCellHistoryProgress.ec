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
import "GeographicMapCellHistoryProgressBase"
import "NullUtil"
import "GeographicMapCellHistory"

public class GeographicMapCellHistoryProgress : GeographicMapCellHistoryProgressBase
{
public:
   int * totalVisitedArray;
   GeographicMapCellHistory * geographicMapCellHistoryArray;

   void jfields_GeographicMapCellHistoryProgress()
   {
      NullUtil jtemp1;
    jtemp1 = NullUtil_getInstance();
    this.totalVisitedArray = jtemp1.NULL_INT_ARRAY;
    this.geographicMapCellHistoryArray = (GeographicMapCellHistory_jclinit(), GeographicMapCellHistory_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY);
   }
   GeographicMapCellHistoryProgress jinit_GeographicMapCellHistoryProgress_1(GeographicMapCellHistory * geographicMapCellHistoryArray)
   {
      jinit_GeographicMapCellHistoryProgressBase_0();
      jfields_GeographicMapCellHistoryProgress();
      {
        this.geographicMapCellHistoryArray = geographicMapCellHistoryArray;
        this.init();
      }
      return this;
   }
   virtual void init()
   {
        this.totalVisitedArray = ((int *) JR_newArray(sizeof(int), JR_len(this.geographicMapCellHistoryArray)));
   }
   virtual bool isAnyProgress()
   {
      GeographicMapCellHistory jtemp2;
        bool isProgressing;
        int size;
        int currentTotalVisited;
        int totalVisited;
        isProgressing = false;
        size = JR_len(this.geographicMapCellHistoryArray);
        currentTotalVisited = 0;
        totalVisited = 0;
        { int index; for (index = 0; index < size; index++) {
            jtemp2 = this.geographicMapCellHistoryArray[JR_index((void *)(this.geographicMapCellHistoryArray), index)];
            totalVisited = jtemp2.getTotalVisited();
            currentTotalVisited = this.totalVisitedArray[JR_index((void *)(this.totalVisitedArray), index)];
            if (currentTotalVisited < totalVisited) {
                isProgressing = 1;
                this.totalVisitedArray[JR_index((void *)(this.totalVisitedArray), index)] = totalVisited;
            }
        } }
        return isProgressing;
   }
};


void GeographicMapCellHistoryProgress_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


