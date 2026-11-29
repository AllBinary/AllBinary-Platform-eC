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
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GPoint"
import "PointFactory"

public class Line : JObject
{
public:
   GPoint p1;
   GPoint p2;
   double deltaX;
   double deltaY;
   Line jinit_Line_2(GPoint p1, GPoint p2)
   {
      PointFactory jtemp1;
      jinit_JObject_0();
      {
        jtemp1 = PointFactory_getInstance();
        this.p1 = jtemp1.ZERO_ZERO;
        this.p2 = this.p1;
        this.setP1(p1);
        this.setP2(p2);
      }
      return this;
   }
   virtual double getGradient()
   {
        return this.getDeltaY() / this.getDeltaX();
   }
   void update()
   {
      GPoint jtemp2;
      GPoint jtemp3;
      GPoint jtemp4;
      GPoint jtemp5;
        jtemp2 = this.getP1();
        jtemp3 = this.getP2();
        this.deltaX = ((double) jtemp2.getX()) - ((double) jtemp3.getX());
        jtemp4 = this.getP1();
        jtemp5 = this.getP2();
        this.deltaY = ((double) jtemp4.getY()) - ((double) jtemp5.getY());
   }
   virtual double getDeltaX()
   {
        return this.deltaX;
   }
   virtual double getDeltaY()
   {
        return this.deltaY;
   }
   virtual GPoint getP1()
   {
        return this.p1;
   }
   virtual GPoint getP2()
   {
        return this.p2;
   }
   virtual void setP1(GPoint p1)
   {
        this.p1 = p1;
        this.update();
   }
   virtual void setP2(GPoint p2)
   {
        this.p2 = p2;
        this.update();
   }
};


void Line_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


