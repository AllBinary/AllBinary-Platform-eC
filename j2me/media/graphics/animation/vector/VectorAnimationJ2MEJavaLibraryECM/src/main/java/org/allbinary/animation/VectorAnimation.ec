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
import "IndexedAnimation"
import "VectorAnimationInterface"
import "BasicColor"
import "AnimationBehavior"
import "NullUtil"
import "CircularIndexUtil"
import "PrimitiveIntUtil"
import "Graphics"

public class VectorAnimation : IndexedAnimation
{
public:
   int * * * currentPoints;
   CircularIndexUtil circularIndexUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "VectorAnimationInterface") || !strcmp(jname, "IndexedAnimationInterface") || !strcmp(jname, "ColorCompositeInterface") || !strcmp(jname, "SequentialAnimationInterface") || !strcmp(jname, "BasicColorCompositeSetterInterface") || !strcmp(jname, "AnimationInterface") || !strcmp(jname, "SequenceInterface") || !strcmp(jname, "LocationPaintableInterface") || IndexedAnimation::jimplements(jname);
   }

   void jfields_VectorAnimation()
   {
      NullUtil jtemp1;
    jtemp1 = NullUtil_getInstance();
    this.currentPoints = jtemp1.NULL_INT_ARRAY_ARRAY_ARRAY;
    this.circularIndexUtil = CircularIndexUtil_createInstance(0);
   }
   VectorAnimation jinit_VectorAnimation_3(int * * * currentPoints, BasicColor basicColor, AnimationBehavior animationBehavior)
   {
      {
        jinit_IndexedAnimation_1(animationBehavior);
        jfields_VectorAnimation();
        this.setPoints((void *)(currentPoints));
        this.setBasicColorP(basicColor);
      }
      return this;
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
      BasicColor jtemp2;
        bool changed;
        changed = false;
        jtemp2 = this.getBasicColorP();
        if (this.getBasicColorP() == null || jtemp2.intValue() != basicColor.intValue()) {
            changed = 1;
        }
        IndexedAnimation::setBasicColorP(basicColor);
        if (changed) {
            this.updateModifiers();
        }
   }
   virtual void changeBasicColor(BasicColor basicColor)
   {
      BasicColor jtemp3;
        bool changed;
        changed = false;
        jtemp3 = this.getChangeBasicColor();
        if (this.getChangeBasicColor() == null || jtemp3.intValue() != basicColor.intValue()) {
            changed = 1;
        }
        IndexedAnimation::changeBasicColor(basicColor);
        if (changed) {
            this.updateModifiers();
        }
   }
   virtual void setAlpha(int alpha)
   {
        bool changed;
        changed = false;
        if (this.alphaP != alpha) {
            changed = 1;
        }
        IndexedAnimation::setAlpha(alpha);
        if (changed) {
            this.updateModifiers();
        }
   }
   virtual void setScale(float scaleX, float scaleY)
   {
   }
   virtual void setMaxScale(float maxScaleX, float maxScaleY)
   {
   }
   void updateModifiers()
   {
   }
   virtual int getAnimationSize()
   {
        return this.getSize();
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
   virtual void nextFrame()
   {
        this.circularIndexUtil.next();
   }
   virtual void previousFrame()
   {
        this.circularIndexUtil.previous();
   }
   virtual void paintVectors(Graphics graphics, int x, int y)
   {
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
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.basicSetColorUtil.setBasicColorP(graphics, this.basicColor);
        this.paintVectors(graphics, x, y);
   }
   virtual int getFrame()
   {
        return this.circularIndexUtil.getIndex();
   }
   virtual void setFrame(int index)
   {
        this.circularIndexUtil.setIndex(index);
   }
   virtual int * * getPoints(int frame)
   {
        return this.currentPoints[JR_index((void *)(this.currentPoints), frame)];
   }
   virtual void setPoints(int * * * currentPoints)
   {
        this.currentPoints = currentPoints;
        this.circularIndexUtil = CircularIndexUtil_createInstance(JR_len(currentPoints));
   }
   virtual BasicColor getBasicColorP()
   {
        return IndexedAnimation::getBasicColorP();
   }
};


void VectorAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

VectorAnimation VectorAnimation_createVectorAnimation(int * * currentPoints2, BasicColor basicColor, AnimationBehavior animationBehavior)
{
        int * * * currentPoints;
        int size;
        currentPoints = ((int * * *) JR_newArray3(sizeof(int), 1, JR_len(currentPoints2), 2));
        size = JR_len(currentPoints2);
        { int index; for (index = 0; index < size; index++) {
            currentPoints[JR_index((void *)(currentPoints), 0)][index][0] = currentPoints2[JR_index((void *)(currentPoints2), index)][0];
            currentPoints[JR_index((void *)(currentPoints), 0)][index][1] = currentPoints2[JR_index((void *)(currentPoints2), index)][1];
        } }
        return (VectorAnimation { }).jinit_VectorAnimation_3((void *)(currentPoints), basicColor, animationBehavior);
}


