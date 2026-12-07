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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TouchButton"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "TouchButtonInput"
import "TouchButtonResource"
import "Rectangle"
import "CellPosition"
import "Animation"
import "PointFactory"
import "GPoint"

public class FullTouchButton : TouchButton
{
public:
   FullTouchButton jinit_FullTouchButton_7(TouchButtonInput touchButtonInput, Animation animationInterface, Animation hintAnimationInterface, Rectangle rawRectangle, CellPosition cellPosition, int xBorder, int yBorder)
   {
      {
        jinit_TouchButton_7(touchButtonInput, animationInterface, hintAnimationInterface, rawRectangle, cellPosition, xBorder, yBorder);
      }
      return this;
   }
   virtual void updateRectangle()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            PointFactory pointFactory;
            int x;
            int y;
            GPoint point;
            pointFactory = PointFactory_getInstance();
            x = this.rawRectangle.getWidth() * this.cellPositionP.getColumn();
            y = this.rawRectangle.getHeight() * this.cellPositionP.getRow();
            this.rectangleP = (Rectangle { }).jinit_Rectangle_3(pointFactory.createXY(x, y), this.rawRectangle.getWidth() + (2 * this.xBorder), this.rawRectangle.getHeight() + (2 * this.yBorder));
            point = this.rectangleP.getPoint();
            this.animationX = point.getX() + this.xBorder;
            this.animationY = point.getY() + this.yBorder;
            this.hintAnimationY = this.animationY - this.rectangleP.getHeight() >> 1;
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("updateRectangle"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void FullTouchButton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

FullTouchButton FullTouchButton_createButton(TouchButtonInput touchButtonInput, TouchButtonResource touchButtonResource, Rectangle rawRectangle, CellPosition cellPosition, int xBorder, int yBorder)
{
      JObject jtemp1;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp2;
      JObject jtemp3;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp4;
        jtemp2 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp4 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp1 = jtemp2.get_(touchButtonResource.RESOURCE);
        jtemp3 = jtemp4.get_(touchButtonResource.HINT);
        return (FullTouchButton { }).jinit_FullTouchButton_7(touchButtonInput, ((Animation)((void * (*)(void *, int))JR_method(jtemp1, "getInstance1"))(jtemp1, 0)), ((Animation)((void * (*)(void *, int))JR_method(jtemp3, "getInstance1"))(jtemp3, 0)), rawRectangle, cellPosition, xBorder, yBorder);
}


