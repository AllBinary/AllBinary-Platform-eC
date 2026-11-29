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
// package org.allbinary.game.ag.layer.pickup.points
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryLayer"
import "StringUtil"
import "Rectangle"
import "PointFactory"
import "ViewPosition"
import "Graphics"
import "ScoreableInterface"

public class PointsLayer : AllBinaryLayer
{
public:
   int points;
   PointsLayer jinit_PointsLayer_1(int points)
   {
      StringUtil jtemp1;
      PointFactory jtemp2;
      {
        jtemp2 = PointFactory_getInstance();
        jtemp1 = StringUtil_getInstance();
        jinit_AllBinaryLayer_3(jtemp1.EMPTY_STRING, (Rectangle { }).jinit_Rectangle_3(jtemp2.ZERO_ZERO, 0, 0), ViewPosition_getInstanceD());
        this.points = points;
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
   }
   virtual void visit(JObject scoreableInterface)
   {
        ((void (*)(void *, int))JR_method(scoreableInterface, "addPoints"))(scoreableInterface, this.points);
   }
};


void PointsLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


