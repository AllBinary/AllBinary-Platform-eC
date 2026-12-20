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
import "Graphics"
import "GPoint"
import "Layer"

public class LinePathAnimation : JObject
{
public:

   LinePathAnimation jinit_LinePathAnimation_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void paint(Graphics graphics, GPoint point, GPoint nextPoint, Layer tiledLayer)
   {
        graphics.drawLine_4_intintintint(nextPoint.getX(), nextPoint.getY(), point.getX(), point.getY());
   }
};

LinePathAnimation LinePathAnimation_instance;

void LinePathAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LinePathAnimation_instance = (LinePathAnimation { }).jinit_LinePathAnimation_0();
}

LinePathAnimation LinePathAnimation_getInstance()
{
        return (LinePathAnimation_jclinit(), LinePathAnimation_instance);
}


