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
import "VectorExplosionType"
import "VectorAnimationUtil"
import "GPoint"
import "BasicArrayList"
import "BasicArrayListS"
import "RandomRotationFactory"
import "BasicArrayListD"
import "RandomTranslation"
import "PointFactory"

public class VectorExplosionGenerator : JObject
{
public:
   VectorExplosionType RANDOM;
   VectorExplosionType ROTATION;
   VectorAnimationUtil vectorAnimationUtil;
   RandomRotationFactory randomRotationFactory;

   void jfields_VectorExplosionGenerator()
   {
    this.RANDOM = (VectorExplosionType { }).jinit_VectorExplosionType_0();
    this.ROTATION = (VectorExplosionType { }).jinit_VectorExplosionType_0();
    this.vectorAnimationUtil = VectorAnimationUtil_getInstance();
    this.randomRotationFactory = RandomRotationFactory_getInstance();
   }
   VectorExplosionGenerator jinit_VectorExplosionGenerator_0()
   {
      jinit_JObject_0();
      jfields_VectorExplosionGenerator();
      {
      }
      return this;
   }
   virtual BasicArrayList createList(BasicArrayList list, int howMuch, VectorExplosionType type)
   {
        GPoint point;
        int size;
        int * * points;
        point = null;
        size = list.size();
        points = ((int * *) JR_newArray2(sizeof(int), 2, size, 2));
        { int index; for (index = 0; index < size; index++) {
            point = ((GPoint)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            points[JR_index((void *)(points), index)][0] = point.getX();
            points[JR_index((void *)(points), index)][1] = point.getY();
        } }
        return this.createListFromPoints(list, (void *)(points), howMuch, type);
   }
   virtual int * * * getInstance3(int * * points, int howMuch, VectorExplosionType type)
   {
        BasicArrayList pointsBasicArrayList;
        BasicArrayList tempBasicArrayList;
        int * * * newPoints;
        pointsBasicArrayList = this.getInstanceStartFrame((void *)(points), howMuch, type, true);
        tempBasicArrayList = ((BasicArrayList)(pointsBasicArrayList.objectArray[JR_index((void *)(pointsBasicArrayList.objectArray), 0)]));
        newPoints = (void *)(this.vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame(pointsBasicArrayList, tempBasicArrayList.size()));
        return newPoints;
   }
   virtual BasicArrayList getInstanceStartFrame(int * * points, int howMuch, VectorExplosionType type, bool startFrame)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList pointsBasicArrayList;
            int frameIndex;
            BasicArrayList tempBasicArrayList;
            BasicArrayList pointBasicArrayList;
            pointsBasicArrayList = (BasicArrayListS { }).jinit_BasicArrayListS_1(howMuch);
            pointsBasicArrayList.add(this.createPointsBasicArrayList((void *)(points)));
            frameIndex = 0;
            tempBasicArrayList = null;
            pointBasicArrayList = null;
            while (frameIndex < howMuch) {
                tempBasicArrayList = ((BasicArrayList)(pointsBasicArrayList.objectArray[JR_index((void *)(pointsBasicArrayList.objectArray), frameIndex)]));
                pointBasicArrayList = this.createListFromPoints(tempBasicArrayList, (void *)(points), howMuch, type);
                pointsBasicArrayList.add(pointBasicArrayList);
                frameIndex++;
            }
            if (!startFrame) {
                pointsBasicArrayList.removeAt(0);
            }
            { BasicArrayList jreturnValue = pointsBasicArrayList; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   BasicArrayList createListFromPoints(BasicArrayList tempBasicArrayList, int * * points, int howMuch, VectorExplosionType type)
   {
        int index;
        BasicArrayList pointBasicArrayList;
        BasicArrayList sectionBasicArrayList;
        index = 0;
        pointBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        sectionBasicArrayList = null;
        while (index < JR_len(points)) {
            int size;
            sectionBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            while (points[JR_index((void *)(points), index)][0] != 1000) {
                sectionBasicArrayList.add(tempBasicArrayList.objectArray[JR_index((void *)(tempBasicArrayList.objectArray), index)]);
                index++;
                if (index >= JR_len(points)) {
                    break;
                }
            }
            sectionBasicArrayList = RandomTranslation_getInstance2(sectionBasicArrayList, howMuch);
            if (type == this.ROTATION) {
                sectionBasicArrayList = this.randomRotationFactory.getInstanceList(sectionBasicArrayList, howMuch);
            }
            size = sectionBasicArrayList.size();
            { int index2; for (index2 = 0; index2 < size; index2++) {
                pointBasicArrayList.add(sectionBasicArrayList.objectArray[JR_index((void *)(sectionBasicArrayList.objectArray), index2)]);
            } }
            if (index >= JR_len(points)) {
                break;
            } else if (points[JR_index((void *)(points), index)][0] == 1000) {
                pointBasicArrayList.add(tempBasicArrayList.objectArray[JR_index((void *)(tempBasicArrayList.objectArray), index)]);
                index++;
            }
        }
        return pointBasicArrayList;
   }
   BasicArrayList createPointsBasicArrayList(int * * points)
   {
        BasicArrayList firstPointBasicArrayList;
        PointFactory pointFactory;
        if (JR_len(points) == 0) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Points Provided")));
        }
        firstPointBasicArrayList = (BasicArrayListS { }).jinit_BasicArrayListS_1(JR_len(points));
        pointFactory = PointFactory_getInstance();
        { int index; for (index = 0; index < JR_len(points); index++) {
            firstPointBasicArrayList.add(pointFactory.createXY(points[JR_index((void *)(points), index)][0], points[JR_index((void *)(points), index)][1]));
        } }
        return firstPointBasicArrayList;
   }
};

VectorExplosionGenerator VectorExplosionGenerator_instance;

void VectorExplosionGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   VectorExplosionGenerator_instance = (VectorExplosionGenerator { }).jinit_VectorExplosionGenerator_0();
}

VectorExplosionGenerator VectorExplosionGenerator_getInstance()
{
        return (VectorExplosionGenerator_jclinit(), VectorExplosionGenerator_instance);
}


