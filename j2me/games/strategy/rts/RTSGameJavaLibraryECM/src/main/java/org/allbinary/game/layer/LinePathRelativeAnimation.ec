/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LinePathAnimation"
import "Graphics"
import "GPoint"
import "Layer"

public class LinePathRelativeAnimation : LinePathAnimation
{
public:

   LinePathRelativeAnimation jinit_LinePathRelativeAnimation_0()
   {
      jinit_LinePathAnimation_0();
      return this;
   }
   virtual void paint(Graphics graphics, GPoint point, GPoint nextPoint, Layer tiledLayer)
   {
        graphics.drawLine_4_intintintint(nextPoint.getX() - tiledLayer.getXP(), nextPoint.getY() - tiledLayer.getYP(), point.getX() - tiledLayer.getXP(), point.getY() - tiledLayer.getYP());
   }
};

LinePathRelativeAnimation LinePathRelativeAnimation_instanceC;

void LinePathRelativeAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LinePathRelativeAnimation_instanceC = (LinePathRelativeAnimation { }).jinit_LinePathRelativeAnimation_0();
}

LinePathAnimation LinePathRelativeAnimation_getInstance()
{
        return (LinePathRelativeAnimation_jclinit(), LinePathRelativeAnimation_instanceC);
}


