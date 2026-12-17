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
import "LogUtil"
import "VectorAnimationUtil"
import "PointFactory"
import "BasicArrayList"
import "BasicArrayListS"
import "CommonStrings"
import "NullUtil"
import "BasicGraphicsPipeline"

public class VectorMirrorGenerator : JObject
{
public:
   LogUtil logUtil;
   VectorAnimationUtil vectorAnimationUtil;

   void jfields_VectorMirrorGenerator()
   {
    this.logUtil = LogUtil_getInstance();
    this.vectorAnimationUtil = VectorAnimationUtil_getInstance();
   }
   VectorMirrorGenerator jinit_VectorMirrorGenerator_0()
   {
      jinit_JObject_0();
      jfields_VectorMirrorGenerator();
      {
      }
      return this;
   }
   virtual int * * * getInstance_2_intAAAint(int * * * points, int width)
   {
      NullUtil jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            PointFactory pointFactory;
            BasicArrayList pointBasicArrayList;
            int * * nextPoints;
            int size2;
            int size;
            BasicArrayList pointsBasicArrayList;
            int * * * newPoints;
            pointFactory = PointFactory_getInstance();
            pointBasicArrayList = null;
            nextPoints = null;
            size2 = 0;
            size = JR_len(points);
            pointsBasicArrayList = (BasicArrayListS { }).jinit_BasicArrayListS_1(size);
            { int frame; for (frame = 0; frame < size; frame++) {
                nextPoints = points[JR_index((void *)(points), frame)];
                size2 = JR_len(nextPoints);
                pointBasicArrayList = (BasicArrayListS { }).jinit_BasicArrayListS_1(size2);
                { int index; for (index = 0; index < size2; index++) {
                    pointBasicArrayList.add(pointFactory.createXY(nextPoints[JR_index((void *)(nextPoints), index)][0], nextPoints[JR_index((void *)(nextPoints), index)][1]));
                } }
                pointsBasicArrayList.add(pointBasicArrayList);
            } }
            { int index; for (index = 0; index < JR_len(points); index++) {
                pointsBasicArrayList.add(this.getInstance_2_BasicArrayListint(((BasicArrayList)(pointsBasicArrayList.objectArray[JR_index((void *)(pointsBasicArrayList.objectArray), index)])), width));
            } }
            newPoints = (void *)(this.vectorAnimationUtil.toAnimationArrayFromListOfPointList(pointsBasicArrayList));
            { int * * * jreturnValue = newPoints; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            jtemp1 = NullUtil_getInstance();
            return jtemp1.NULL_INT_ARRAY_ARRAY_ARRAY;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual BasicArrayList getInstance_2_BasicArrayListint(BasicArrayList pointBasicArrayList, int width)
   {
        BasicGraphicsPipeline graphicsPipe;
        graphicsPipe = (BasicGraphicsPipeline { }).jinit_BasicGraphicsPipeline_1(pointBasicArrayList);
        graphicsPipe.createMatrix();
        graphicsPipe.mirror(width);
        return graphicsPipe.getMatrix();
   }
};

VectorMirrorGenerator VectorMirrorGenerator_instance;

void VectorMirrorGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   VectorMirrorGenerator_instance = (VectorMirrorGenerator { }).jinit_VectorMirrorGenerator_0();
}

VectorMirrorGenerator VectorMirrorGenerator_getInstance()
{
        return (VectorMirrorGenerator_jclinit(), VectorMirrorGenerator_instance);
}


