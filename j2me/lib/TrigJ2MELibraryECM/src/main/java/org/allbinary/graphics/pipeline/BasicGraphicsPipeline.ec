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
// package org.allbinary.graphics.pipeline
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayList"
import "BasicArrayListD"
import "PointFactory"
import "GPoint"
import "MathAngle"
import "NoDecimalTrigTable"

public class BasicGraphicsPipeline : JObject
{
public:
   BasicArrayList pointBasicArrayList;
   NoDecimalTrigTable noDecimalTrigTable;

   void jfields_BasicGraphicsPipeline()
   {
    this.noDecimalTrigTable = NoDecimalTrigTable_getInstance();
   }
   BasicGraphicsPipeline jinit_BasicGraphicsPipeline_1(BasicArrayList points)
   {
      jinit_JObject_0();
      jfields_BasicGraphicsPipeline();
      {
        this.pointBasicArrayList = points;
      }
      return this;
   }
   virtual void setInitMatrix(BasicArrayList points)
   {
        this.pointBasicArrayList = points;
   }
   virtual void createMatrix()
   {
   }
   virtual void translate(int x, int y)
   {
        BasicArrayList newBasicArrayList;
        int size;
        PointFactory pointFactory;
        GPoint secondPoint;
        newBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = this.pointBasicArrayList.size();
        pointFactory = PointFactory_getInstance();
        secondPoint = null;
        { int index; for (index = 0; index < size; index++) {
            secondPoint = ((GPoint)(this.pointBasicArrayList.objectArray[JR_index((void *)(this.pointBasicArrayList.objectArray), index)]));
            if (secondPoint.getX() != 1000) {
                newBasicArrayList.add(pointFactory.createXY(secondPoint.getX() + x, secondPoint.getY() + y));
            } else {
                newBasicArrayList.add(secondPoint);
            }
        } }
        this.pointBasicArrayList = newBasicArrayList;
   }
   virtual void rotateToAngle(MathAngle angle)
   {
        this.rotate(((int) angle.getValue()));
   }
   void rotate(int angle)
   {
        BasicArrayList newBasicArrayList;
        GPoint secondPoint;
        int64 y;
        int64 secondX;
        int64 secondY;
        GPoint point;
        PointFactory pointFactory;
        int size;
        int64 sin;
        int64 cos;
        newBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        secondPoint = null;
        y = 0;
        secondX = 0;
        secondY = 0;
        point = null;
        pointFactory = PointFactory_getInstance();
        size = this.pointBasicArrayList.size();
        sin = 0;
        cos = 0;
        { int index; for (index = 0; index < size; index++) {
            secondPoint = ((GPoint)(this.pointBasicArrayList.objectArray[JR_index((void *)(this.pointBasicArrayList.objectArray), index)]));
            if (secondPoint.getX() != 1000) {
                sin = this.noDecimalTrigTable.sin(angle);
                cos = this.noDecimalTrigTable.cos(angle);
                y = ((int64) secondPoint.getY()) * sin;
                secondX = (((int64) secondPoint.getX()) * cos) - y;
                secondY = (((int64) secondPoint.getX()) * sin) + (((int64) secondPoint.getY()) * cos);
                point = pointFactory.createXY(((int) secondX) / 10000, ((int) secondY) / 10000);
                newBasicArrayList.add(point);
            } else {
                newBasicArrayList.add(secondPoint);
            }
        } }
        this.pointBasicArrayList = newBasicArrayList;
   }
   virtual void mirror(int width)
   {
        PointFactory pointFactory;
        int halfWidth;
        BasicArrayList newBasicArrayList;
        GPoint secondPoint;
        int newX;
        GPoint point;
        int size;
        pointFactory = PointFactory_getInstance();
        halfWidth = (width >> 1);
        newBasicArrayList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        secondPoint = null;
        newX = 0;
        point = null;
        size = this.pointBasicArrayList.size();
        { int index; for (index = 0; index < size; index++) {
            secondPoint = ((GPoint)(this.pointBasicArrayList.objectArray[JR_index((void *)(this.pointBasicArrayList.objectArray), index)]));
            if (secondPoint.getX() != 1000) {
                newX = 0;
                if (secondPoint.getX() > halfWidth) {
                    newX = halfWidth - (secondPoint.getX() - halfWidth);
                } else {
                    newX = halfWidth + (halfWidth - secondPoint.getX());
                }
                point = pointFactory.createXY(newX, secondPoint.getY());
                newBasicArrayList.add(point);
            } else {
                newBasicArrayList.add(secondPoint);
            }
        } }
        this.pointBasicArrayList = newBasicArrayList;
   }
   virtual BasicArrayList getMatrix()
   {
        return this.pointBasicArrayList;
   }
};


void BasicGraphicsPipeline_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


