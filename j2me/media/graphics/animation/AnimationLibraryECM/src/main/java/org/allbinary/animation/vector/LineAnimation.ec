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
import "Animation"
import "ColorCompositeInterface"
import "PositionInterface"
import "NullUtil"
import "BasicColor"
import "Graphics"

public class LineAnimation : Animation
{
public:
   int * * newLine;
   int * * tempLine;
   int * * line;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ColorCompositeInterface") || !strcmp(jname, "PositionInterface") || !strcmp(jname, "BasicColorCompositeSetterInterface") || Animation::jimplements(jname);
   }

   void jfields_LineAnimation()
   {
      NullUtil jtemp1;
    this.newLine = ((int * *) JR_newArray2(sizeof(int), 2, 2, 2));
    jtemp1 = NullUtil_getInstance();
    this.tempLine = jtemp1.NULL_INT_ARRAY_ARRAY;
    this.line = ((int * *) JR_newArray2(sizeof(int), 2, 2, 2));
   }
   LineAnimation jinit_LineAnimation_1(BasicColor basicColor)
   {
      jinit_Animation_0();
      jfields_LineAnimation();
      {
        this.setBasicColorP(basicColor);
      }
      return this;
   }
   virtual void init(int x, int y)
   {
        this.newLine[JR_index((void *)(this.newLine), 0)][0] = x;
        this.newLine[JR_index((void *)(this.newLine), 0)][1] = y;
        this.newLine[JR_index((void *)(this.newLine), 1)][0] = x;
        this.newLine[JR_index((void *)(this.newLine), 1)][1] = y;
        this.tempLine = this.line;
        this.line = this.newLine;
        this.newLine = this.tempLine;
   }
   virtual void setPosition(int x, int y, int z)
   {
        this.newLine[JR_index((void *)(this.newLine), 0)][0] = this.line[JR_index((void *)(this.line), 1)][0];
        this.newLine[JR_index((void *)(this.newLine), 0)][1] = this.line[JR_index((void *)(this.line), 1)][1];
        this.newLine[JR_index((void *)(this.newLine), 1)][0] = x;
        this.newLine[JR_index((void *)(this.newLine), 1)][1] = y;
        this.tempLine = this.line;
        this.line = this.newLine;
        this.newLine = this.tempLine;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        int * * currentLine;
        currentLine = this.line;
        this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
        graphics.drawLine_4_intintintint(currentLine[JR_index((void *)(currentLine), 0)][0], currentLine[JR_index((void *)(currentLine), 0)][1], currentLine[JR_index((void *)(currentLine), 1)][0], currentLine[JR_index((void *)(currentLine), 1)][1]);
   }
   virtual void nextFrame()
   {
   }
   virtual BasicColor getBasicColorP()
   {
        return Animation::getBasicColorP();
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        Animation::setBasicColorP(basicColor);
   }
};


void LineAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


