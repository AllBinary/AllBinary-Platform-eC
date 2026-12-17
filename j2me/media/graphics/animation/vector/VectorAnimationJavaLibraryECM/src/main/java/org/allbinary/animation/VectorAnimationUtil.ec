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
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayList"
import "GPoint"

public class VectorAnimationUtil : JObject
{
public:
   VectorAnimationUtil jinit_VectorAnimationUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual int * * * toAnimationArrayFromListOfPointListWithPointsPerFrame(BasicArrayList vector, int pointsPerFrame)
   {
        int size;
        int * * * points;
        BasicArrayList nextBasicArrayList;
        int * * framePoints;
        size = vector.size();
        points = ((int * * *) JR_newArray3(sizeof(int), size, pointsPerFrame, 2));
        nextBasicArrayList = null;
        framePoints = null;
        { int index; for (index = 0; index < size; index++) {
            nextBasicArrayList = ((BasicArrayList)(vector.objectArray[JR_index((void *)(vector.objectArray), index)]));
            framePoints = (void *)(this.toFrameArrayFromPointBasicArrayList(nextBasicArrayList));
            { int pointIndex; for (pointIndex = 0; pointIndex < JR_len(framePoints); pointIndex++) {
                points[JR_index((void *)(points), index)][pointIndex][0] = framePoints[JR_index((void *)(framePoints), pointIndex)][0];
                points[JR_index((void *)(points), index)][pointIndex][1] = framePoints[JR_index((void *)(framePoints), pointIndex)][1];
            } }
        } }
        return points;
   }
   virtual int * * * toAnimationArrayFromListOfPointList(BasicArrayList vector)
   {
        int size;
        int * * * points;
        BasicArrayList nextBasicArrayList;
        int * * framePoints;
        size = vector.size();
        points = ((int * * *) JR_newArray3(sizeof(int), size, 0, 0));
        nextBasicArrayList = null;
        framePoints = null;
        { int index; for (index = 0; index < size; index++) {
            nextBasicArrayList = ((BasicArrayList)(vector.objectArray[JR_index((void *)(vector.objectArray), index)]));
            framePoints = (void *)(this.toFrameArrayFromPointBasicArrayList(nextBasicArrayList));
            points[JR_index((void *)(points), index)] = ((int * *) JR_newArray2(sizeof(int), 2, JR_len(framePoints), 2));
            { int pointIndex; for (pointIndex = 0; pointIndex < JR_len(framePoints); pointIndex++) {
                points[JR_index((void *)(points), index)][pointIndex][0] = framePoints[JR_index((void *)(framePoints), pointIndex)][0];
                points[JR_index((void *)(points), index)][pointIndex][1] = framePoints[JR_index((void *)(framePoints), pointIndex)][1];
            } }
        } }
        return points;
   }
   virtual int * * toFrameArrayFromPointBasicArrayList(BasicArrayList list)
   {
        int * * points;
        int size;
        points = ((int * *) JR_newArray2(sizeof(int), 2, list.size(), 2));
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            GPoint nextPoint;
            nextPoint = ((GPoint)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            points[JR_index((void *)(points), index)][0] = nextPoint.getX();
            points[JR_index((void *)(points), index)][1] = nextPoint.getY();
        } }
        return points;
   }
};

VectorAnimationUtil VectorAnimationUtil_instance;

void VectorAnimationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   VectorAnimationUtil_instance = (VectorAnimationUtil { }).jinit_VectorAnimationUtil_0();
}

VectorAnimationUtil VectorAnimationUtil_getInstance()
{
        return (VectorAnimationUtil_jclinit(), VectorAnimationUtil_instance);
}


