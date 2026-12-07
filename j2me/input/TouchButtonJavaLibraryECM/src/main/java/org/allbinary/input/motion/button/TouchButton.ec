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
import "Paintable"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "TouchButtonInput"
import "TouchButtonResource"
import "Rectangle"
import "CellPosition"
import "LogUtil"
import "CommonStrings"
import "Animation"
import "RectangleFactory"
import "StringMaker"
import "Graphics"
import "PointFactory"
import "GPoint"
import "StringUtil"

public class TouchButton : Paintable
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   TouchButtonInput touchButtonInput;
   Animation animationInterface;
   Animation hintAnimationInterface;
   Rectangle rawRectangle;
   int xBorder;
   int yBorder;
   Rectangle rectangleP;
   CellPosition cellPositionP;
   int animationX;
   int animationY;
   int hintAnimationY;

   void jfields_TouchButton()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.rectangleP = (RectangleFactory_jclinit(), RectangleFactory_SINGLETON);
   }
   TouchButton jinit_TouchButton_7(TouchButtonInput touchButtonInput, Animation animationInterface, Animation hintAnimationInterface, Rectangle rawRectangle, CellPosition cellPosition, int xBorder, int yBorder)
   {
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      jinit_Paintable_0();
      jfields_TouchButton();
      {
        this.touchButtonInput = touchButtonInput;
        this.animationInterface = animationInterface;
        this.hintAnimationInterface = hintAnimationInterface;
        this.rawRectangle = rawRectangle;
        this.cellPositionP = cellPosition;
        this.xBorder = xBorder;
        this.yBorder = yBorder;
        this.updateRectangle();
        jtemp7 = (StringMaker { }).jinit_StringMaker_0();
        jtemp6 = jtemp7.append(JR_lit("Created: "));
        jtemp5 = jtemp6.append(this.toString());
        this.logUtil.putF(jtemp5.toString(), this, this.commonStrings.CONSTRUCTOR);
      }
      return this;
   }
   virtual void paintHint(Graphics graphics)
   {
        this.hintAnimationInterface.paintXY(graphics, this.animationX, this.hintAnimationY);
   }
   virtual void paint(Graphics graphics)
   {
        this.animationInterface.paintXY(graphics, this.animationX, this.animationY);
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
            this.rectangleP = (Rectangle { }).jinit_Rectangle_3(pointFactory.createXY(x + this.xBorder, y + this.yBorder), this.rawRectangle.getWidth(), this.rawRectangle.getHeight());
            point = this.rectangleP.getPoint();
            this.animationX = point.getX();
            this.animationY = point.getY();
            this.hintAnimationY = this.animationY - 32;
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
   virtual CellPosition getCellPosition()
   {
        return this.cellPositionP;
   }
   virtual Rectangle getRectangle()
   {
        return this.rectangleP;
   }
   virtual TouchButtonInput getTouchButtonInput()
   {
        return this.touchButtonInput;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        StringUtil stringUtil;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringUtil = StringUtil_getInstance();
        stringBuffer.append(JR_lit("TouchButton: "));
        stringBuffer.append(stringUtil.toString1(this.getRectangle()));
        stringBuffer.append(JR_lit(" CellPosition: "));
        stringBuffer.append(stringUtil.toString1(this.cellPositionP));
        stringBuffer.append(JR_lit(" xBorder: "));
        stringBuffer.appendint(this.xBorder);
        stringBuffer.append(JR_lit(" yBorder: "));
        stringBuffer.appendint(this.yBorder);
        return stringBuffer.toString();
   }
};


void TouchButton_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

TouchButton TouchButton_createButton(TouchButtonInput touchButtonInput, TouchButtonResource touchButtonResource, Rectangle rawRectangle, CellPosition cellPosition, int xBorder, int yBorder)
{
      JObject jtemp1;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp2;
      JObject jtemp3;
      FeaturedAnimationInterfaceFactoryInterfaceFactory jtemp4;
        jtemp2 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp4 = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        jtemp1 = jtemp2.get_(touchButtonResource.RESOURCE);
        jtemp3 = jtemp4.get_(touchButtonResource.HINT);
        return (TouchButton { }).jinit_TouchButton_7(touchButtonInput, ((Animation)((void * (*)(void *, int))JR_method(jtemp1, "getInstance1"))(jtemp1, 0)), ((Animation)((void * (*)(void *, int))JR_method(jtemp3, "getInstance1"))(jtemp3, 0)), rawRectangle, cellPosition, xBorder, yBorder);
}


