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
import "RotationAnimation"
import "VectorAnimationInterface"
import "NullUtil"
import "CircularIndexUtil"
import "AngleInfo"
import "BasicColor"
import "AnimationBehavior"
import "PrimitiveIntUtil"
import "Graphics"

public class VectorBaseRotationAnimation : RotationAnimation
{
public:
   int * * * currentPoints;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "VectorAnimationInterface") || !strcmp(jname, "IndexedAnimationInterface") || !strcmp(jname, "ColorCompositeInterface") || !strcmp(jname, "SequentialAnimationInterface") || !strcmp(jname, "BasicColorCompositeSetterInterface") || !strcmp(jname, "AnimationInterface") || !strcmp(jname, "SequenceInterface") || !strcmp(jname, "LocationPaintableInterface") || RotationAnimation::jimplements(jname);
   }

   void jfields_VectorBaseRotationAnimation()
   {
      NullUtil jtemp1;
    jtemp1 = NullUtil_getInstance();
    this.currentPoints = jtemp1.NULL_INT_ARRAY_ARRAY_ARRAY;
   }
   VectorBaseRotationAnimation jinit_VectorBaseRotationAnimation_4(AngleInfo angleInfo, int * * * currentPoints, BasicColor basicColor, AnimationBehavior animationBehavior)
   {
      AngleIncrementInfo jtemp2;
      {
        jtemp2 = angleInfo.getAngleIncrementInfo();
        jinit_RotationAnimation_3(angleInfo, CircularIndexUtil_createInstance(360 / ((int) jtemp2.getAngleIncrement())), animationBehavior);
        jfields_VectorBaseRotationAnimation();
        this.setPoints((void *)(currentPoints));
        this.setBasicColorP(basicColor);
      }
      return this;
   }
   virtual int getAnimationSize()
   {
        return this.getSize();
   }
   virtual int getFrame()
   {
        return this.circularIndexUtil.getIndex();
   }
   virtual void setFrame(int index)
   {
        this.circularIndexUtil.setIndex(index);
   }
   virtual void nextFrame()
   {
        this.circularIndexUtil.next();
   }
   virtual void previousFrame()
   {
        this.circularIndexUtil.previous();
   }
   virtual int getSize()
   {
        return JR_len(this.currentPoints);
   }
   virtual void setSequence(int * sequence)
   {
   }
   virtual int * getSequence()
   {
        return PrimitiveIntUtil_getArrayInstance();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.basicSetColorUtil.setBasicColorP(graphics, this.basicColor);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            int nextPointX;
            int nextPointY;
            int * nextPoint;
            int * point;
            int * * currentPointsFrame;
            int size;
            int index;
            nextPointX = 0;
            nextPointY = 0;
            nextPoint = null;
            point = null;
            currentPointsFrame = this.currentPoints[JR_index((void *)(this.currentPoints), this.circularIndexUtil.getIndex())];
            size = JR_len(currentPointsFrame);
            index = size - 2;
            
            while (--index >= 0) {
                nextPoint = currentPointsFrame[JR_index((void *)(currentPointsFrame), index)];
                point = currentPointsFrame[JR_index((void *)(currentPointsFrame), index + 1)];
                nextPointX = nextPoint[JR_index((void *)(nextPoint), 0)];
                nextPointY = nextPoint[JR_index((void *)(nextPoint), 1)];
                if (nextPointX != 1000) {
                    graphics.drawLine_4_intintintint(point[JR_index((void *)(point), 0)] + x, point[JR_index((void *)(point), 1)] + y, nextPointX + x, nextPointY + y);
                } else {
                    index--;
                }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("paintVectors"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual int * * getPoints(int frame)
   {
        return this.currentPoints[JR_index((void *)(this.currentPoints), frame)];
   }
   virtual void setPoints(int * * * currentPoints)
   {
        this.currentPoints = currentPoints;
        this.circularIndexUtil = CircularIndexUtil_createInstance(JR_len(this.currentPoints));
   }
   virtual BasicColor getBasicColorP()
   {
        return RotationAnimation::getBasicColorP();
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        RotationAnimation::setBasicColorP(basicColor);
   }
};


void VectorBaseRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


