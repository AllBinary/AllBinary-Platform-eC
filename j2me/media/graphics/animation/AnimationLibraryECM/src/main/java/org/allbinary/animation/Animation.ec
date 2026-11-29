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
import "AnimationInterface"
import "OpenGLSurfaceChangedInterface"
import "BasicColorSetUtil"
import "BasicColorFactory"
import "BasicColor"
import "Graphics"
import "GL"

public class Animation : JObject
{
public:
   BasicColorSetUtil basicSetColorUtil;
   BasicColor basicColor;
   int colorP;
   BasicColor changeBasicColorP;
   int changeColorP;
   int alphaP;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterface") || !strcmp(jname, "OpenGLSurfaceChangedInterface") || !strcmp(jname, "LocationPaintableInterface") || JObject::jimplements(jname);
   }

   void jfields_Animation()
   {
      BasicColorFactory jtemp1;
      BasicColorFactory jtemp2;
    this.basicSetColorUtil = BasicColorSetUtil_getInstance();
    jtemp1 = BasicColorFactory_getInstance();
    this.basicColor = jtemp1.WHITE;
    jtemp2 = BasicColorFactory_getInstance();
    this.changeBasicColorP = jtemp2.NULL_COLOR;
   }
   Animation jinit_Animation_0()
   {
      jinit_JObject_0();
      jfields_Animation();
      {
      }
      return this;
   }
   virtual void setAlpha(int alpha)
   {
        this.alphaP = alpha;
   }
   virtual void nextFrame()
   {
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
   }
   virtual bool isThreed()
   {
        return false;
   }
   virtual BasicColor getBasicColorP()
   {
        return this.basicColor;
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        this.basicColor = basicColor;
        this.colorP = this.basicColor.intValue();
   }
   virtual void setBackgroundBasicColorP(BasicColor basicColor)
   {
   }
   virtual BasicColor getChangeBasicColor()
   {
        return this.changeBasicColorP;
   }
   virtual void changeBasicColor(BasicColor basicColor)
   {
        this.changeBasicColorP = basicColor;
        this.changeColorP = this.changeBasicColorP.intValue();
   }
   virtual int getChangeColor()
   {
        return this.changeColorP;
   }
   virtual int getColor()
   {
        return this.colorP;
   }
   virtual void setScale(float scaleX, float scaleY)
   {
   }
   virtual void setMaxScale(float maxScaleX, float maxScaleY)
   {
   }
   virtual void set_(JObject gl)
   {
   }
   virtual void setDx(int dx)
   {
   }
   virtual int getDx()
   {
        return 0;
   }
   virtual void setDy(int dy)
   {
   }
   virtual int getDy()
   {
        return 0;
   }
};


void Animation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


