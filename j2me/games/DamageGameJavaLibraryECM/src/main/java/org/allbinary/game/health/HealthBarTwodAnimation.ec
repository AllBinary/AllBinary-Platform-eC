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
import "HealthBarAnimation"
import "AllBinaryLayer"
import "Graphics"

public class HealthBarTwodAnimation : HealthBarAnimation
{
public:
   HealthBarTwodAnimation jinit_HealthBarTwodAnimation_2(AllBinaryLayer layerInterface, int location)
   {
      {
        jinit_HealthBarAnimation_2(layerInterface, location);
      }
      return this;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
      ViewPositionBase jtemp1;
        int ax;
        jtemp1 = this.allbinaryLayer.getViewPosition();
        ax = jtemp1.getX();
        this.basicSetColorUtil.setBasicColorP3(graphics, this.basicColor, this.colorP);
        graphics.fillRect_4_intintintint(ax, this.getY() - 1, this.x2, this.thickness);
   }
};


void HealthBarTwodAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


