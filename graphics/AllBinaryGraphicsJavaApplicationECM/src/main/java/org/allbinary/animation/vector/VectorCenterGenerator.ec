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
// package org.allbinary.animation.vector
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "GraphicItemInterface"
import "LinesGraphicItem"
import "CommonLabels"
import "StringMaker"
import "HashMap"
import "BasicArrayList"
import "Points"
import "GPoint"
import "BasicGraphicsPipeline"

public class VectorCenterGenerator : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   int minX;
   int minY;
   int maxX;
   int maxY;
   int dx;
   int dy;
   int width;
   int height;

   void jfields_VectorCenterGenerator()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.minX = Integer_MAX_VALUE;
    this.minY = Integer_MAX_VALUE;
    this.maxX = Integer_MIN_VALUE;
    this.maxY = Integer_MIN_VALUE;
    this.dx = 0;
    this.dy = 0;
   }
   VectorCenterGenerator jinit_VectorCenterGenerator_0()
   {
      jinit_JObject_0();
      jfields_VectorCenterGenerator();
      {
      }
      return this;
   }
   virtual void calculate(HashMap hashMap)
   {
      Points jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
        JObject * graphicItemArray;
        int size;
        int max;
        int middle;
        CommonLabels commonLabels;
        JString s;
        int currentMiddleX;
        int currentMiddleY;
        
        graphicItemArray = ((JObject *)((void * (*)(void *))JR_method(hashMap.keySet(), "toArray"))(hashMap.keySet()));
        size = JR_len(graphicItemArray);
        { int index; for (index = 0; index < size; index++) {
            JObject item;
            item = ((JObject)(hashMap.get_(graphicItemArray[index])));
            if (((JString)((void * (*)(void *))JR_method(item, "getName"))(item)) == LinesGraphicItem_getStaticName()) {
                jtemp2 = ((Points)((void * (*)(void *))JR_method(item, "getPointsInterface"))(item));
                this.getInstance1(jtemp2.getPoints());
            }
        } }
        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("minX: ")), JR_ofInt(this.minX))), JR_ofString(JR_lit(" minY: ")))), JR_ofInt(this.minY))), JR_ofString(JR_lit(" maxX: ")))), JR_ofInt(this.maxX))), JR_ofString(JR_lit(" maxY: ")))), JR_ofInt(this.maxY)), this, this.commonStrings.GET_INSTANCE);
        this.setWidth(this.maxX - this.minX);
        this.setHeight(this.maxY - this.minY);
        max = this.getWidth();
        if (this.getHeight() > max) {
            max = this.getHeight();
        }
        middle = max / 2;
        commonLabels = CommonLabels_getInstance();
        jtemp11 = (StringMaker { }).jinit_StringMaker_0();
        jtemp10 = jtemp11.append(commonLabels.WIDTH_LABEL);
        jtemp9 = jtemp10.appendint(this.getWidth());
        jtemp8 = jtemp9.append(commonLabels.HEIGHT_LABEL);
        jtemp7 = jtemp8.appendint(this.getHeight());
        jtemp6 = jtemp7.append(JR_lit(" max: "));
        jtemp5 = jtemp6.appendint(max);
        jtemp4 = jtemp5.append(JR_lit(" middle: "));
        jtemp3 = jtemp4.appendint(middle);
        s = jtemp3.toString();
        this.logUtil.putF(s, this, this.commonStrings.GET_INSTANCE);
        currentMiddleX = this.minX + this.getWidth() / 2;
        currentMiddleY = this.minY + this.getHeight() / 2;
        this.dx = middle - currentMiddleX;
        this.dy = middle - currentMiddleY;
   }
   virtual void transform(HashMap hashMap)
   {
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      Points jtemp18;
        JObject * graphicItemArray;
        int size;
        this.calculate(hashMap);
        jtemp16 = (StringMaker { }).jinit_StringMaker_0();
        jtemp15 = jtemp16.append(JR_lit(" dx: "));
        jtemp14 = jtemp15.appendint(this.dx);
        jtemp13 = jtemp14.append(JR_lit(" dy: "));
        jtemp12 = jtemp13.appendint(this.dy);
        this.logUtil.putF(jtemp12.toString(), this, this.commonStrings.GET_INSTANCE);
        
        graphicItemArray = ((JObject *)((void * (*)(void *))JR_method(hashMap.keySet(), "toArray"))(hashMap.keySet()));
        size = JR_len(graphicItemArray);
        { int index; for (index = 0; index < size; index++) {
            JObject item;
            BasicArrayList list;
            Points newPoints;
            item = ((JObject)(hashMap.get_(graphicItemArray[index])));
            jtemp18 = ((Points)((void * (*)(void *))JR_method(item, "getPointsInterface"))(item));
            list = VectorCenterGenerator_translate(jtemp18.getPoints(), this.dx, this.dy);
            newPoints = (Points { }).jinit_Points_0();
            newPoints.addPoints(list);
            ((void (*)(void *, void *))JR_method(item, "setPointsInterface"))(item, newPoints);
        } }
   }
   void getInstance1(BasicArrayList pointVector)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            int size;
            size = pointVector.size();
            { int index; for (index = 0; index < size; index++) {
                GPoint point;
                point = ((GPoint)(pointVector.get_(index)));
                if (point.getX() < this.minX) {
                    this.minX = point.getX();
                }
                if (point.getX() > this.maxX) {
                    this.maxX = point.getX();
                }
                if (point.getY() < this.minY) {
                    this.minY = point.getY();
                }
                if (point.getY() > this.maxY) {
                    this.maxY = point.getY();
                }
            } }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual int getWidth()
   {
        return this.width;
   }
   virtual void setWidth(int width)
   {
        this.width = width;
   }
   virtual int getHeight()
   {
        return this.height;
   }
   virtual void setHeight(int height)
   {
        this.height = height;
   }
};


void VectorCenterGenerator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

BasicArrayList VectorCenterGenerator_translate(BasicArrayList list, int x, int y)
{
        BasicGraphicsPipeline graphicsPipe;
        graphicsPipe = (BasicGraphicsPipeline { }).jinit_BasicGraphicsPipeline_1(list);
        graphicsPipe.createMatrix();
        graphicsPipe.translate(x, y);
        return graphicsPipe.getMatrix();
}


