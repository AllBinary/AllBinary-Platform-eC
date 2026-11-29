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
import "LogUtil"
import "CommonStrings"
import "TouchButtonInput"
import "Animation"
import "Rectangle"
import "RectangleFactory"
import "CellPosition"
import "StringMaker"
import "AnimationInterface"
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
   Rectangle rawRectangle;
   int xBorder;
   int yBorder;
   Rectangle rectangle;
   CellPosition cellPosition;
   int animationX;
   int animationY;

   void jfields_TouchButton()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.rectangle = (RectangleFactory_jclinit(), RectangleFactory_SINGLETON);
   }
   TouchButton jinit_TouchButton_6(TouchButtonInput touchButtonInput, JObject animationInterface, Rectangle rawRectangle, CellPosition cellPosition, int xBorder, int yBorder)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      jinit_Paintable_0();
      jfields_TouchButton();
      {
        this.touchButtonInput = touchButtonInput;
        this.animationInterface = ((Animation)(animationInterface));
        this.rawRectangle = rawRectangle;
        this.cellPosition = cellPosition;
        this.xBorder = xBorder;
        this.yBorder = yBorder;
        this.updateRectangle();
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(JR_lit("Created: "));
        jtemp1 = jtemp2.append(this.toString());
        this.logUtil.putF(jtemp1.toString(), this, this.commonStrings.CONSTRUCTOR);
      }
      return this;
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
            int x;
            int y;
            PointFactory pointFactory;
            GPoint point;
            x = this.rawRectangle.getWidth() * this.cellPosition.getColumn();
            y = this.rawRectangle.getHeight() * this.cellPosition.getRow();
            pointFactory = PointFactory_getInstance();
            this.rectangle = (Rectangle { }).jinit_Rectangle_3(pointFactory.createXY(x + this.xBorder, y + this.yBorder), this.rawRectangle.getWidth(), this.rawRectangle.getHeight());
            point = this.rectangle.getPoint();
            this.animationX = point.getX();
            this.animationY = point.getY();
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
   virtual CellPosition getCellPositionP()
   {
        return this.cellPosition;
   }
   virtual Rectangle getRectangleP()
   {
        return this.rectangle;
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
        stringBuffer.append(stringUtil.toString1(this.rectangle));
        stringBuffer.append(JR_lit(" CellPosition: "));
        stringBuffer.append(stringUtil.toString1(this.cellPosition));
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


