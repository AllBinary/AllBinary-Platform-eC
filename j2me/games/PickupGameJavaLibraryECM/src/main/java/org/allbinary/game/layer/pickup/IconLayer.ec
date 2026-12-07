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
// package org.allbinary.game.layer.pickup
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayer"
import "NullAnimationFactory"
import "Animation"
import "StringUtil"
import "Rectangle"
import "PointFactory"
import "ViewPosition"
import "Graphics"

public class IconLayer : AllBinaryLayer
{
public:
   Animation animationInterface;
   IconLayer jinit_IconLayer_3(Animation animationInterface, int width, int height)
   {
      StringUtil jtemp2;
      PointFactory jtemp3;
      {
        jtemp3 = PointFactory_getInstance();
        jtemp2 = StringUtil_getInstance();
        jinit_AllBinaryLayer_3(jtemp2.EMPTY_STRING, (Rectangle { }).jinit_Rectangle_3(jtemp3.ZERO_ZERO, width, height), ViewPosition_getInstanceD());
        this.animationInterface = animationInterface;
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
        this.animationInterface.paintXY(graphics, this.x, this.y);
   }
   virtual void paintThreed(Graphics graphics)
   {
        this.animationInterface.paintThreedXYZ(graphics, this.x, this.y, this.z);
   }
   virtual Animation getAnimationInterface()
   {
        return this.animationInterface;
   }
};

IconLayer IconLayer_NULL_ICON_LAYER;

void IconLayer_jclinit()
{
   static bool jdone = false;
      NullAnimationFactory jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullAnimationFactory_getFactoryInstance();
    
   IconLayer_NULL_ICON_LAYER = (IconLayer { }).jinit_IconLayer_3(jtemp1.getInstance1(0), 0, 0);
}


