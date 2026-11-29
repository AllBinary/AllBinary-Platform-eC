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
// package org.allbinary.vector
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class VectorInfo : JObject
{
public:
   int width;
   int height;
   int * * points;
   int totalFrames;
   VectorInfo jinit_VectorInfo_4(int width, int height, int * * points, int totalFrames)
   {
      jinit_JObject_0();
      {
        this.width = width;
        this.height = height;
        this.points = points;
        this.totalFrames = totalFrames;
      }
      return this;
   }
   virtual int getWidth()
   {
        return this.width;
   }
   void setWidth(int width)
   {
        this.width = width;
   }
   virtual int getHeight()
   {
        return this.height;
   }
   void setHeight(int height)
   {
        this.height = height;
   }
   virtual int * * getPoints()
   {
        return this.points;
   }
   void setPoints(int * * points)
   {
        this.points = points;
   }
   virtual int getTotalFrames()
   {
        return this.totalFrames;
   }
   void setTotalFrames(int totalFrames)
   {
        this.totalFrames = totalFrames;
   }
};


void VectorInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


