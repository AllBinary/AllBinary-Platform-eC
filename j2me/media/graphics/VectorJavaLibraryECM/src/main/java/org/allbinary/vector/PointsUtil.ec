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
// package org.allbinary.vector
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class PointsUtil : JObject
{
public:

   PointsUtil jinit_PointsUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual int * * * adjustXY(int * * * points, int x, int y)
   {
        int size;
        int * * * newPoints;
        size = JR_len(points);
        newPoints = ((int * * *) JR_newArray3(sizeof(int), size, 0, 0));
        { int index; for (index = 0; index < size; index++) {
            int size2;
            size2 = JR_len(points[JR_index((void *)(points), index)]);
            newPoints[JR_index((void *)(newPoints), index)] = ((int * *) JR_newArray2(sizeof(int), 2, size2, 2));
            { int index2; for (index2 = 0; index2 < size2; index2++) {
                if (points[JR_index((void *)(points), index)][index2][0] != 1000) {
                    newPoints[JR_index((void *)(newPoints), index)][index2][0] = points[JR_index((void *)(points), index)][index2][0] + x;
                    newPoints[JR_index((void *)(newPoints), index)][index2][1] = points[JR_index((void *)(points), index)][index2][1] + y;
                } else {
                    newPoints[JR_index((void *)(newPoints), index)][index2][0] = 1000;
                    newPoints[JR_index((void *)(newPoints), index)][index2][1] = 1000;
                }
            } }
        } }
        return newPoints;
   }
   virtual int * * adjust_2(int * * points, int both)
   {
        return this.adjust_3((void *)(points), both, both);
   }
   virtual int * * adjust_3(int * * points, int x, int y)
   {
        int * * newPoints;
        newPoints = ((int * *) JR_newArray2(sizeof(int), 2, JR_len(points), 2));
        { int index2; for (index2 = 0; index2 < JR_len(points); index2++) {
            if (points[JR_index((void *)(points), index2)][0] != 1000) {
                newPoints[JR_index((void *)(newPoints), index2)][0] = points[JR_index((void *)(points), index2)][0] + x;
                newPoints[JR_index((void *)(newPoints), index2)][1] = points[JR_index((void *)(points), index2)][1] + y;
            } else {
                newPoints[JR_index((void *)(newPoints), index2)][0] = 1000;
                newPoints[JR_index((void *)(newPoints), index2)][1] = 1000;
            }
        } }
        return newPoints;
   }
};

PointsUtil PointsUtil_instance;

void PointsUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PointsUtil_instance = (PointsUtil { }).jinit_PointsUtil_0();
}

PointsUtil PointsUtil_getInstance()
{
        return (PointsUtil_jclinit(), PointsUtil_instance);
}


