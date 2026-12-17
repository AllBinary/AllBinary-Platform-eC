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
import "VectorInfo"
import "AngleFactory"
import "BasicArrayListS"
import "BasicArrayList"
import "PointFactory"
import "CommonStrings"
import "NullUtil"
import "BasicGraphicsPipeline"
import "MathAngle"

public class VectorRotationGenerator : JObject
{
public:
   LogUtil logUtil;
   VectorAnimationUtil vectorAnimationUtil;
   AngleFactory angleFactory;

   void jfields_VectorRotationGenerator()
   {
    this.logUtil = LogUtil_getInstance();
    this.vectorAnimationUtil = VectorAnimationUtil_getInstance();
    this.angleFactory = AngleFactory_getInstance();
   }
   VectorRotationGenerator jinit_VectorRotationGenerator_0()
   {
      jinit_JObject_0();
      jfields_VectorRotationGenerator();
      {
      }
      return this;
   }
   virtual int * * * getInstance1(VectorInfo vectorRotationInfo)
   {
        return this.getInstanceFrames(vectorRotationInfo.getWidth(), vectorRotationInfo.getHeight(), (void *)(vectorRotationInfo.getPoints()), vectorRotationInfo.getTotalFrames());
   }
   virtual int * * * getInstanceFrames(int width, int height, int * * points, int frames)
   {
      NullUtil jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            short totalAngle;
            int angleIncrement;
            BasicArrayList pointsBasicArrayList;
            BasicArrayList pointBasicArrayList;
            PointFactory pointFactory;
            int size;
            int index;
            int * * * newPoints;
            totalAngle = this.angleFactory.TOTAL_ANGLE;
            angleIncrement = ((int) totalAngle) / frames;
            pointsBasicArrayList = (BasicArrayListS { }).jinit_BasicArrayListS_1(((int) totalAngle) / angleIncrement);
            pointBasicArrayList = (BasicArrayListS { }).jinit_BasicArrayListS_1(JR_len(points));
            pointFactory = PointFactory_getInstance();
            size = JR_len(points);
            { int index; for (index = 0; index < size; index++) {
                pointBasicArrayList.add(pointFactory.createXY(points[JR_index((void *)(points), index)][0], points[JR_index((void *)(points), index)][1]));
            } }
            index = 0;
            while (index < ((int) totalAngle)) {
                pointsBasicArrayList.add(this.getListAtAngle(width, height, pointBasicArrayList, this.angleFactory.getAt(index)));
                index += angleIncrement;
            }
            newPoints = (void *)(this.vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame(pointsBasicArrayList, pointBasicArrayList.size()));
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
   virtual BasicArrayList getListAtAngle(int width, int height, BasicArrayList pointBasicArrayList, MathAngle angle)
   {
        BasicGraphicsPipeline graphicsPipe;
        graphicsPipe = (BasicGraphicsPipeline { }).jinit_BasicGraphicsPipeline_1(pointBasicArrayList);
        graphicsPipe.createMatrix();
        graphicsPipe.translate(-(width >> 1), -(height >> 1));
        graphicsPipe.rotateToAngle(angle);
        graphicsPipe.translate((width >> 1), (height >> 1));
        return graphicsPipe.getMatrix();
   }
};

VectorRotationGenerator VectorRotationGenerator_instance;

void VectorRotationGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   VectorRotationGenerator_instance = (VectorRotationGenerator { }).jinit_VectorRotationGenerator_0();
}

VectorRotationGenerator VectorRotationGenerator_getInstance()
{
        return (VectorRotationGenerator_jclinit(), VectorRotationGenerator_instance);
}


