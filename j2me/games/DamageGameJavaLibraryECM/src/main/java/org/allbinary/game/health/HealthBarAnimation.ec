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
// package org.allbinary.game.health
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Animation"
import "BasicColorFactory"
import "AllBinaryLayer"
import "BasicHudFactory"

public class HealthBarAnimation : Animation
{
public:
   BasicColorFactory basicColorFactory;
   int x2;
   int thickness;
   int location;
   AllBinaryLayer allbinaryLayer;

   void jfields_HealthBarAnimation()
   {
    this.basicColorFactory = BasicColorFactory_getInstance();
   }
   HealthBarAnimation jinit_HealthBarAnimation_2(AllBinaryLayer layerInterface, int location)
   {
      jinit_Animation_0();
      jfields_HealthBarAnimation();
      {
        BasicHudFactory basicHudFactory;
        this.allbinaryLayer = layerInterface;
        this.location = location;
        basicHudFactory = BasicHudFactory_getInstance();
        if (this.location != basicHudFactory.TOPLEFT && this.location != basicHudFactory.BOTTOMLEFT) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Location Not Valid")));
        }
        if (layerInterface.getWidth() > 40) {
            this.thickness = 3;
        } else if (layerInterface.getWidth() > 20) {
            this.thickness = 2;
        } else {
            this.thickness = 1;
        }
      }
      return this;
   }
   virtual void onHealthChange(int newX2)
   {
        int quarter;
        this.x2 = newX2;
        quarter = (this.allbinaryLayer.getWidth() >> 2);
        if (this.x2 > quarter * 3) {
            this.basicColor = this.basicColorFactory.GREEN;
            this.colorP = this.basicColor.intValue();
        } else if (this.x2 > quarter * 2) {
            this.basicColor = this.basicColorFactory.YELLOW;
            this.colorP = this.basicColor.intValue();
        } else if (this.x2 > quarter) {
            this.basicColor = this.basicColorFactory.ORANGE;
            this.colorP = this.basicColor.intValue();
        } else {
            this.basicColor = this.basicColorFactory.RED;
            this.colorP = this.basicColor.intValue();
        }
   }
   virtual int getY()
   {
      ViewPositionBase jtemp1;
      ViewPositionBase jtemp2;
        BasicHudFactory basicHudFactory;
        basicHudFactory = BasicHudFactory_getInstance();
        if (this.location == basicHudFactory.TOPLEFT) {
            jtemp2 = this.allbinaryLayer.getViewPosition();
            return jtemp2.getY() - 4;
        } else if (this.location == basicHudFactory.BOTTOMLEFT) {
            jtemp1 = this.allbinaryLayer.getViewPosition();
            return jtemp1.getY2() + 4;
        }
        return -1;
   }
};


void HealthBarAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


